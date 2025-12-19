FROM python:3.12-slim

WORKDIR /app

COPY src/requirements.txt .

RUN pip3 install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

CMD ["flask", "run", "--host=0.0.0.0", "-p 8000", "--debug"]

