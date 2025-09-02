# запуск коммандой docker run -p 8000:8000 homeworkapi_ping_pong

FROM python:3.12-slim

WORKDIR /DockerAPI

COPY requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

CMD ["python", "main.py"]