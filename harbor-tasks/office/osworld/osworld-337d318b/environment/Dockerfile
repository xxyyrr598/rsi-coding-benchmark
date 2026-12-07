FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p /home/user/Desktop
COPY ["input/0125501173e9c97f3b74.pdf", "/home/user/Desktop/invoice TII-20220301-90.pdf"]
RUN mkdir -p /home/user/Desktop
COPY ["input/7fc8f6f7a12e9ed1a8d8.pdf", "/home/user/Desktop/Invoice # GES-20220215-82.pdf"]
RUN mkdir -p /home/user/Desktop
COPY ["input/50d387fa76414ff03dcb.pdf", "/home/user/Desktop/Invoice # 243729.pdf"]
RUN mkdir -p /home/user/Desktop
COPY ["input/5ea5f4ac9e96aea902d3.pdf", "/home/user/Desktop/Bank-Statement.pdf"]
