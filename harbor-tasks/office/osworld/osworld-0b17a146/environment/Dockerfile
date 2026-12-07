FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p /home/user/Desktop
COPY ["input/f66971b879a79a55db3e.docx", "/home/user/Desktop/H2O_Factsheet_WA.docx"]
