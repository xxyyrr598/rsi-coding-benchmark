FROM harbor-claude-code-base:2.1.114

COPY excel_007_exception_credit_extraction_seed.xlsx /root/excel_007_exception_credit_extraction_seed.xlsx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills

# Copy skills to common agent-specific locations.
