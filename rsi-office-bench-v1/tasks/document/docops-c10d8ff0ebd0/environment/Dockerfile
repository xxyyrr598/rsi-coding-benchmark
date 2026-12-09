FROM harbor-codex-base:2.1.114

COPY wordxr_003_due_diligence_exhibit_index_sectioned_appendix_seed.docx /root/wordxr_003_due_diligence_exhibit_index_sectioned_appendix_seed.docx
COPY response_fields.xlsx /root/response_fields.xlsx
COPY release_extract.pdf /root/release_extract.pdf
COPY exhibit_rows.docx /root/exhibit_rows.docx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
