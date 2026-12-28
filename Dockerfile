FROM python:3.12-alpine AS builder

COPY requirements.txt /requirements.txt
RUN pip install -r /requirements.txt
RUN apk add git

COPY main.py /main.py
ENTRYPOINT ["python", "/main.py"]
