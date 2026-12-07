FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p /home/user/Desktop
COPY ["input/c26611afb49ede25dca5.pptx", "/home/user/Desktop/4.3-Template_4.29.2016.pptx"]
RUN mkdir -p /home/user/Desktop
COPY ["input/89de33f4d724ebfab8a1.png", "/home/user/Desktop/pic1.png"]
RUN mkdir -p /home/user/Desktop
COPY ["input/98413a931a6ef0f15110.png", "/home/user/Desktop/pic2.png"]
RUN mkdir -p /home/user/Desktop
COPY ["input/95f64514f7cf5960e6f6.png", "/home/user/Desktop/pic3.png"]
RUN mkdir -p /home/user/Desktop
COPY ["input/b47abd3a6c922a2b11dd.png", "/home/user/Desktop/pic4.png"]
RUN mkdir -p /home/user/Desktop
COPY ["input/12beb2c257991d056b99.png", "/home/user/Desktop/pic5.png"]
RUN mkdir -p /home/user/Desktop
COPY ["input/b034d6304c2f1b1423fb.png", "/home/user/Desktop/pic6.png"]
