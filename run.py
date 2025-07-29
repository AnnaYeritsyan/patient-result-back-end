import sys
import subprocess

import uvicorn

from app.core.config import settings


def run_update_code():
    print('[INFO] Updating code.')
    output = subprocess.check_output(["git", "pull"])
    print(output.decode())


def run_pip_install():
    print('[INFO] Pip install -r requirements.txt')
    output = subprocess.check_output(["git", "pull"])
    print(output.decode())


def run_migrations():
    print('[INFO] Starting "alembic upgrade".')
    alembic_cmd = [
        sys.executable,  # Uses the same Python interpreter
        "-m",
        "alembic",
        "upgrade",
        "head",
    ]

    try:
        result = subprocess.run(alembic_cmd, check=True, text=True)
        if result.stdout:
            print("Migration output:", result.stdout)

        return True
    except subprocess.CalledProcessError as e:
        print("Migration failed!")
        print("Error:", e.stderr)
        if e.stdout:
            print("Output:", e.stdout)
        return False


def run_server():
    print('[INFO] Starting "uvicorn".')
    uvicorn.run(
        "app.main:app",
        host=settings.HOST,
        port=settings.PORT,
        reload=settings.DEBUG,
        # workers=settings.WORKERS,
        # ssl_keyfile=settings.SSL_KEYFILE,
        # ssl_certfile=settings.SSL_CERTFILE,
        # log_level=settings.LOG_LEVEL.lower(),
    )


if __name__ == "__main__":
    argv = sys.argv
    # update code
    run_update_code()
    # install pip modules
    if len(argv) > 1 and argv[1] == 'pip':
        run_pip_install()
    # upgrade DB
    run_migrations()
    # run server
    run_server()
