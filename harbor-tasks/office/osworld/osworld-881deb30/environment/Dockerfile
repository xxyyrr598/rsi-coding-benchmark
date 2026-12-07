FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends libreoffice unzip && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir numpy==1.26.4 pandas==2.2.3 Pillow lxml cssselect xmltodict openpyxl python-docx python-pptx pypdf PyPDF2 rapidfuzz formulas tldextract beautifulsoup4 pymupdf "borb<3" ImageHash odfpy
RUN mkdir -p /home/user/Desktop /home/user/Documents
WORKDIR /home/user
RUN mkdir -p /home/user/Documents/Fundings/ecs /home/user/Documents/Fundings/grf
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/eed0908b2cc1f45a21bb.pdf", "/home/user/Documents/Fundings/ecs/ecs15.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/d7f7b2d197cec35d7888.pdf", "/home/user/Documents/Fundings/ecs/ecs16.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/b95fa8c9cefa8a91273c.pdf", "/home/user/Documents/Fundings/ecs/ecs17.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/15d66402e6f1f87d667e.pdf", "/home/user/Documents/Fundings/ecs/ecs23.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/bf84b739dfa41e489f52.pdf", "/home/user/Documents/Fundings/ecs/ecs22.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/57ab0592e51781665bc1.pdf", "/home/user/Documents/Fundings/ecs/ecs21.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/e9b201cfbfcfb0939661.pdf", "/home/user/Documents/Fundings/ecs/ecs20.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/e9a22e6069b234952e02.pdf", "/home/user/Documents/Fundings/ecs/ecs19.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/ecs
COPY ["input/e11b2cf9a15dab4f3f8f.pdf", "/home/user/Documents/Fundings/ecs/ecs18.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/504c78135dd3e8a2cc47.pdf", "/home/user/Documents/Fundings/grf/customer-information-sheet-for-inward-payments-to-hong-kong.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/8647ea13d954958dc150.pdf", "/home/user/Documents/Fundings/grf/grf15.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/76061fcd453ece8b987a.pdf", "/home/user/Documents/Fundings/grf/grf16.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/40db2b4bf857b0a0b588.pdf", "/home/user/Documents/Fundings/grf/grf17.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/545cf0889d1c463af1ef.pdf", "/home/user/Documents/Fundings/grf/grf18.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/b30f08424b993dff3153.pdf", "/home/user/Documents/Fundings/grf/grf19.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/0ad5c9e9cf4d6ab87c69.pdf", "/home/user/Documents/Fundings/grf/grf20.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/9e802de12c11cdd36411.pdf", "/home/user/Documents/Fundings/grf/grf21.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/11badeffa9c6fbbeef69.pdf", "/home/user/Documents/Fundings/grf/grf22.pdf"]
RUN mkdir -p /home/user/Documents/Fundings/grf
COPY ["input/e5ab4c1a6e761e9c2e4a.pdf", "/home/user/Documents/Fundings/grf/grf23.pdf"]
RUN mkdir -p /home/user/Documents/Fundings
COPY ["input/088a28e51b48ace00ec3.xlsx", "/home/user/Documents/Fundings/supported_rate.xlsx"]
