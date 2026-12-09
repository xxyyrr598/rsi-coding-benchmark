FROM harbor-codex-base:2.1.114

COPY wordxr_002_decision_memorandum_from_minutes_packet_and_vote_log_seed.docx /root/wordxr_002_decision_memorandum_from_minutes_packet_and_vote_log_seed.docx
COPY public_agenda.pdf /root/public_agenda.pdf
COPY public_minutes.pdf /root/public_minutes.pdf
COPY vote_log.xlsx /root/vote_log.xlsx
COPY original_task_description.txt /root/original_task_description.txt
RUN rm -rf /skills /root/.claude/skills /root/.codex/skills /root/.opencode/skill /root/.goose/skills /root/.factory/skills /root/.agents/skills /root/.gemini/skills
