FROM harbor-claude-code-base:2.1.114

COPY excelc_008_reorder_tabs_and_apply_review_theme_seed.xlsx /root/excelc_008_reorder_tabs_and_apply_review_theme_seed.xlsx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
