# rsi-coding/bench-v1

RSI coding benchmark：120 个 harbor 任务，取自 SWE-Gym 与 SWE-bench-Live。

- **train 60 道**：30 道已解（agent 做出来）+ 30 道未解（agent 没做出来），通过率固定 50%，用于难度校准
- **test 60 道**：只给题目，**不给任何结果**，一律视为未验证

## 目录结构

```
.
├── dataset.toml                 # harbor 数据集清单，含 120 个任务的 digest
├── tasks/
│   ├── implementation/          # 33 个 train + 33 个 test
│   └── bugfix/                  # 27 个 train + 27 个 test
├── selection/
│   ├── CODING_TRAIN_60.tsv      # train 清单，含实测 reward
│   └── CODING_TEST_60.tsv       # test 清单，reward 列一律为 -
└── skills/
    ├── coding-implementation-v0/
    └── coding-bugfix-v0/
```

`selection/*.tsv` 的列：

| 列 | 说明 |
|---|---|
| `half` | 固定 `coding` |
| `task_id` | 任务 id，对应 `tasks/<category>/<task_id>` |
| `source` | `swegym` 或 `swe-live` |
| `category` | `implementation` 或 `bugfix` |
| `split` | `train` / `test` |
| `agent_reward` | train 为实测值（1.0/0.0）；test 为 `-`（未验证） |
| `agent_model` | 实测所用配置 |
| `path` | 相对路径 |

## 用法

单个任务：

```bash
harbor run -p tasks/implementation/<task_id> -a codex -m <model> \
  -o <jobs_dir> --skill skills/coding-implementation-v0
```

整个数据集：

```bash
harbor dataset download rsi-coding/bench-v1 -o <dir>
harbor run -p <dir>/tasks -a codex -m <model>
```

## 注意

- 结果来源为 `codex` + `deepseek-flash`（`reasoning_effort=xhigh`），每题一次。train 的 `agent_reward` 可直接用作难度参考。
- 每个任务包内含 `solution/`（参考补丁）和 `tests/config.json`（FAIL_TO_PASS / PASS_TO_PASS 清单）。若用于防作弊评测，请自行移除或屏蔽 `solution/`。
- `[agent] network_mode = "allowlist"`，agent 阶段只放行模型 API 域名。
- 任务镜像来自公开的 `sweb.eval.x86_64.*`，首次运行需拉取。
