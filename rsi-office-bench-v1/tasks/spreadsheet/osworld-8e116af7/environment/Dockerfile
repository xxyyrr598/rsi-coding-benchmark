FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p /home/user/Desktop
COPY ["input/7c98ef28af64385839cd.xlsx", "/home/user/Desktop/my_bookkeeping.xlsx"]
RUN mkdir -p /home/user/Desktop
COPY ["input/b1037ee3e5139452c557.jpeg", "/home/user/Desktop/receipt_0.jpeg"]
RUN mkdir -p /home/user/Desktop
COPY ["input/cc8ca03666edb8c6c5fc.jpg", "/home/user/Desktop/receipt_1.jpg"]
RUN mkdir -p /home/user/Desktop
COPY ["input/5208b7741985d5b33aab.jpg", "/home/user/Desktop/receipt_2.jpg"]
RUN mkdir -p /home/user/Desktop
COPY ["input/7ce5c96ab2bca3d1bd5b.pdf", "/home/user/Desktop/receipt_3.pdf"]
RUN mkdir -p /home/user/Desktop
COPY ["input/323c11f78245fb2518e8.jpg", "/home/user/Desktop/receipt_4.jpg"]
