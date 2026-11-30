#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ "${1:-}" = "destroy" ]; then
  terraform -chdir=infra init -input=false
  terraform -chdir=infra destroy -auto-approve
  exit 0
fi
docker build -t net2008-pa3:1.0 app/
mkdir -p evidence
terraform -chdir=infra init -input=false
terraform -chdir=infra apply -auto-approve -no-color | tee evidence/terraform_apply.txt
ID=$(terraform -chdir=infra output -raw student_id_last4)
ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4=$ID"
ansible-playbook -i ansible/inventory.ini ansible/site.yml -e "student_id_last4=$ID" | tee evidence/ansible_run2.txt
URL=$(terraform -chdir=infra output -raw report_url)
python3 tools/check_report.py "$URL" | tee evidence/check_report.txt
curl -fsS "$URL/summary.json" > evidence/summary.json
