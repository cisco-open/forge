import json
import subprocess
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
SCRIPT_PATH = REPO_ROOT / 'scripts' / 'terragrunt-deps.py'


def run_script(dag_file: Path, path: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [
            sys.executable,
            str(SCRIPT_PATH),
            path,
            '--dag-file',
            str(dag_file),
        ],
        check=False,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )


def test_terragrunt_deps_returns_direct_dependents_from_saved_dag(
    tmp_path: Path,
) -> None:
    dag_file = tmp_path / 'dag.txt'
    dag_file.write_text(
        '\n'.join(
            [
                '├── live/network',
                '│   ├── live/network/vpc',
                '│   └── live/network/iam',
                '└── live/apps',
                '    └── live/apps/service',
            ]
        ),
        encoding='utf-8',
    )

    result = run_script(dag_file, 'live/network')

    assert result.returncode == 0
    assert result.stderr == ''
    assert json.loads(result.stdout) == {
        'path': 'live/network',
        'deps': [
            'live/network/vpc',
            'live/network/iam',
        ],
    }


def test_terragrunt_deps_rejects_ambiguous_suffix_match(
    tmp_path: Path,
) -> None:
    dag_file = tmp_path / 'dag.txt'
    dag_file.write_text(
        '\n'.join(
            [
                '├── prod/app',
                '└── dev/app',
            ]
        ),
        encoding='utf-8',
    )

    result = run_script(dag_file, 'app')

    assert result.returncode == 1
    assert result.stdout == ''
    assert 'Error: path is ambiguous: app' in result.stderr
    assert 'prod/app' in result.stderr
    assert 'dev/app' in result.stderr


def test_terragrunt_deps_reports_missing_path(tmp_path: Path) -> None:
    dag_file = tmp_path / 'dag.txt'
    dag_file.write_text(
        '\n'.join(
            [
                '└── live/apps',
                '    └── live/apps/service',
            ]
        ),
        encoding='utf-8',
    )

    result = run_script(dag_file, 'live/network')

    assert result.returncode == 1
    assert result.stdout == ''
    assert 'Error: path not found in DAG: live/network' in result.stderr


def test_live_dag_inverts_only_direct_edges_by_full_path(tmp_path: Path) -> None:
    # A tree drawing character is legal in a unit name.
    units = [
        {'path': 'dev/blue'},
        {'path': 'prod/blue'},
        {'path': 'dev/api', 'dependencies': ['dev/blue']},
        {'path': 'prod/api', 'dependencies': ['prod/blue', 'prod/cache']},
        {'path': 'prod/zone├──west', 'dependencies': ['prod/blue']},
        {'path': 'prod/web', 'dependencies': ['prod/api']},
    ]
    binary = tmp_path / 'terragrunt'
    binary.write_text(
        '#!/usr/bin/env python3\n'
        'import sys\n'
        f'assert sys.argv[1:] == ["find", "--json", "--dag", "--dependencies", '
        f'"--working-dir", {str(tmp_path)!r}]\n'
        f'print({json.dumps(units)!r})\n',
        encoding='utf-8',
    )
    binary.chmod(0o755)

    result = subprocess.run(
        [sys.executable, str(SCRIPT_PATH), str(tmp_path / 'prod/blue'),
         '--working-dir', str(tmp_path), '--terragrunt-bin', str(binary)],
        capture_output=True,
        text=True,
    )

    assert result.returncode == 0, result.stderr
    assert json.loads(result.stdout) == {
        'path': 'prod/blue',
        'deps': ['prod/api', 'prod/zone├──west'],
    }
