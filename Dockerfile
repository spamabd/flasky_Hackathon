# Stage 1: Build phase
FROM python:3.9-slim AS builder
WORKDIR /app

# Requirements ka poora folder copy karein taake heroku.txt mil sake
COPY requirements/ requirements/
RUN pip install --user -r requirements/prod.txt

# Stage 2: Final Production phase
FROM python:3.9-slim
WORKDIR /app
COPY --from=builder /root/.local /root/.local
COPY . .
ENV PATH=/root/.local/bin:$PATH
EXPOSE 5000
CMD ["flask", "run", "--host=0.0.0.0"]

