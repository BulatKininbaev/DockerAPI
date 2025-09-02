from fastapi import FastAPI
import uvicorn

app = FastAPI()


@app.get("/ping/",status_code=200)
async def ping():
    """ ответ на работу сервера"""
    return {"message": "pong"}




if __name__ == '__main__':
    uvicorn.run("main:app", host="0.0.0.0", port=8000)