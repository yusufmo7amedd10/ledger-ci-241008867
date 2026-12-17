#!/usr/bin/env bash
f="$1"
awk -F, '
{
  total++
  cat[$2]++
  if ($3=="APPROVED") { vol+=$4; cvol[$2]+=$4 }
  else { bad++; cbad[$2]++ }
  if ($4>850) high++
}
END {
  print "# Payment Ledger Audit Report"
  print "-Maintainer ID: 241008867"
  print "-Total Transactions: " total
  print "-Approved Volume: $" vol+0
  print "-Flagged or Declined: " bad+0
  print "-High-Value Transactions (>850): " high+0
  print ""
  print "## Breakdown by Category"
  n=asorti(cat, keys)
  for (i=1;i<=n;i++) {
    k=keys[i]
    tag=(cbad[k]>0)?"[REVIEW]":"[CLEAR]"
    printf "-%s: %d transactions ($%d approved, %d issues) %s\n", k, cat[k], cvol[k]+0, cbad[k]+0, tag
  }
}' "$f"
CARD_NUMBER=4111-2222-3333-4444
