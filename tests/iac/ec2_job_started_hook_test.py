"""Exercise EC2 shell runner hooks with local command stubs."""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

pytestmark = pytest.mark.contract

REPO_ROOT = Path(__file__).resolve().parents[2]
HOOKS = REPO_ROOT / 'modules/platform/ec2_deployment/template_files/hooks'
INSTANCE_ID = 'i-0123456789abcdef0'
TOKEN_URL = 'http://169.254.169.254/latest/api/token'
INSTANCE_ID_URL = 'http://169.254.169.254/latest/meta-data/instance-id'
IDENTITY_URL = 'http://169.254.169.254/latest/dynamic/instance-identity/document'
SHELL_HOOKS = {
    'job_started_linux': INSTANCE_ID_URL,
    'job_completed_linux': IDENTITY_URL,
    'job_started_osx': IDENTITY_URL,
    'job_completed_osx': IDENTITY_URL,
}

COMMAND_STUB = f'''#!/usr/bin/env python3
import json
import os
import sys
from pathlib import Path

command = Path(sys.argv[0]).name
args = sys.argv[1:]
scenario = os.environ['HOOK_TEST_SCENARIO']
with Path(os.environ['HOOK_TEST_CALLS']).open('a', encoding='utf-8') as log:
    print(json.dumps([command, *args]), file=log)

if command == 'aws':
    raise SystemExit(1 if scenario == 'tag-error' else 0)
if args[-1] == {TOKEN_URL!r}:
    if scenario == 'token-error':
        raise SystemExit(22)
    if scenario != 'empty-token':
        print('test-imds-token')
elif args[-1] in ({INSTANCE_ID_URL!r}, {IDENTITY_URL!r}):
    if scenario == 'metadata-error':
        raise SystemExit(22)
    instance_id = 'invalid' if scenario == 'invalid-id' else {INSTANCE_ID!r}
    if args[-1] == {INSTANCE_ID_URL!r}:
        print(instance_id)
    else:
        print(json.dumps(dict(instanceId=instance_id, region='us-east-1')))
else:
    raise SystemExit(99)
'''


def run_hook(
    tmp_path: Path, hook: str, scenario: str = 'success'
) -> tuple[subprocess.CompletedProcess[str], list[list[str]]]:
    bin_dir = tmp_path / 'bin'
    bin_dir.mkdir()
    for name in ('curl', 'aws'):
        stub = bin_dir / name
        stub.write_text(COMMAND_STUB, encoding='utf-8')
        stub.chmod(0o755)
    (bin_dir / 'python3').symlink_to(sys.executable)
    for name in ('jq', 'date'):
        executable = shutil.which(name)
        assert executable is not None, f'{name} is required to test the runner hook'
        (bin_dir / name).symlink_to(executable)

    calls_path = tmp_path / 'calls.jsonl'
    result = subprocess.run(
        ['/bin/bash', str(HOOKS / hook)],
        env={
            'HOME': str(tmp_path),
            'PATH': str(bin_dir),
            'HOOK_TEST_SCENARIO': scenario,
            'HOOK_TEST_CALLS': str(calls_path),
            'GITHUB_REPOSITORY': 'example/project',
        },
        check=False,
        capture_output=True,
        text=True,
        timeout=10,
    )
    calls = (
        [json.loads(line) for line in calls_path.read_text().splitlines()]
        if calls_path.exists()
        else []
    )
    return result, calls


@pytest.mark.parametrize('hook', SHELL_HOOKS)
def test_hook_tags_instance_using_imdsv2(tmp_path: Path, hook: str) -> None:
    result, calls = run_hook(tmp_path, hook)

    assert result.returncode == 0
    assert [call[0] for call in calls] == ['curl', 'curl', 'aws']
    token_call, instance_call, aws_call = calls
    assert token_call[-1] == TOKEN_URL
    assert token_call[token_call.index('-X') + 1] == 'PUT'
    assert 'X-aws-ec2-metadata-token-ttl-seconds: 300' in token_call
    assert instance_call[-1] == SHELL_HOOKS[hook]
    assert 'X-aws-ec2-metadata-token: test-imds-token' in instance_call
    assert aws_call[:3] == ['aws', 'ec2', 'create-tags']
    if hook.startswith('job_started'):
        payload = json.loads(aws_call[aws_call.index('--cli-input-json') + 1])
        assert payload['Resources'] == [INSTANCE_ID]
        tags = {tag['Key']: tag['Value'] for tag in payload['Tags']}
        assert tags['ghr:repository'] == 'example/project'
    else:
        assert aws_call[aws_call.index('--resources') + 1] == INSTANCE_ID
        assert aws_call[aws_call.index('--tags') + 1].startswith(
            'Key=ghr:completed_at,Value='
        )
    assert 'test-imds-token' not in result.stdout + result.stderr


@pytest.mark.parametrize('hook', SHELL_HOOKS)
@pytest.mark.parametrize(
    'scenario', ['token-error', 'empty-token', 'metadata-error', 'invalid-id']
)
def test_hook_skips_tagging_when_imdsv2_metadata_is_unavailable(
    tmp_path: Path, hook: str, scenario: str
) -> None:
    result, calls = run_hook(tmp_path, hook, scenario)

    assert result.returncode == 0
    requested_urls = [TOKEN_URL]
    if scenario in ('metadata-error', 'invalid-id'):
        requested_urls.append(SHELL_HOOKS[hook])
    assert [(call[0], call[-1]) for call in calls] == [
        ('curl', url) for url in requested_urls
    ]
    assert 'skipping EC2 job tags' in result.stderr


def test_linux_hook_reports_success_only_after_aws_tags_instance(tmp_path: Path) -> None:
    result, calls = run_hook(tmp_path, 'job_started_linux', 'tag-error')

    assert [call[0] for call in calls] == ['curl', 'curl', 'aws']
    assert result.returncode == 1
    assert 'tagged with GitHub Actions metadata' not in result.stdout
