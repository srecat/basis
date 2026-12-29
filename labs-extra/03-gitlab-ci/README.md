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

## Грабли и решения (что было сложно)

- **GitLab CE на 3.7 ГБ RAM** — Puma/Sidekiq падали (OOM), nginx отдавал 502/000.
  - Решение: RAM до 5.6 ГБ, полный Shutdown → Start (не reboot).
- **`external_url` закомментирован** — токен runner'а не верифицировался (`403`/`is not valid`).
  - Решение: `external_url 'http://gitlab.hlab.lan'` в `/etc/gitlab/gitlab.rb` + `gitlab-ctl reconfigure`.
- **`hosts` на Windows/admin** не резолвил `gitlab.hlab.lan` — браузер/curl не видели имя.
  - Решение: `10.10.10.40 gitlab.hlab.lan` в `/etc/hosts` (и в `C:\Windows\System32\drivers\etc\hosts`).
- **Runner резолвит, а джоба — нет** (`Could not resolve host: gitlab.hlab.lan`).
  - Причина: Docker executor не пробрасывает `--add-host` в дочерние контейнеры джоб.
  - Решение: `extra_hosts = ["gitlab.hlab.lan:10.10.10.40"]` в `[runners.docker]` `config.toml` + `docker restart gitlab-runner`.
- **`initial_root_password` удалён** — сброс через `gitlab-rake "gitlab:password:reset[root]"`.

## Скриншоты
- Pipeline #1 Passed: `docs/screenshots/pipeline-extra03.png`
