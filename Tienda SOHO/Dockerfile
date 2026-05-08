FROM python:3.10-slim
WORKDIR /app
COPY migrar.py /app/migrar.py
RUN pip install pymysql pymongo cryptography
CMD ["python", "migrar.py"]
