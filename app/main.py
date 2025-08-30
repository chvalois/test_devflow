"""
Main application entry point
"""
from fastapi import FastAPI

app = FastAPI(
    title="Test DevFlow API",
    description="Development workflow test environment",
    version="0.1.0"
)


@app.get("/")
async def root():
    return {"message": "Hello from Test DevFlow!"}


@app.get("/health")
async def health_check():
    return {"status": "healthy"}


def start_dev_server():
    """Development server entry point"""
    import uvicorn
    uvicorn.run(
        "app.main:app",
        host="127.0.0.1",
        port=8000,
        reload=True,
        log_level="info"
    )


if __name__ == "__main__":
    start_dev_server()
