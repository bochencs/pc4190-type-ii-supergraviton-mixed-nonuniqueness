# PC-4190: Non-Uniqueness of the Type II Four-Supergraviton Amplitude under Ten-Dimensional Mixed Two-Level Tree-Level Consistency

Complete mathematical proof, exact rational/angular verification script, and Lean 4.35.0 companion formalization for **PC-4190** (*Selecting the Type II four-supergraviton amplitude with additional ten-dimensional tree-level consistency*).

## Main Result & Scope

**No — the Type II four-supergraviton amplitude is not uniquely forced by the stated mixed massless + first-massive $2 \to 2$ tree-level consistency constraints.** In units where the first massive pole is at $M_1^2 = 1$ ($\alpha' = 4$) and at any fixed Newton constant, starting from the critical ten-dimensional Type IIB tree-level $2 \to 2$ system for external states in the massless (`0`) and first massive (`1`) supermultiplets, for every sufficiently large integer $q > 4$ there exists $e_q > 0$ such that for all $0 < e \le e_q$ the deformed mixed $2 \to 2$ system (`PROOF.md` Eq. (1), §§1–4, Appendices A–B):
$$\mathcal A_{0000}(s, t) = \mathcal K\!\left(V(s, t) + e \prod_{z \in \{s, t, -s-t\}} \frac{\Gamma(1 - z/q)}{\Gamma(2 + z/q)}\right), \qquad \mathcal A_{\text{any } \ge 1 \text{ massive leg}} = \mathcal A_{\text{Type IIB}},$$
is strictly distinct from Type II ($V(0, 0) + e S_q(0, 0)$ shifts the leading regular contact coefficient by $+e > 0$) while satisfying **every** constraint of `PC-4190`:
1. **Ten-dimensional maximal supersymmetry, crossing symmetry, mass gap, matched Newton constant & first massive pole, and $< s^2$ Regge growth**: Multiplying $\mathcal K$ preserves the 32-supercharge Ward identities and graded crossing; $S_q$ has no poles below $s = q > 4$ (preserving the massless supergravity pole, mass gap, first massive pole $s = 1$, and its entire residue) and satisfies $|\mathcal K S_q| = O(|s|^{2 + 2t/q}) = o(|s|^2)$ at every fixed $t < 0$.
2. **Signed $d = 10$ ($\lambda = 7/2$) satellite partial-wave localization (Appendix B, `(T1)–(T9)`)**: Although $S_q$ by itself has negative partial waves (e.g., spin-0 eigenvalue $-4/27$ at its second pole $s = 2q$), Gegenbauer contour inversion proves that at every satellite level $n \ge 2$ ($N = q n$), all negative partial waves of $P^{[n]}(1 + 2t/N)$ lie in spins $J \le K \sqrt{n}\log n$ (with strict positivity up to the top spin $2n - 2$ for large $n$) and obey an explicit Gaussian decay envelope `(T1)`.
3. **Full mixed pair-channel seed Gram lower bound and common cubic factorization (Appendix A `(M1)–(M8)`, Eq. (8))**: Across the graded-symmetrized physical pair bundle $\mathcal H = \Pi\mathcal H_{\mathrm{ord}}$ spanning `(00)`, `(01)`, `(10)`, and `(11)`, forward graviton universality $B(0) = b I$ ($b > 0$) and $\mathrm{Spin}(9)$ Gaussian moment commutator bounds establish a strictly positive eigenvalue lower bound $K_{N,\rho} \ge a_{N,\rho} I$ for all $\mathrm{Spin}(9)$ irreps $\rho$ of first weight $j \le \delta \sqrt{N}\log N$ (`MixedResidues.shiftedCasimir`, `gaussian`). Choosing integer $q$ sufficiently large puts the four-unit $\mathcal K$-shifted negative support inside `(M1)` across all levels (handling the finitely many small-$n$ levels directly by increasing $q$). Because $K_{N,\rho} \ge a_{N,\rho} I$ controls the **joint** mixed matrix (hence the Schur complement of the `{01, 10, 11}` channels inside `00`), modifying the seed cubic map on the massless block via $(I - e C K_N^+ E_- C^*)^{1/2} C$ and appending finite orthogonal degeneracy for $e E_+$ (`MixedResidues.uniformRealization`, `preserveCubics`) realizes $K_N + e(E_+ - E_-)$ in `0000` while preserving every residue of `0001`, `0011`/`0101`, `0111`, and `1111` identically.

**Scope note.** This settles the two-level (`{massless, first massive}` external legs) $2 \to 2$ tree-level consistency question posed in `PC-4190` (compare Albert, Knop, and Rastelli `arXiv:2406.12959`, §4.6 and §7). It makes no claim about admitting arbitrary higher massive levels as external legs, five-or-higher-point factorization (where extra parity and exponential-ansatz assumptions enter, e.g. `arXiv:2610.02124`), or loop unitarity.

## Repository Contents & Verification Scope

- [`PROOF.md`](PROOF.md): Complete self-contained mathematical proof (main text + Appendices A and B).
- [`PC4190.lean`](PC4190.lean): Auxiliary Lean 4.35.0 / Mathlib formalization of 5 supporting Casimir/Gaussian comparison and mixed-block Hermitian Gram factorization theorems (`shiftedCasimir`, `gaussian`, `factorBlock`, `uniformRealization`, `preserveCubics`), verified with `-DwarningAsError=true` and standard axioms `[propext, Classical.choice, Quot.sound]` only.
- [`verify_pc4190.py`](verify_pc4190.py): Pure Python standard-library exact rational verifier checking 1,560 positive-degree $d = 10$ ($\lambda = 7/2$) Gegenbauer partial-wave contour formulas against independent spherical moments across 40 satellite levels, 81 tensor Casimir basis vectors, and 2,268 $\mathrm{Spin}(9)$ rotation commutators.
- [`check_lean.sh`](check_lean.sh), [`lakefile.toml`](lakefile.toml), [`lean-toolchain`](lean-toolchain), [`lake-manifest.json`](lake-manifest.json): Portable Lean 4.35.0 build configuration.
- [`outputs/verification_output.txt`](outputs/verification_output.txt): Recorded verification output.
- [`AI_TRAJECTORY.md`](AI_TRAJECTORY.md) & [`trace/session_trace.jsonl`](trace/session_trace.jsonl): Chronological session overview and redacted UTC event trajectory.
- [`SHA256SUMS.txt`](SHA256SUMS.txt): SHA-256 integrity manifest.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc4190.py
shasum -a 256 -c SHA256SUMS.txt
```
