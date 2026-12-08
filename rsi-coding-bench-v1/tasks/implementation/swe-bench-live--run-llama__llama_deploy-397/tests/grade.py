from __future__ import annotations
import json, re, sys
from enum import Enum
from pathlib import Path

def parse_log_pytest(log: str, test_spec: "TestSpec") -> dict[str, str]:
    """
    Copied from SWE-bench/swebench/harness/constants/__init__.py
    """
    # pytest colours its output on a TTY ("\x1b[32mPASSED\x1b[0m ..."), which
    # would defeat the startswith() check below. Strip ANSI escapes before parsing.
    log = re.sub(r"\x1b\[[0-9;]*[A-Za-z]", "", log)
    class TestStatus(Enum):
        FAILED = "FAILED"
        PASSED = "PASSED"
        SKIPPED = "SKIPPED"
        ERROR = "ERROR"
        XFAIL = "XFAIL"
        XPASS = "XPASS"
    test_status_map = {}
    for line in log.split("\n"):
        if any([line.startswith(x.value) for x in TestStatus]):
            status, _, rest = line.partition(" ")
            # Parametrized pytest ids may contain spaces (SWE-bench #279), so take the
            # whole node id instead of the first whitespace-separated token.
            test_id = _pytest_node_id(rest)
            if not test_id:
                continue
            # "SKIPPED [N] path:line: reason" is a summary line; [N] is not a test
            if status == TestStatus.SKIPPED.value and re.fullmatch(r"\[\d+\]", test_id):
                continue
            test_status_map[test_id] = status
    return test_status_map

def _pytest_node_id(rest: str) -> str:
    """
    The pytest node id at the start of a short-summary line, after the status word.

    The id ends at the first whitespace outside its [...] parameters, which keeps
    spaces and " - " inside parameters (e.g. "test_unparse[a - b-a - b]") and drops
    whatever follows the id: " - <message>" on FAILED/ERROR/XFAIL lines and the bare
    reason on XPASS lines. If the brackets never balance, fall back to the first
    whitespace-separated token, as before.
    """
    rest = rest.strip()
    depth = 0
    for i, ch in enumerate(rest):
        if ch == "[":
            depth += 1
        elif ch == "]":
            depth = max(depth - 1, 0)
        elif ch.isspace() and depth == 0:
            return rest[:i]
    if depth == 0:
        return rest
    tokens = rest.split()
    return tokens[0] if tokens else ""

def resolve_test_case(case: str, statuses: dict[str, str]) -> str | None:
    """
    The key in `statuses` for the expected test id `case`, or None if it has no result.
    """
    if case in statuses:
        return case
    if case.count("[") > case.count("]"):
        matches = [k for k in statuses if k.split(maxsplit=1)[0] == case]
        if matches and len({statuses[k] for k in matches}) == 1:
            return matches[0]
    return None

def default_pytest_parser(log: str) -> dict[str, str]:
    mapping = parse_log_pytest(log, None)
    for test in mapping.keys():
        # Pytest XFAIL means an expected failure remained expected. SWE-bench
        # grading treats XFAIL identically to PASSED for FAIL_TO_PASS and as
        # maintained for PASS_TO_PASS, so do not collapse it into fail here.
        if mapping[test].upper() == 'XFAIL':
            mapping[test] = 'pass'
        elif 'pass' in mapping[test].lower():
            mapping[test] = 'pass'
        elif 'skip' in mapping[test].lower():
            mapping[test] = 'skip'
        else:
            mapping[test] = 'fail'
    return mapping

config=json.loads(Path('/tests/config.json').read_text(encoding='utf-8'))
log=Path('/logs/verifier/test.log').read_text(encoding='utf-8',errors='replace')
statuses=default_pytest_parser(log)
expected={k:config[k] for k in ('FAIL_TO_PASS','PASS_TO_PASS')}
keys={test:resolve_test_case(test,statuses) for seq in expected.values() for test in seq}
def with_status(tests,word):
    return sorted(t for t in set(tests) if keys[t] is not None and word in statuses[keys[t]].lower())
report={'instance_id':config['instance_id'], 'resolved':False}
for kind,tests in expected.items():
    report[kind]={'success':with_status(tests,'pass'),'failure':with_status(tests,'fail'),
                  'missing':sorted(t for t in set(tests) if keys[t] is None)}
f2p=set(expected['FAIL_TO_PASS']).issubset(set(report['FAIL_TO_PASS']['success']))
p2p=all(keys[t] is not None for t in expected['PASS_TO_PASS'])
report['resolved']=bool(f2p and p2p and not report['PASS_TO_PASS']['failure'] and not report['FAIL_TO_PASS']['failure'])
Path('/logs/verifier/report.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
Path('/logs/verifier/reward.txt').write_text('1\n' if report['resolved'] else '0\n',encoding='utf-8')
print(json.dumps({'resolved':report['resolved'], 'F2P':report['FAIL_TO_PASS'], 'P2P':report['PASS_TO_PASS']}))
sys.exit(0 if report['resolved'] else 1)
