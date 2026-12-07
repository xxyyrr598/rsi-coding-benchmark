FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p '/home/user/Desktop/students work/' '/home/user/Desktop/Lec powerpoint/' '/home/user/Desktop/Grammar test/' '/home/user/Desktop/Grammar rules PDF/' /home/user/Desktop/FDI/
RUN mkdir -p '/home/user/Desktop/students work'
COPY ["input/1a15802ad2c5cbb97c38.docx", "/home/user/Desktop/students work/Zheng He .docx"]
RUN mkdir -p '/home/user/Desktop/students work'
COPY ["input/3b7520ae608c4bc79e2c.docx", "/home/user/Desktop/students work/cassie.docx"]
RUN mkdir -p '/home/user/Desktop/students work'
COPY ["input/d24f0f6ec2b3e27ec700.docx", "/home/user/Desktop/students work/case study.docx"]
RUN mkdir -p '/home/user/Desktop/Grammar rules PDF'
COPY ["input/b84c6cbc4f66ce387d9a.pdf", "/home/user/Desktop/Grammar rules PDF/irregularrules02.pdf"]
RUN mkdir -p '/home/user/Desktop/Grammar rules PDF'
COPY ["input/49bd0b61dfefa8771ff2.pdf", "/home/user/Desktop/Grammar rules PDF/irregularrules01.pdf"]
RUN mkdir -p '/home/user/Desktop/Grammar rules PDF'
COPY ["input/56b9be0b9ca9dc3d5765.pdf", "/home/user/Desktop/Grammar rules PDF/fragrules.pdf"]
RUN mkdir -p '/home/user/Desktop/Grammar rules PDF'
COPY ["input/9c590e4ddaacca70e763.pdf", "/home/user/Desktop/Grammar rules PDF/csfsrules.pdf"]
RUN mkdir -p /home/user/Desktop
COPY ["input/6db552685c718598edf5.docx", "/home/user/Desktop/Public Lecture Teaching Plan.docx"]
RUN mkdir -p /home/user/Desktop
COPY ["input/9731de007376ee3f5ffa.xlsx", "/home/user/Desktop/Course Timetable.xlsx"]
