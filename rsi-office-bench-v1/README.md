# rsi-office/bench-v1

RSI office benchmark：120 个 harbor 任务，取自 DocOps、OSWorld、Spider2-Lite、TheAgentCompany。

- **train 60 道**：30 道已解（agent 做出来）+ 30 道未解（agent 没做出来），通过率固定 50%，用于难度校准
- **test 60 道**：50 道不给结果（`-`，未验证）+ 10 道硬题保留实测 `0.0`。配比按 train 的普通题比例对齐

## 目录结构

```
.
├── dataset.toml                  # harbor 数据集清单，含 120 个任务的 digest
├── tasks/
│   ├── document/                 # 54（docx / pdf）
│   ├── presentation/             # 29（pptx）
│   ├── spreadsheet/              # 11（xlsx）
│   └── sql/                      # 26（SQLite）
├── selection/
│   ├── OFFICE_TRAIN_60.tsv       # train 清单，含实测 reward
│   └── OFFICE_TEST_60.tsv        # test 清单
└── skills/
    ├── office-document-v0/
    ├── office-presentation-v0/
    ├── office-spreadsheet-v0/
    └── office-sql-analysis-v0/
```

`selection/*.tsv` 的列：

| 列 | 说明 |
|---|---|
| `half` | 固定 `office` |
| `task_id` | 任务 id，对应 `tasks/<category>/<task_id>` |
| `source` | `DocOps` / `OSWorld` / `Spider2-Lite` / `TheAgentCompany` |
| `category` | `document` / `presentation` / `spreadsheet` / `sql` |
| `split` | `train` / `test` |
| `agent_reward` | train 为实测值（1.0 / 0.0 / 部分分）；test 多为 `-`（未验证），10 道硬题为 `0.0` |
| `agent_model` | 实测所用配置 |
| `path` | 相对路径 |

## 用法

单个任务：

```bash
harbor run -p tasks/document/<task_id> -a codex -m <model> \
  -o <jobs_dir> --skill skills/office-document-v0
```

整个数据集：

```bash
harbor dataset download rsi-office/bench-v1 -o <dir>
harbor run -p <dir>/tasks -a codex -m <model>
```

## 注意

- 结果来源为 `codex` + `deepseek-flash`（`reasoning_effort=xhigh`），每题一次。train 的 `agent_reward` 可直接用作难度参考。
- 每个任务包内含 `solution/solve.sh`（参考解：docx/pdf/pptx 为生成脚本，xlsx/sql/OSWorld 为 ground-truth artifact 复制）。若用于防作弊评测，请自行移除或屏蔽 `solution/`。
- 所有任务 `[agent] network_mode = "allowlist"`，agent 阶段只放行模型 API 域名。
- `tasks/sql/` 下 26 道的数据库以 `environment/database.sqlite.gz` 形式存放（解压后最大 168 MB，压缩后合计约 550 MB），Dockerfile 在构建时解压回 `/workspace/database.sqlite`，运行时路径不变。包体约 1.0 GB，其中 `tasks/presentation/` 418 MB（OSWorld 原始演示文稿，输入/期望/参考解各一份）。
- DocOps 里有 2 道硬题因上游判分器 `slide_by_title()` 使用子串匹配而必然判错，未纳入本包。
