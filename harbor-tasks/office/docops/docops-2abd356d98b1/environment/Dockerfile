FROM harbor-claude-code-base:2.1.114

COPY excelc_007_delete_archive_and_generate_cover_note_seed.xlsx /root/excelc_007_delete_archive_and_generate_cover_note_seed.xlsx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
