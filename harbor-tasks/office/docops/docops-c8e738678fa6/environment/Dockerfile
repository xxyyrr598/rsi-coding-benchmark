FROM harbor-claude-code-base:2.1.114

COPY ppt_009_metric_conflict_reasoning_seed.pptx /root/ppt_009_metric_conflict_reasoning_seed.pptx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills

# Copy skills to common agent-specific locations.
