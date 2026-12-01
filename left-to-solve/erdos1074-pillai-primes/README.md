# Pillai primes: a kernel-checked finite certificate

This directory contains a Lean 4 proof for the warm-up problem
[\`Erdos1074.erdos_1074.variants.PillaiPrimes_init\`](https://lefttosolve.com/p/Erdos1074.erdos_1074.variants.PillaiPrimes_init/) from [Left to Solve](https://lefttosolve.com/).

The statement is

\`\`\`lean
nth PillaiPrimes '' (Set.Icc 0 5) = {23, 29, 59, 61, 67, 71}
\`\`\`

The proof makes the finite computation explicit. It first rewrites the definition of a Pillai prime to a bounded predicate, then lets Lean's kernel check one finite certificate for the six values and their predecessor counts. It uses \`decide\`, and does not use \`sorry\`, axioms, or \`native_decide\`.

## Verification

The proof was checked with Lean \`4.33.1\` against \`google-deepmind/formal-conjectures\` at commit \`9097e2f90e66d2f6244209cb1c07f7120d17ec53\`.

\`\`\`bash
export FC_DIR=/path/to/formal-conjectures
git -C "$FC_DIR" checkout 9097e2f90e66d2f6244209cb1c07f7120d17ec53
"$PWD/left-to-solve/erdos1074-pillai-primes/verify.sh"
\`\`\`

The theorem is an independent replay of a problem that is already marked solved on Left to Solve. It is shared as a small, reproducible formalization exercise rather than as a new first-solve claim.
