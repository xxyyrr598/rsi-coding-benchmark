FROM harbor-codex-base:2.1.114

COPY wordxr_004_mou_template_scope_term_and_contacts_seed.docx /root/wordxr_004_mou_template_scope_term_and_contacts_seed.docx
COPY scope_note.pdf /root/scope_note.pdf
COPY term_sheet.docx /root/term_sheet.docx
COPY partner_contacts.xlsx /root/partner_contacts.xlsx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
