FROM python:3.12-slim

ARG SRC_DIR=src

WORKDIR /app

COPY $SRC_DIR/requirements.txt .

RUN pip3 install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

CMD ["flask", "run", "--host=0.0.0.0", "--debug"]

