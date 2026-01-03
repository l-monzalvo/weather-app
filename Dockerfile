FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip3 install --no-cache-dir -r requirements.txt

COPY src .

COPY .env .

EXPOSE 8015

CMD ["flask", "run", "--host=0.0.0.0", "-p 8015", "--debug"]

