# Office benchmark candidates

This directory contains a **provisional selection manifest**. Conversion drafts for these tasks are in [`../office-harbor/`](../office-harbor/); they still require external input preparation and runtime verification. Task selection, reference solutions, verifier adaptation, and validation remain in progress.

| Category | OSWorld | TheAgentCompany | DocOps | Spider 2.0 Lite | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
| Spreadsheet and data | 43 | 7 | 0 | 0 | 50 |
| Document | 26 | 2 | 22 | 0 | 50 |
| Presentation | 43 | 0 | 7 | 0 | 50 |
| SQL analysis | 0 | 0 | 0 | 50 | 50 |
| Total | 112 | 9 | 29 | 50 | 200 |

Each category is provisionally split into 25 train and 25 test tasks. The `leakage_group` records identified shared materials and same-database groupings; further review is required, including cross-category and semantic similarity. Splits can change.

## Files

- `manifest.jsonl`: one complete candidate record per line, including the upstream ID, instruction, pinned source revision, provenance links, provisional split, planned skill and reference-material status.
- `manifest.csv`: the same records in a form convenient for filtering and review. Lists are encoded as JSON strings.

The four `skill_id` values are planned identifiers; the Office initial skills have not yet been written. `reference_material_candidate` means that upstream reference material has been identified, not that it is complete or that grading works. The remaining tasks are marked `supplement_needs_reference`; their correct outputs or executable solutions must be prepared and independently checked. Some SQL tasks have published expected result CSVs but no published reference SQL.

## Materials and verification

No Office task environments, input files, reference outputs, databases, images, or project-specific verifier packages are distributed in this directory. Follow the pinned upstream links and prepare task inputs separately. Some upstream tasks rely on GUI workflows, services, or trajectory and chat checkpoints; adapting them to local file-based evaluation may change the task or scoring and must be documented. Source materials and their original licenses should be reviewed before redistribution.

The identified OSWorld reference links have only been checked for availability; they have not all been downloaded or confirmed to represent complete correct outputs. The 24 selected Spider tasks with upstream reference SQL still require their database snapshots and an adapted local evaluator. Other SQL tasks require a reference query. Some TheAgentCompany materials have been retrieved locally but are not included here. DocOps supplies task directories and verifiers, but complete executable reference solutions have not been located for the selected tasks; bundled upstream skills also require review before a controlled skill comparison.

For every task, run a checked reference solution and confirm it passes, then run an empty submission or unmodified input and confirm it fails. Check that the verifier covers the task requirements, and replace unreliable tasks. **None of the 200 candidates has completed these checks or a model baseline run.** The 30%–60% target pass rate remains unmeasured.

Planned per-category initial skills must be shared between the corresponding train and test tasks. They are not the Coding skills in the repository root.
