import copy
from datetime import date
from fastapi import APIRouter, Depends, Query
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.db import models
from app.db.db_session import get_db
from app.routes.auth import get_current_user


router = APIRouter()


@router.get("/")
@router.get("/{item_id}")
async def orders(
    item_id: int | None = None,
    skip: int | None = 0,
    limit: int | None = 10,
    date_start: date = Query(
        None, description="Start date in YYYY-MM-DD format"),
    date_end: date = Query(
        None, description="End date in YYYY-MM-DD format"),
    query: str | None = None,
    db: AsyncSession = Depends(get_db),
    user: models.User = Depends(get_current_user)
) -> list:
    #user = await db.get(models.User, 1)  # For testing, replace with
    #user.role = "patient"  # patient's orders
    #user.role = "doctor"  # doctor's orders
    #user.role = "organization"  # all orders
    filters = []
    if user.role == "patient":
        filters.append(models.Order.user_id == user.id)
        if query:
            filters.append(models.Order.number.ilike(f"%{query}%"))

    elif user.role == "doctor":
        filters.append(models.Order.doctor_id == user.id)

    if user.role in ("organization", "doctor") and query:
        # TODO FIX name, surename, number
        filters.append(models.Order.number.ilike(f"%{query}%"))

    if item_id:
        filters.append(models.Order.id == item_id)

    if date_start:
        filters.append(models.Order.created_date >= date_start)

    if date_end:
        filters.append(models.Order.created_date <= date_end)

    result = await db.execute(
        select(
            models.Order,
            models.User
        )
        .where(*filters)
        .join(
            models.User,
            models.Order.user_id == models.User.id,
            isouter=True
        )
        .order_by(models.Order.created_date.desc())
        .limit(limit)
        .offset(skip)
    )
    orders = result.all()
    
    # Prepare the response
    orders_list = []
    for order, _user in orders:
        print(order, _user)

        blanks_db = await db.execute(
            select(models.Blank).where(models.Blank.order_id == order.id)
        )
        blanks = blanks_db.scalars().all()

        user_orders = {
            "user_id": _user.access_id,
            "name": _user.name,
            "surname": _user.surname,
            "patronymic": _user.patronymic,
            "dob": _user.dob.isoformat() if _user.dob else None,
            "email": _user.email,

            "order_id": order.id,
            "number": order.number,
            "created_date": order.created_date.isoformat(),
            "blank_count": order.blank_count,

            "blanks": [
                {
                    "name": blank.name,
                    "visit_date": blank.visit_date.isoformat(),
                    "file": blank.file
                } for blank in blanks
            ]
        }
        orders_list.append(user_orders)

    return orders_list
