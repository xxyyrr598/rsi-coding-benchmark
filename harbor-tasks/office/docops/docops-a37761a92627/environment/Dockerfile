FROM harbor-claude-code-base:2.1.114

COPY wordc_010_reason_and_rewrite_summary_note_seed.docx /root/wordc_010_reason_and_rewrite_summary_note_seed.docx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
