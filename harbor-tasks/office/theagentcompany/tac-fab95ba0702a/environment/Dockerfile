FROM python:3.11-slim
RUN pip install --no-cache-dir pandas==2.2.3 openpyxl PyPDF2
WORKDIR /workspace
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_00.pdf", "/workspace/inputs/annual-reports/adobe-10k-2023.pdf"]
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_01.pdf", "/workspace/inputs/annual-reports/apple-10k-2023.pdf"]
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_02.pdf", "/workspace/inputs/annual-reports/goog-10-k-2023.pdf"]
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_03.pdf", "/workspace/inputs/annual-reports/meta-10k-2023.pdf"]
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_04.pdf", "/workspace/inputs/annual-reports/microsoft-10k-2023.pdf"]
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_05.pdf", "/workspace/inputs/annual-reports/nvidia-10k-2023.pdf"]
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_06.pdf", "/workspace/inputs/annual-reports/oracle-10k-2023.pdf"]
RUN mkdir -p /workspace/inputs/annual-reports
COPY ["input_07.pdf", "/workspace/inputs/annual-reports/tesla-10k-2023.pdf"]
