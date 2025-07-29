from fastapi import APIRouter, Response
from app.core.csrf_token import generate_csrf_token
from app.core.config import settings


router = APIRouter()


@router.get("/get-csrf/{payload_id}")
async def get_csrf(response: Response, payload_id: str):
    csrf_token = await generate_csrf_token(payload_id)

    # Set HTTP-only cookies
    response.set_cookie(
        key=payload_id,
        value=csrf_token,
        httponly=True,
        secure=settings.SECURE_COOKIES,
        samesite=settings.SAME_SITE_COOKIES,
        domain=settings.COOKIE_DOMAIN,
        max_age=settings.CSRF_TOKEN_EXPIRE_MINUTES * 60,
    )

    return {"csrf_token": csrf_token}
