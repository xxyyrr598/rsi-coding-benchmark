FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p '/home/user/Desktop/students work/' '/home/user/Desktop/Lec powerpoint/' '/home/user/Desktop/Grammar test/' '/home/user/Desktop/Grammar rules PDF/' /home/user/Desktop/FDI/
RUN mkdir -p /home/user/Desktop
COPY ["input/056aa96ee8a65501e3bd.docx", "/home/user/Desktop/Grammer test 1.docx"]
RUN mkdir -p /home/user/Desktop
COPY ["input/608382cbb95a5b996f46.docx", "/home/user/Desktop/Grammer test 2.docx"]
RUN mkdir -p /home/user/Desktop
COPY ["input/afe00a9162aa873ce0a8.docx", "/home/user/Desktop/Grammer test 3.docx"]
RUN mkdir -p /home/user/Desktop
COPY ["input/109675a8349f8aa0586e.docx", "/home/user/Desktop/Answer.docx"]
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
COPY ["input/91c913370737c3469214.xlsx", "/home/user/Desktop/Course Timetable.xlsx"]
