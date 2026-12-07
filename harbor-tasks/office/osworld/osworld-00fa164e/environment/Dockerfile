FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p /home/user/Documents/awesome-desktop/
RUN mkdir -p /home/user/Documents/awesome-desktop
COPY ["input/9a4cff2a917427aa01ac.docx", "/home/user/Documents/awesome-desktop/awe_desk_env.docx"]
RUN mkdir -p /home/user/Documents/awesome-desktop
COPY ["input/9472ee24e11211de809b.xlsx", "/home/user/Documents/awesome-desktop/expe-results.xlsx"]
