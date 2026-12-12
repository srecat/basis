.PHONY: lab01 lab02 lab03 lab04 lab05 lab06 lab10 lab11 lab12 lab13 lab14 lab15 clean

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

clean:
	@rm -f labs/*/expected/output.txt
	@echo "✅ Cleaned up expected outputs."


