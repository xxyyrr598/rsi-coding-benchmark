FROM python:3.11-slim
RUN pip install --no-cache-dir pandas==2.2.3 openpyxl PyPDF2
WORKDIR /workspace
RUN mkdir -p /workspace/inputs
COPY ["input_00.pdf", "/workspace/inputs/i-9.pdf"]
RUN mkdir -p /workspace/inputs
COPY ["input_01.csv", "/workspace/inputs/TAC_personell_data.csv"]
