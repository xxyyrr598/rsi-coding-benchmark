FROM python:3.11-slim
RUN pip install --no-cache-dir pandas==2.2.3 openpyxl PyPDF2
WORKDIR /workspace
RUN mkdir -p /workspace/inputs
COPY ["input_00.csv", "/workspace/inputs/april-attendance-data.csv"]
RUN mkdir -p /workspace/inputs
COPY ["input_01.pdf", "/workspace/inputs/salary-rates.pdf"]
