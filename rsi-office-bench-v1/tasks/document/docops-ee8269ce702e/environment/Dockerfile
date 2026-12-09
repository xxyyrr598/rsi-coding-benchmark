FROM harbor-codex-base:2.1.114

COPY wordxr_005_closeout_exception_memo_from_om_index_punchlist_and_warranty_log_seed.docx /root/wordxr_005_closeout_exception_memo_from_om_index_punchlist_and_warranty_log_seed.docx
COPY handover_fields.xlsx /root/handover_fields.xlsx
COPY handover_extract.pdf /root/handover_extract.pdf
COPY warranty_rows.docx /root/warranty_rows.docx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
