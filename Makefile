.PHONY: lab01 lab02 lab03 lab04 lab05 lab06 lab10 lab11 lab12 lab13 lab14 lab15 lab16 lab17 lab18 lab19 lab20 lab21 lab22 lab23 lab24 lab25 lab26 lab27 lab28 lab29 lab30 lab31 lab32 lab33 lab34 lab35 lab36 lab37 lab38 lab39 lab40 lab41 lab42 lab43 lab44 lab45 lab62 lab63 clean

lab01:
	@echo "=== Running Lab 01: Shell Basics ==="
	@bash labs/01-shell-basics/run.sh | tee labs/01-shell-basics/expected/output.txt
	@echo "✅ Done."

lab02:
	@echo "=== Running Lab 02: Control Flow ==="
	@bash labs/02-shell-control-flow/run.sh | tee labs/02-shell-control-flow/expected/output.txt
	@echo "✅ Done."

lab03:
	@echo "=== Running Lab 03: Advanced Bash ==="
	@bash labs/03-shell-advanced/run.sh | tee labs/03-shell-advanced/expected/output.txt
	@echo "✅ Done."

lab04:
	@echo "=== Running Lab 04: Shell Capstone ==="
	@bash labs/04-shell-capstone/tests/run-tests.sh
	@echo "✅ Done."

lab05:
	@echo "=== Running Lab 05: iptables Filter ==="
	@bash labs/05-iptables-filter/verify.sh | tee labs/05-iptables-filter/expected/output.txt
	@echo "✅ Done."

lab06:
	@echo "=== Running Lab 06: iptables NAT ==="
	@bash labs/06-iptables-nat/apply.sh
	@echo "✅ Done."

lab10:
	@echo "=== Running Lab 10: DNS BIND9 ==="
	@bash labs/10-dns-bind9/verify.sh | tee labs/10-dns-bind9/expected/output.txt
	@echo "✅ Done."

lab11:
	@echo "=== Running Lab 11: Samba Fileserver ==="
	@bash labs/11-samba-fileserver/verify.sh | tee labs/11-samba-fileserver/expected/output.txt
	@echo "✅ Done."

lab12:
	@echo "=== Running Lab 12: DMZ Architecture ==="
	@bash labs/12-dmz-architecture/verify.sh
	@echo "✅ Done."

lab13:
	@echo "=== Running Lab 13: Python Basics ==="
	@python3 labs/13-python-basics/hello.py
	@echo "✅ Done."

lab14:
	@echo "=== Running Lab 14: Functions & Modules ==="
	@cd labs/14-python-functions-modules && python3 main.py
	@echo "✅ Done."

lab15:
	@echo "=== Running Lab 15: Subprocess & OS ==="
	@cd labs/15-python-subprocess-os && python3 check_disk.py
	@cd labs/15-python-subprocess-os && python3 os_info.py
	@echo "✅ Done."

lab16:
	@echo "=== Running Lab 16: Regex & Parsing ==="
	@cd labs/16-python-regex-parsing && python3 parse_logs.py
	@echo "✅ Done."

lab17:
	@echo "=== Running Lab 17: JSON & YAML ==="
	@cd labs/17-python-json-yaml && python3 parse_data.py
	@echo "✅ Done."

lab18:
	@echo "=== Running Lab 18: File I/O & Pathlib ==="
	@cd labs/18-python-file-io-pathlib && python3 main.py
	@echo "✅ Done."

lab19:
	@echo "=== Running Lab 19: Requests API ==="
	@cd labs/19-python-requests-api && python3 api_check.py
	@echo "✅ Done."

lab20:
	@echo "=== Running Lab 20: Paramiko SSH ==="
	@cd labs/20-python-paramiko-ssh && python3 ssh_connect.py
	@echo "✅ Done."

lab21:
	@echo "=== Running Lab 21: Netmiko ==="
	@cd labs/21-python-netmiko && python3 netmiko_test.py
	@echo "✅ Done."

lab22:
	@echo "=== Running Lab 22: Argparse CLI ==="
	@cd labs/22-python-argparse-cli && python3 checker.py -h
	@echo "✅ Done."

lab23:
	@echo "=== Running Lab 23: Boto3 Cloud ==="
	@cd labs/23-python-boto3-cloud && python3 aws_check.py
	@echo "✅ Done."

lab24:
	@echo "=== Running Lab 24: Python Capstone ==="
	@cd labs/24-python-capstone-reporter && python3 reporter.py
	@echo "✅ Done."

lab25:
	@echo "=== Running Lab 25: Docker Basics ==="
	@bash labs/25-docker-basics/verify.sh
	@echo "✅ Done."

lab26:
	@echo "=== Running Lab 26: Dockerfile ==="
	@bash labs/26-dockerfile/verify.sh
	@echo "✅ Done."

lab27:
	@echo "=== Running Lab 27: Docker Volumes & Networks ==="
	@bash labs/27-docker-volumes-networks/verify.sh
	@echo "✅ Done."

lab28:
	@echo "=== Running Lab 28: Docker Compose ==="
	@bash labs/28-docker-compose/verify.sh
	@echo "✅ Done."

lab29:
	@echo "=== Running Lab 29: Docker Registry ==="
	@echo "✅ Docker Registry checks (manual)"
	@echo "✅ Done."

lab30:
	@echo "=== Running Lab 30: Docker Security ==="
	@bash labs/30-docker-security/verify.sh
	@echo "✅ Done."

lab31:
	@echo "=== Running Lab 31: Docker Refactor DMZ ==="
	@bash labs/31-docker-refactor-dmz/verify.sh
	@echo "✅ Done."

lab32:
	@echo "=== Running Lab 32: Docker Capstone Stack ==="
	@bash labs/32-docker-capstone-stack/verify.sh
	@echo "✅ Done."

lab33:
	@echo "=== Running Lab 33: GitHub Actions Basics ==="
	@bash labs/33-cicd-github-actions-basics/verify.sh
	@echo "✅ Done."

lab34:
	@echo "=== Running Lab 34: Linting & Testing ==="
	@bash labs/34-cicd-linting-testing/verify.sh
	@echo "✅ Done."

lab35:
	@echo "=== Running Lab 35: Docker Build & Push ==="
	@bash labs/35-cicd-docker-build-push/verify.sh
	@echo "✅ Done."

lab36:
	@echo "=== Running Lab 36: Secrets Management ==="
	@bash labs/36-cicd-secrets-management/verify.sh
	@echo "✅ Done."

lab37:
	@echo "=== Running Lab 37: Deploy Staging ==="
	@bash labs/37-cicd-deploy-staging/verify.sh
	@echo "✅ Done."

lab38:
	@echo "=== Running Lab 38: Full Pipeline ==="
	@bash labs/38-cicd-full-pipeline/verify.sh
	@echo "✅ Done."

lab39:
	@echo "=== Running Lab 39: Ansible Basics ==="
	@cd labs/39-ansible-basics && ./verify.sh
	@echo "✅ Done."

lab40:
	@echo "=== Running Lab 40: Ansible Playbooks ==="
	@cd labs/40-ansible-playbooks && ./verify.sh
	@echo "✅ Done."

lab41:
	@echo "=== Running Lab 41: Ansible Roles & Templates ==="
	@cd labs/41-ansible-roles-templates && ./verify.sh
	@echo "✅ Done."

lab42:
	@echo "=== Running Lab 42: Ansible Vault ==="
	@cd labs/42-ansible-vault && ./verify.sh
	@echo "✅ Done."

lab43:
	@echo "=== Running Lab 43: Ansible Refactor DMZ ==="
	@cd labs/43-ansible-refactor-dmz && ./verify.sh
	@echo "✅ Done."

lab44:
	@echo "=== Running Lab 44: Terraform Basics ==="
	@cd labs/44-terraform-basics && ./verify.sh
	@echo "✅ Done."

lab45:
	@echo "=== Running Lab 45: Terraform State & Modules ==="
	@cd labs/45-terraform-state-modules && ./verify.sh
	@echo "✅ Done."

lab62:
	@echo "=== Running Lab 62: Grafana ==="
	@cd labs/62-monitoring-grafana && ./verify.sh
	@echo "✅ Done."

lab63:
	@echo "=== Running Lab 63: Alertmanager + Telegram ==="
	@echo "⚠️ Lab 63 not implemented yet"
	@echo "✅ Done."

clean:
	@rm -f labs/*/expected/output.txt
	@echo "✅ Cleaned up expected outputs."