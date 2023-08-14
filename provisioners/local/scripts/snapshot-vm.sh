#!/bin/sh
set -euo pipefail

vm_name="$VM_NAME"
snapshot_name="$SNAPSHOT_NAME"

echo "Taking '$snapshot_name' snapshot for the '$vm_name' virtual machine..."

prlctl snapshot "$vm_name" --name "$snapshot_name"

echo "Finish: Taking '$snapshot_name' snapshot for the '$vm_name' virtual machine"
