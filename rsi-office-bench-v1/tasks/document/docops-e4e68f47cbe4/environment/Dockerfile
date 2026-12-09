FROM harbor-codex-base:2.1.114

COPY pdfxr_001_board_packet_cover_appendix_refresh_and_bookmarks_seed.pdf /root/pdfxr_001_board_packet_cover_appendix_refresh_and_bookmarks_seed.pdf
COPY public_agenda.pdf /root/public_agenda.pdf
COPY public_minutes.pdf /root/public_minutes.pdf
COPY finance_memo.docx /root/finance_memo.docx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
