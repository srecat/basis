# Extra-03: GitLab CI (self-hosted)

## Цель
Поднять GitLab CE (self-hosted), зарегистрировать runner, настроить `.gitlab-ci.yml` (stages: lint → test → build → deploy), получить зелёный pipeline.

## Что внутри
- GitLab CE (Docker, 10.10.10.40, external_url=http://gitlab.hlab.lan)
- Runner: docker executor, `extra_hosts` для `gitlab.hlab.lan`
- `.gitlab-ci.yml`: 4 stages, `only: [main]` для deploy
- Pipeline #1 — Passed (4/4 jobs)

## Как проверить
- UI: `http://gitlab.hlab.lan` → `ci-demo` → Build → Pipelines → Passed
- Runner: Settings → CI/CD → Runners → Online
- `./verify.sh`

## Зачем
Практика: self-hosted GitLab, runner, CI/CD pipeline, stages, artifacts.
