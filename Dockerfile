FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
COPY procesador_inventario.py .
COPY templates/ ./templates/
COPY static/ ./static/
RUN mkdir -p dadesCarregades
EXPOSE 3000
CMD ["python", "app.py"]