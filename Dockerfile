FROM python:3.14-slim

# The planted image is built from the same file with --build-arg REQUIREMENTS=planted/requirements.txt
ARG REQUIREMENTS=app/requirements.txt

WORKDIR /app
COPY ${REQUIREMENTS} requirements.txt
RUN pip install --no-cache-dir -r requirements.txt && pip uninstall -y pip
COPY app/app.py .

# Run as a normal user, not root
RUN useradd --create-home appuser
USER appuser

EXPOSE 8000
CMD ["python", "app.py"]