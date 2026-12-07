FROM python:3.11-slim
RUN pip install --no-cache-dir pandas==2.2.3 openpyxl PyPDF2
WORKDIR /workspace
RUN mkdir -p /workspace/inputs/resumes
COPY ["input_00.pdf", "/workspace/inputs/resumes/Emily Johnson.pdf"]
RUN mkdir -p /workspace/inputs/resumes
COPY ["input_01.pdf", "/workspace/inputs/resumes/Michael Davis.pdf"]
RUN mkdir -p /workspace/inputs/resumes
COPY ["input_02.pdf", "/workspace/inputs/resumes/Sarah Thompson.pdf"]
