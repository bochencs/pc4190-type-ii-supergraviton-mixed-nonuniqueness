# Nonuniqueness in the ten-dimensional mixed supergraviton problem

## The result

Use units in which the first massive pole has mass squared one. Suppress the momentum delta function. Use the tree normalization in which residues multiply \(1/(N-s)\). Consider the Type IIB sphere amplitudes at any fixed positive gravitational coupling. Write their four-massless member as
\[
 {\cal K}\,V(s,t),\qquad
 V(s,t)=-\prod_{z=s,t,-s-t}\frac{\Gamma(-z)}{\Gamma(1+z)}.
\]
Here \({\cal K}\) includes the gravitational coupling. It is the usual degree-eight kinematic tensor in momenta. Equivalently, it is the massless supergravity four-point amplitude multiplied by \(stu\), with \(u=-s-t\).

**Theorem.** For every sufficiently large **integer** \(q\), there is an \(e_q>0\) such that the following prescription works for every \(0<e\le e_q\). Use
\[
 \boxed{\displaystyle
 {\cal A}_{0000}={\cal K}\big(V+e S_q\big),\qquad
 S_q(s,t)=\prod_{z=s,t,-s-t}\frac{\Gamma(1-z/q)}{\Gamma(2+z/q)} .}
 \tag{1}
\]
For every placement and choice of external states of the massless and first massive supermultiplets with at least one massive external state, use the unchanged Type IIB amplitude. This system has crossing, the strict spin-two Regge bound, the same mass gap and gravitational coupling, and common positive physical pole factorization, including superpartners, in all channels. It differs from Type II already in the first regular term of the massless scalar factor.

The theorem concerns exactly the mixed four-point test. There is no assumption of a single Regge trajectory, a fixed degeneracy at every higher mass, or of a parity relation at six points. The construction leaves the first massive supermultiplet itself unchanged. It makes no assertion about a completion for arbitrary external levels or arbitrary multiplicity. The gamma product belongs to the known satellite ansatz, see Albert, Knop and Rastelli arXiv:2406.12959, §4.6. The point of the proof is the uniform, simultaneous positivity and factorization with the massive external states present.

## Seed and conventions

We recall the standard critical superstring facts used as input so the meaning of the construction is precise. Choose the closed, oriented GSO-projected Type IIB string in flat ten-dimensional space with \(\alpha'=4\). The sphere prescription uses left and right free fields, equal physical levels \(N=0,1,\ldots\), and the positive physical state space. At a puncture the plane wave of momentum \(p\) contributes chiral weight \(\alpha' p^2/4\) in mostly-plus signature. The NS and R oscillator level offsets are respectively \(1/2\) and 0. The GSO projection removes the NS vacuum and retains the same R chirality on the two sides. Thus the massless space is the tensor square of a transverse vector plus spinor, and the first massive space is the tensor square of the 256-state massive chiral sector. The latter has 128 bosons (a traceless symmetric two-tensor and a three-form of the nine-dimensional rotation group) and 128 fermions (a gamma-traceless vector spinor). The closed first level has dimension \(2^{16}\), the dimension of one irreducible massive module of the 32 real supercharges. There are finitely many oscillators at any one level.

We use the standard no-ghost theorem and tree sewing of the critical superstring. In the sphere prescription these facts have the following content. Fix three punctures and integrate the fourth over the complex plane, with the usual continuation in the invariants. Permuting labeled insertions gives crossing with the graded signs. Around a colliding pair insert oscillator completeness. The azimuthal integral enforces matching and the radial propagator integral has the form \(\int_0^1 r^{2(N-s)-1}dr=1/[2(N-s)]\). The overall positive normalization of sewing is absorbed in the cubic maps. A null or BRST-exact state decouples by contour deformation of the charge onto the physical vertices. Equivalently on the pole the two sides pair in cohomology, whose oscillator metric by the no-ghost theorem is that of the eight transverse bosons and fermions in each chirality. The same contour argument for the space-time charges gives their Ward identities on the cubic maps. Thus the pole coefficient at physical pair momenta is the Gram kernel of those maps in a single intermediate space, and elsewhere its analytic continuation. These standard inputs apply also below a pair threshold, where the amplitudes are obtained by analytic continuation using the same positive state metric. Only poles strictly above every pair threshold will be changed. More detail on the free-field formula and its sources is given in Appendix A.

For clarity the massless normalization follows from the usual Type IIB four-point formula (Albert, Knop and Rastelli, §§2–3). In its on-shell superspace \({\cal K}\) is a positive normalization times the product of the sixteen components of the chiral total supermomentum, each linear in a massless spinor and the fermionic coordinates. Their exterior product solves the multiplication Ward identities and the conjugate derivatives annihilate it by momentum conservation. At generic momenta these sixteen multiplications and sixteen derivatives exhaust the 32 fermionic variables, so a scalar multiplier gives all components. In particular the component with the two top and two bottom scalars in the appropriate order is proportional to \(s^4\), by taking the determinant of the two eight-column spinor blocks. Evaluating the massless sphere integral gives the displayed \(V\), equivalently \((stu)^{-1}\prod_z\Gamma(1-z)/\Gamma(1+z)\). Each spinor scales as the square root of momentum. Hence at fixed center-of-mass directions and normalized external polarizations \({\cal K}\) scales as \(s^4\). At fixed transfer each spinor is \(O(|s|^{1/4})\) in such frames, giving \(O(|s|^4)\) for the tensor. One may obtain the same homogeneity directly from the product of the left and right four-vector supermultiplet kinematic factors.

## Poles, crossing and growth

The term in (1) is symmetric and real analytic with the usual tree continuation. It multiplies the same supersymmetry tensor, is regular at all zero-channel poles and leaves the massless exchanges unchanged. At the origin \(S_q=1\). Its first pole has \(s=q>4\) or a crossed value. At \(s=N=qn\), \(n\ge1\), the scalar residue is
\[
 q P^{[n]}(x),\qquad x=1+2t/N,\qquad
 P^{[n]}(x)=
 \frac{\prod_{r=1}^{n-1}(t/q+r-1)(t/q+r+1)}
 {(n-1)!(n+1)!}.
 \tag{2}
\]
Indeed \(\Gamma(1-s/q)\) contributes \(q(-1)^{n-1}/(n-1)!\) and the two remaining ratios, paired across the channels, are rising factorials with a compensating sign. Formula (2) is polynomial, so channel intersections give no simultaneous product of poles. Its first value is \(1/2\). At \(n=2\) it is \((x^2-1)/6\), with **negative** constant harmonic coefficient. Positivity of the added amplitude on its own would be false.

In the dispersive Regge limit one stays away from the real particle poles, as for the seed. Pair the gamma factors for \(s\) with those for \(-s-t\). The two ratios behave as powers of exponent \(-1+t/q\) each, by Stirling's ratio estimate. Near the negative real argument of a ratio, reflection produces a bounded quotient of sines away from poles and the same power estimate. Thus the added full amplitude is \(O(|s|^{2+2t/q})\) at each fixed \(t<0\), strictly subquadratic. Exceptional fixed spacelike zeros cause no problem. The seed satisfies the corresponding bound as proved in Appendix A. Crossed orderings follow by permutation.

## Comparison on all physical angular momenta

Let \(K_N\) denote the entire seed residue operator at mass squared \(N>4\). Its Hilbert space consists of square-integrable pair wavefunctions over \(S^8\) in the center-of-mass frame, summed over all ordered pairs of the two external levels with the graded exchange condition. Use probability area and the physical polarization inner products. The relative momentum lengths are fixed by the masses. These conventions use a common pair measure in the Gram test. Inserting positive phase-space weights on both sides just gives a congruence. The finite-spin operator commutes with rotations. We need two quantitative facts, both proved below.

* By (M1) in Appendix A, on each rotation type \(\lambda\) of first weight \(j\le\delta\sqrt N\log N\) and every multiplicity, the seed is bounded below by
\[
 a_{N,\lambda}=b_0 N^2 V_N^{-4}
      \exp[-C_2(\lambda)/(2V_N)],\qquad V_N=N\log N,
 \tag{3}
\]
for \(N\ge N_0\), with \(b_0,\delta>0\) fixed.
* By (T1) in Appendix B, for \(n\ge n_0\ge2\) the negative eigenvalues \(p_J\) of the scalar operator with kernel (2) **without** the initial factor \(q\) are confined to \(J\le K\sqrt n\log n\). There they obey
\[
 |p_J|\le C n^{-2} W^{-4} e^{-cJ^2/W},\qquad W=n\log n.
 \tag{4}
\]

Here is the precise translation between scalar and physical angular momentum. Let \(U(v)\) be the Type IIB three-point map from two massless states of direction \(v\) to the first massive space \(F\) at \(s=1\). Its normalization is fixed by
\[
 U(v)^*U(w)={\cal K}(1;v,w).
\]
This holds because the residue of \(V\) at one is identically one. Define the bounded map \(T\) from all pair sections to \(L^2(S^8;F)\) by taking just the massless pair and applying \(U(v)\) pointwise. Fixed massless direction spaces are identified at different energies by the same orthonormal little-group labels. The map is equivariant by cubic covariance and bounded by compactness, or by its constant diagonal Gram norm. Every rotation type in \(F\) has first weight at most four.

Write \(P_+,P_-\) for the two scalar operators with harmonic eigenvalues \(\max(p_J,0),\max(-p_J,0)\), acting identically on the \(F\) index. They have finite rank, and odd degrees vanish by (2). The full change divided by \(e\) is exactly
\[
 D_N=E_+-E_-,\qquad E_\pm=qN^4 T^*P_\pm T\succeq0 .
 \tag{5}
\]
The equality follows by pointwise multiplication of the kernel and the homogeneity of \({\cal K}\). If the projection of \(T\) from type \(\lambda\) to harmonic degree \(J\) is nonzero then \(|j-J|\le4\). Indeed \(\lambda\) occurs in the degree-\(J\) representation tensored with \(F\), giving \(j\le J+4\) by the maximal weight on a coordinate plane. By duality the degree-\(J\) representation occurs in \(\lambda\otimes F^*\), giving the reverse bound. Orthogonality of the scalar projections bounds the norm of \(T^*P_-T\) on this block by \(\|T\|^2\) times the largest relevant negative magnitude, with **no** dimension factor.

Take \(q\ge\max(N_0,5)\) large enough that \(cq\ge4\) and
\[
 K\sqrt n\log n+4\le\delta\sqrt{qn}\log(qn)\quad(n\ge n_0).
\]
This is possible by first making \(K/\sqrt q\le\delta/2\) and then absorbing four. Increase \(q\) so \(2n-2+4\le\delta\sqrt{qn}\log(qn)\) also holds at every \(1\le n<n_0\). All these requirements hold for every sufficiently large integer. Thus (3) applies on every block touched by \(E_-\), including at the small values of \(n\).

For \(n\ge n_0\), \(C_2(\lambda)\le4j^2+16j\le8J^2+272\), the last inequality by completing the square with \(j\le J+4\). Since \(V_N\ge qW\) and \(W\ge1\),
\[
 \frac{C_2(\lambda)}{2V_N}\le136+\frac{cJ^2}{W}.
\]
Consequently the norm of \(E_-\) divided by (3) is bounded by
\[
 \frac{C\|T\|^2 e^{136}}{b_0}\,
 q\frac{N^2}{n^2}\left(\frac{V_N}{W}\right)^4
 \le \frac{C\|T\|^2 e^{136}}{b_0}\,
 q^7\left(1+\frac{\log q}{\log 2}\right)^4 .
 \tag{6}
\]
At the finitely many smaller \(n\) there are only finitely many affected types and each ratio is finite by (3). Take \(M_q\ge1\) exceeding all these bounds. Therefore at **every** changed mass
\[
 E_-\preceq M_q K_N,\qquad
 K_N+eD_N\succeq\tfrac12 K_N+eE_+
 \quad\text{for }0<e\le e_q=(2M_q)^{-1}.
 \tag{7}
\]
No uniformity as \(q\) varies is required. The allowed interval for each fixed \(q\) is simultaneous over the entire infinite spectrum. The construction keeps a nonzero seed pole wherever one was present.

## Common cubic maps and supermultiplets

We detail why (7) gives a consistent mixed solution. It is important here that (3) held on the entire pair space. Checking only the diagonal four-massless partial waves would leave the other three-point couplings unconstrained.

At a changed pole, let \(C\) denote the seed cubic map on pair wavefunctions to its physical intermediate space, so \(K_N=C^*C\). The total rest-frame supercharges act fiberwise on the pair by the graded sum. They are Hermitian in a real charge basis and intertwine through \(C\). In particular \(K_N\) commutes with them. Each of \(E_\pm\) separately does as well. To see this directly, the massless two-particle charges at mass \(\sqrt N\) are \(N^{1/4}\) times the corresponding charges at mass one. The same rescaling gives the massive supercharge representation on \(F\) at mass \(\sqrt N\), since the anticommutator is proportional to the total energy. Thus \(T\) intertwines, with the charges acting just on \(F\) in its target. Scalar harmonics commute with that action. Equivalently \(P_\pm^{1/2}T\) consist of the first-level cubic maps tensored with ordinary real degree-\(J\) harmonics. The harmonics occur only at even \(J\), preserving graded exchange.

Let \(K_N^+\) be the inverse on the range and zero on the kernel. This bounded operator exists at each pole by finite rank. From (7), \(E_-\) annihilates \(\ker K_N\), so that with \(X=C K_N^+ E_- K_N^+ C^*\) one has
\[
 0\preceq X\preceq M_q C K_N^+ C^*\preceq M_q I,
 \qquad C^*X C=E_- .
\]
The middle projection is the orthogonal projection onto the image of \(C\). Use the following **one** map for all pairs, with the second summand taking values in the finitely many positive harmonic spaces tensored with \(F\).
\[
 C'=\left((I-eX)^{1/2}C,\quad
          \sqrt{eq}\,N^2 P_+^{1/2}T\right).
 \tag{8}
\]
Its Gram kernel is exactly \(K_N+eD_N\). Rotation and supercharge intertwining follow from the preceding identities and finite-dimensional spectral calculus. In particular the enlarged target consists of positive massive representations with bounded spin and finite multiplicity at each mass. The original couplings of pairs containing a massive leg in fact stay unchanged in (8), since \(X C=C K_N^+ E_-\) annihilates those pairs. Equality of operators is equality of continuous kernels, first almost everywhere and then everywhere.

For clarity, (8) can be used with the ordinary reality and crossing conventions of the seed. Use the seed CPT antiunitaries \(\Theta\) on positive-energy states. CPT exchanges incoming and outgoing states and leaves the positive-energy momentum labels fixed. Combining it with tree Hermiticity gives
\[
 \langle\Theta h|C|\Theta a\rangle=\langle h|C|a\rangle^*
\]
for a pair \(a\) and intermediate state \(h\), in conventions with the common scattering phase stripped. This is the intertwining relation for the two antiunitaries. It requires no separate parity symmetry. The new harmonic factors can be written in a real orthonormal basis as symmetric traceless products of the spatial relative momentum divided by its fixed magnitude. They are even under reversal, and their weighted reproducing kernels are real. Thus \(E_-\) has the same reality covariance as \(K_N\). The inverse on the range and the positive square root commute with these conjugations by real spectral calculus. Intrinsic phases for crossed fermions are precisely those already present in the seed cubic. There is no independent choice of an outgoing cubic.

In covariant language, transport the rest spaces by a boost to the total massive momentum. Changing the boost acts by a little-group rotation and cancels by equivariance. The first part of (8) is a constant little-group intertwiner applied to the old three-point tensors. Such maps on finite rest tensor and spinor spaces are transported by using the transverse metric, orientation tensor and spin matrices in the plane orthogonal to the massive momentum, or just by locally analytic boosts. The second part uses the transverse traceless products just described. For its two massless legs the unit relative vector is \((p_1-p_2)/\sqrt N\) in the rest space. Their rescaling to the mass-one vertex uses only positive constants. This gives regular on-shell three-point tensors in local polarization frames. It also shows that continuation uses the same maps under permutations. At each changed mass every pair is above threshold, so equality of their contractions for all real directions continues analytically and, by crossing, gives the residues of (1) in the other two channels. A cubic with the changed higher state cannot be probed in a different role as an external state in this test. All cubics with only the two prescribed levels are unchanged. This proves common factorization and completes the theorem subject to the two estimates proved next.

# Appendix A. Uniform positivity for the first two external Type II levels

Throughout, the mass squared of the first excitation is one. Use unit-normalized physical polarizations, relativistic normalization for external particles and the coefficient of \((N-s)^{-1}\) for a residue. Normalize the area measure on the direction sphere \(S^8\) to one. Write \(K_N\) for the physical residue kernel of the ordinary Type II sphere amplitude, including **all** ordered pairs of states of levels zero and one. Both the input and the output in this kernel have total invariant mass \(\sqrt N\). A pair direction specifies the direction of the first particle. Exchange of the two slots reverses the direction and includes the fermion sign. We work on the exchange-invariant space of sections. Integrating over ordered slots double counts the same physical configuration with a constant multiplicity. Other positive normalization choices amount to a common congruence on the kernels under comparison.

**Lemma.** There exist \(c,\delta>0\) and \(N_0\) such that for every integer \(N\ge N_0\), on each \(\operatorname{Spin}(9)\) isotypic space of highest weight \(\lambda\) with first coordinate \(j\le\delta\sqrt N\log N\),
\[
 K_N \ \succeq\ c\,N^2(N\log N)^{-4}
 \exp\!\left(-\frac{C_2(\lambda)}{2N\log N}\right) I.
 \tag{M1}
\]
The positive constant includes the choice of Newton constant. The Casimir is normalized by \(C_2(j,0,0,0)=j(j+7)\). In particular the estimate includes every multiplicity space, with one constant. It concerns physical angular momentum before removing the supercharge factor.

## 1. The string input and its forward limit

We use the ordinary ten-dimensional Type II tree S-matrix as the seed. The standard properties of the seed used here are free-field sphere vertex rules, decoupling of gauge and null states, and sewing with the physical spectrum. These are the usual critical superstring construction (for background see J. Polchinski, *String Theory*, vol. 2, chapters 10–12, and M. Green, J. Schwarz and E. Witten, *Superstring Theory*, vol. 1). In particular sewing means inserting a complete set in the radial expansion at a degeneration, with the angular integral matching left and right levels. The radial integral gives a simple propagator. Physical polarizations after null-state decoupling have the positive transverse oscillator metric. For the cancellation of unphysical intermediate polarizations see A. Sen, arXiv:1607.08244, §§2–3, especially the physical-state sum after (3.3). We only use the tree propagator here. We give the details of the further high-level estimate, since positivity of individual string residues alone would supply no strict bound.

For fixed external states of the two levels put \(w=-s-t\), independent of the actual sum of the masses squared. Each amplitude has the form
\[
 V(s,t)R(s,t),\qquad
 V=-\prod_{z=s,t,w}\frac{\Gamma(-z)}{\Gamma(1+z)} .
 \tag{M2}
\]
Here \(R\) is a finite sum of polynomial contractions of momenta and wavefunctions times rational functions with denominators products of linear factors in \(s,t,w\) at fixed integers. This factorization does not require any amplitude formula for four massive tensors. In the free-field description the plane waves give chiral powers \(-s,-t\) up to integer mass shifts in the convention \(\alpha'=4\). Oscillators give integer shifts by Wick contraction. With spin fields the same assertion follows by bosonizing the ten fermions. For chiral fermion-boson weights \(r_i\) and superghost picture charges \(p_i\), the extra pair exponent is \(r_i\cdot r_j-p_i p_j\), integral by mutual locality. The convention is that the ten matter fermions bosonize into five unit-norm charge directions and the superghost exponential contributes with the opposite quadratic form. Explicitly in pictures \(-1,-1/2\) the NS weights are integral of odd sum and the R weights are half integral in the chosen chirality class. Two spin weights of that class differ by an integral vector of even sum, and a spin weight has square \(5/4\) modulo integers. Picture changing preserves integrality since its fermion and superghost shifts pair integrally with both classes. The other ghost contractions have integral powers. At four points with zero, two or four R vertices in a given chirality, one needs respectively two, one or zero picture changes from the canonical choices. These can all be made on NS legs, so no exceptional spin-field prescription is required. With three punctures fixed each term is thus a complex beta integral of powers \(a-1,b-1\) of \(z,1-z\) and barred powers \(\bar a-1,\bar b-1\) differing by integers. Its gamma quotient is, up to a constant phase,
\[
 \pi\frac{\Gamma(a)\Gamma(b)\Gamma(1-\bar a-\bar b)}
 {\Gamma(1-\bar a)\Gamma(1-\bar b)\Gamma(a+b)} .
\]
For example, for equal chiral powers \(a=\bar a, b=\bar b\) first take positive \(a,b\) with \(a+b<1\). Schwinger parameters \(v,w\) for the two factors produce the planar Gaussian integral \(\pi(v+w)^{-1}\exp[-vw/(v+w)]\). Separating the variables \(v+w\) and \(v/(v+w)\) gives the displayed quotient by the ordinary gamma and beta integrals. For general powers, adding one to the left exponent \(a\) multiplies the integral by \(a/(a+b)\). Indeed, the integrals with insertions \(z\) and \(1-z\) sum to the original integral and their ratio is \(a/b\) by integrating the derivative of \(z^a(1-z)^b\) times the antiholomorphic factors. The shifts of the other three exponents follow identically. Each one-step identity holds on a nonempty convergence domain (take the two sums of left and right parameters at the finite punctures positive with total less than one before the shift), hence meromorphically. Together these identities give the quotient by integer shifts. Gamma recurrence gives (M2). Only a finite list of external polarizations is needed in any local orthonormal frame.

We next show that \(R=O(s^4)\) in a center-of-mass frame at generic fixed \(t\) and that the leading forward matrix, divided by \(s^4\), is a positive scalar times the identity. These facts will be used at the level of analytic coefficient functions.

Choose initial direction \(e\), and rotate it in a plane by angle \(\theta\) to the final direction. Transport the final polarization frame by this rotation. Massive polarizations are obtained by a longitudinal boost from a rest basis, massless polarizations by transverse representatives with the usual spinor normalization. For fixed generic \(t\) the kinematics in these frames are algebraic, admitting expansions in \(s^{-1/4}\) with finitely many negative powers. Indeed the CM momenta have length \(\sqrt{(s-a-b)^2-4ab}/(2\sqrt{s})\) for squared masses \(a,b\), and \(\cos\theta\) is affine in \(t\). Spinors require only square roots of boost and rotation factors. The coefficients lie in the algebraic function field of \(t\) for a fixed transverse direction.

At every sufficiently large positive integer \(k\), the \(t=k\) residue of \(V\) is
\[
 \frac{1}{(k!)^2}\prod_{r=1}^{k-1}(s+r)^2 .
\]
The coefficient convention here is \((k-t)^{-1}\). The full residue grows at most as \(s^{2k+2}\). Here are the spin and frame details of that bound.

* In one chiral sector at level \(k\), the largest first weight is at most \(k+1\) in NS and \(k+1/2\) in R. Positive-mode bosonic creators cost at least one level per unit. In NS at most one fermion of weight \(+1\) can occur at mode \(1/2\), giving at most a half-unit saving on the cost \(k+1/2\). The R ground spinor contributes at most a half. One can count on a transverse rotation plane, since the maximum on such a plane is the first weight. Thus the closed maximum is \(2k+2\). In the crossed CM the only large angle dependence of the sewn residue comes from the intermediate-state rotation between the two vertices. Its cosine is affine in \(s\) with fixed \(k\), so a weight \(m\) grows at most as \(|s|^{|m|}\).
* Changing the external frames from the direct to the crossed CM costs bounded little-group matrices at fixed large \(k\). For a massive leg \(p\), the longitudinal axes are specified by the directions of the direct and crossed partner momenta \(b,d\) in its rest frame. Their cosine, up to orientation signs, is
\[
 \frac{(p\cdot b)(p\cdot d)-p^2(b\cdot d)}
 {\sqrt{(p\cdot b)^2-p^2b^2}\sqrt{(p\cdot d)^2-p^2d^2}}.
\]
The first denominator grows linearly in \(s\), the second is fixed and nonzero, and the numerator is at most linear. All motions are in the scattering three-space, so there is just this one rotation and its sine is bounded too. This suffices for spin lifts, since both complex rotation eigenvalues and their inverses are bounded. For a massless leg the transverse quotient inside the scattering three-space is one dimensional and the orthogonal directions can be kept fixed. Gauge transformations of representatives decouple.

Thus at all sufficiently large integers \(k\), where the rational prefactors have no exceptional denominators, \(R=O(s^4)\). Each coefficient of a higher power in its generic expansion vanishes identically, since a nonzero algebraic function of one variable has only finitely many zeros. The conclusion is unaffected by the choice of algebraic branch at the integer points, as the norm of a nonzero algebraic function to the rational function field is nonzero. This proves the bound including arbitrary external polarizations. By gamma recurrence and reflection, (M2) then has Regge growth at most \(|s|^{2+2t}\) at fixed spacelike transfer away from the physical poles. At an exceptional fixed negative integer one uses the removable limit in \(t\), or a small circle about that value with still negative real part. The powers here are needed only for this seed.

For uniformity near the forward point write the final direction as
\[
 g(x)e,\qquad g(x)=\exp\!\left(2\sum_{i=1}^{8} x_i B_i/\sqrt{s}\right),
\]
where \(B_i\) is the unit rotation in plane \((e,i)\). Use the same rotation for transport of all final states. Then \(t=-x\cdot x+O(s^{-1})\) for bounded \(x\), analytically also for complex \(x\). At \(t=0\) the rational tensor in (M2) is regular because the seed has at most a simple pole there and \(V\) has a simple pole with nonzero coefficient at generic \(s\). More explicitly, put \(h=s^{-1/4}\). After multiplying by a finite power of \(h\), the only possible remaining denominator locally at \((h,x)=(0,0)\) is a power of \(t\). Analytic division in one \(x_i\) by that power (whose leading polynomial at the origin is a power of \(x_i^2\)) has zero remainder. For generic small \(h\ne0\) and generic remaining coordinates this follows from cancellation at both simple roots including the requisite multiplicities, hence identically by analyticity. Consequently the preceding power count gives, uniformly in a fixed neighborhood, the following expansion. Indeed along a fixed real transverse direction and at fixed generic small nonzero transfer, the radial coordinate has a nonzero limit and varies analytically with \(h\) by the implicit function theorem. A first negative Laurent coefficient of \(R/s^4\) would vanish on all such limiting directions and radii, hence identically.
\[
 R/s^4 = B(x)+O(s^{-1/4})
 \tag{M3}
\]
with analytic matrix \(B\). On compact sets away from this neighborhood, the expansion applies after clearing finitely many fixed \(t\)-denominators.

To identify \(B(0)\), evaluate at exact \(t=0\) for generic large \(s\), using complex \(x=O(s^{-1/2})\) if necessary. Indeed the forward mismatch in \(t\) is \(O(s^{-1})\) by the two-body formula. The coefficient of \((-t)^{-1}\) in \(V\) is \(s^{-2}\). Thus \(B(0)\) is the leading \(s^2\) coefficient in the massless exchange. We spell out why it is diagonal even with unequal masses allowed.

1. On a fast line use light-cone components with large \(p^+\asymp\sqrt s\). The transfer \(q\) has all components \(O(s^{-1/2})\). Undo the common longitudinal boost of factor \(\sqrt s\) on that line. Both external momenta and physical wavefunctions then stay bounded. For a longitudinal massive vector this follows by writing it as the momentum divided by the mass plus a backward null correction of size \(O(s^{-1/2})\) in the original frame. The transverse frames differ by an angle \(O(s^{-1})\) in that frame. Boosting back therefore changes their relative orientation by at most \(O(s^{-1/2})\). Spin lifts obey the same boundedness. When the masses agree the two frames coincide in the limit. For massless legs the transverse quotient has the same property.
2. The massless chiral vector couples to a conserved current \(J^\mu\), bounded in the deboosted frame by locality of the three-point vertex. If the two masses differ, the limiting deboosted transfer has only a nonzero minus component, since \(2p\cdot q\) is a nonzero mass difference. Conservation \(q\cdot J=0\) kills the limiting plus current. If the masses agree, the deboosted transfer tends to zero. At zero transfer the picture-zero vector insertion is proportional to \(\partial X^\mu\), whose diagonal matrix element between states of equal level is the momentum times the physical inner product. To see this, place the two equal-level states at zero and infinity and use the oscillator expansion at one. Only the zero mode preserves level. Equivalently the integrated vector charge is the momentum zero mode. In particular one may take the two R pictures \(-1/2,-3/2\) and use the physical two-point pairing. For the operator identification in all chiral sectors see N. Berkovits and B. Zwiebach, arXiv:hep-th/9711087, §2, (2.1), (2.6)–(2.7). Their cohomology isomorphism acts here on the two **hard** states, whose momenta stay nonzero. We take the vector limit in its fixed picture, without a picture-isomorphism assumption at zero momentum. The physical two-point pairing in complementary pictures is the one used for sewing. Thus passing from a vertex with both indices down to the current with one physical index raised gives the identity coefficient in every sector.
3. The closed vertex is the product of the two chiral ones. Vector exchange in both factors on each line is the only source of order \(s^2\). A chiral spinor current grows at most as \(s^{1/4}\) on boosting, in place of \(s^{1/2}\) for a vector, and the spinor propagator numerator is proportional to \(\slashed q\). For this spinor exchange one can use the canonical \(-1/2,-1/2,-1\) pictures of the two R states and the NS state on each chiral three-point function. The physical spinor sum is then the massless Dirac numerator with the chirality projection. Pure gauge parts drop out. The opposite line uses the interchanged light-cone components. Equivalently the leading closed component is the forward graviton matrix element. A constant target metric variation restricted to any physical oscillator level changes the inverse two-point pole condition \(g^{\mu\nu}p_\mu p_\nu+ m^2=0\) by \(\delta g^{\mu\nu}p_\mu p_\nu\) times the identity. The oscillator metric is absorbed in a constant change of frame, whose derivative multiplies the vanishing on-shell inverse propagator. Projecting onto the double pole with a zero-transfer insertion therefore yields the same universal normalized coupling. See also A. Sen, arXiv:1703.00024, §2 and Appendix B on the soft vertex including external fermions. This gives \(B(0)=b I\), with \(b>0\) fixed by the forward elastic graviton coupling (equivalently by \(8\pi G\) in the usual scalar normalization). Grading signs are those of the ordered incoming and dual outgoing inner products.

## 2. Localization of the physical residue

At \(s=N\), the scalar kernel in (M2) contributes the polynomial
\[
 P_N(t)=\left(\frac{\Gamma(N+t)}{\Gamma(N+1)\Gamma(1+t)}\right)^2 .
\]
For fixed bounded \(x\), set \(a=2\log N\). Uniformly near zero, Stirling's estimate and (M3) give in transported frames
\[
 K_N(e,g(x)e)=N^2e^{-a|x|^2}
 \big(F(x)+O(N^{-1/5})\big),\qquad
 F(x)=\frac{B(x)}{\Gamma(1-x\cdot x)^2},\qquad F(0)=bI .
 \tag{M4}
\]
In this notation the kernel already includes the transport on the input. Using the adjoint convention for scattering instead gives the adjoint kernel with the same conclusion.

For any sufficiently small fixed \(r>0\), discarding the region outside the forward and backward caps of angular radius \(2r/\sqrt N\) costs
\[
 O\big(N^2(N\log N)^{-4}N^{-\eta}\big)
 \tag{M5}
\]
in operator norm for some \(\eta>0\). To verify this, use the particle exchange on the backward hemisphere. On the forward hemisphere put \(y=-t\), so \(y=N\sin^2(\theta/2)+O(1)\), with derivative in \(\sin^2(\theta/2)\) equal to \(N+O(1)\). On the bounded annulus \(r^2/2\le y\le D\), for any fixed \(D\), the kernel is bounded by \(C_D N^{2-2y}\). Indeed the fixed-transfer bound for \(R\) applies after clearing its fixed denominators. At exceptional negative integers \(t\) these denominators cancel against \(1/\Gamma(1+t)^2\) because the string amplitude is regular there for generic \(s\). More directly, in a local chart with radial variable \(t\), the product \(R/\Gamma(1+t)^2\) is regular at those points by (M2), since \(V\) has just a simple zero there for generic \(s\). The maximum principle on a fixed circle bounds this regular product by \(O_D(N^4)\). The bounded annulus has measure \(O_D(N^{-4})\). For \(D\le y\le N/2+O(1)\), there are no exceptional denominators once \(D\) is large. The rational contractions and frames cost at most \(C N^p\) with a fixed exponent independent of \(D\). Reflection bounds the scalar polynomial by
\[
 |P_N(-y)|\le
 \left(\frac{\Gamma(y)\Gamma(N-y)}{\pi\Gamma(N+1)}\right)^2
 \le C_D N^{-2D-2}.
\]
The last inequality follows by log convexity on \([D,N-D]\). Taking \(D\) large proves (M5) by the integrated absolute kernel bound, using rotation invariance. This argument treats the caps for every pair of masses, since their forward endpoints differ from zero by only \(O(N^{-1})\).

## 3. Uniform Fourier estimate on the sphere

Let \(E\) be the finite-dimensional polarization space of ordered pairs at \(e\). For the rotation group \(G_s=\operatorname{Spin}(9)\) with stabilizer \(H=\operatorname{Spin}(8)\), sections of the polarization bundle can be written as functions on \(G_s\) equivariant on the right under \(H\). For an irreducible unitary representation \(\pi\) on \(W\), its multiplicity space consists of maps \(A:W\to E\) intertwining \(H\), realized by sections with value \(A\pi(g)^{-1}v\) in the frame at \(ge\), for \(v\in W\). This is the matrix-coefficient decomposition of equivariant functions. Its norm on maps is Hilbert–Schmidt up to a common dimension factor by Schur orthogonality. The exchange condition cuts out a subspace of these maps. On that subspace the backward integral equals the forward integral, since both the kernel and the sections obey the graded exchange symmetry.

At the base point, the multiplier on \(A\) is therefore twice the forward integral of the transported kernel times \(A\pi(g)^{-1}\), up to (M5). For \(g=g(x)\) at \(s=N\) put
\[
 P_i=2\mathrm i\,d\pi(B_i)/\sqrt N,\qquad
 \pi(g)^{-1}=e^{\mathrm i\sum_i x_i P_i}.
\]
Here the \(P_i\) are Hermitian and the notation is distinct from the scalar polynomial \(P_N(t)\). The measure is \(256 N^{-4}|S^8|^{-1}(1+O_r(N^{-1}))d^8x\), where \(|S^8|\) denotes ordinary area. Thus, after extracting the factor
\[
 d_N=512 N^{-2}|S^8|^{-1}(\pi_{\rm num}/a)^4,
\]
where \(\pi_{\rm num}\) is the circle constant, the desired multiplier equals
\[
 \mathbb E_a\left[\mathbf 1_{|x|<r} F(x) A
 e^{\mathrm i\sum_i x_i P_i}\right]
 +O(N^{-\eta_0})\|A\|_{\rm HS},
 \tag{M6}
\]
in Hilbert–Schmidt norm, for some \(\eta_0>0\). The average has density \((a/\pi_{\rm num})^4 e^{-a|x|^2}\). For (M5) here one can directly use the absolute integral, since right multiplication by a unitary preserves the norm.

Assume \(j\le\delta\sqrt N\log N\), initially \(0<\delta\le1\). Every unit coordinate rotation has norm at most \(j\) in the differentiated representation. Hence
\[
 \|P_i\|\le 2j/\sqrt N,\quad
 \|[P_i,P_k]\|\le 4j/N .
 \tag{M7}
\]
The exponential in (M6) can be replaced by the ordered product \(\prod_{i=1}^8 e^{\mathrm i x_iP_i}\) at absolute cost \(O(\log N/\sqrt N)\|A\|_{\rm HS}\). Indeed the two-factor error for skew-Hermitian \(U,V\) is bounded by \(\|[U,V]\|/2\), by differentiating \(e^{(1-t)(U+V)}e^{tU}e^{tV}\) and integrating twice. The same estimate holds for negative Hermitian generators since the exponentials at positive times are contractions.

Take \(r\) smaller if necessary. Write \(F=\sum_{\nu}F_\nu x^\nu\) with
\(\sum_{|\nu|=m}\|F_\nu\|\le C R^{-m}\) and \(r<R/2\). For a fixed small \(\epsilon>0\), truncate to \(|\nu|\le M=\lfloor\epsilon a\rfloor\), and extend each retained integral to all space. This costs \(O(N^{-\eta_1})\|A\|_{\rm HS}\) for some \(\eta_1>0\). The discarded series on the cap is bounded by a constant times \((r/R)^M\). Outside the cap the contribution of the retained degree \(m\) is at most \(C R^{-m}\mathbb P_a(|x|\ge r)^{1/2}(\mathbb E_a |x|^{2m})^{1/2}\), where \(\mathbb P_a(|x|\ge r)\le 16e^{-ar^2/2}\) and \(\mathbb E_a |x|^{2m}=a^{-m}\prod_{l=0}^{m-1}(4+l)\). The sum converges uniformly for small \(\epsilon\).

Each retained moment factorizes in the prescribed order. Its \(i\)-th factor is
\[
 H_m(P_i)D_i,\quad D_i=e^{-P_i^2/(4a)},\qquad
 H_m(P_i)=\mathbb E\left(Y+\frac{\mathrm i P_i}{2a}\right)^m,
 \quad Y\sim\mathcal N(0,1/(2a)),
\]
where \(m=\nu_i\). This identity follows by differentiating the one-dimensional Gaussian transform. The sum of norms of the expanded monomials is at most
\[
 \left(\frac{\|P_i\|}{2a}+\sqrt{m/a}\right)^m
 \le \rho^m,\qquad \rho=\delta/2+\sqrt{\epsilon},
\]
by the Gaussian moment bound and Minkowski's inequality, with value one at \(m=0\).

Move all the heat factors \(D_i\) to the left of the Hermite polynomials, keeping their relative order. By (M7) and the contraction integral for the commutator with an exponential,
\[
 \|[D_i,P_k]\|\le \|[P_i^2,P_k]\|/(4a)
 \le C\log N/\sqrt N .
\]
Commuting \(D_i\) through \(H_m(P_k)\) therefore costs at most \(C m\rho^{m-1}\log N/(2a\sqrt N)\), by expanding one commuted factor at a time. Also the ordered product of all \(D_i\) differs from \(\exp(-\sum_iP_i^2/(4a))\) in norm by \(O(\log N/\sqrt N)\) by the contraction estimate and (M7). The sum of errors with \(F_\nu\) is \(O(\log N/\sqrt N)\|A\|_{\rm HS}\) for \(\rho<R/2\).

The Casimir identity now gives
\[
 A\exp\!\left(-\frac{\sum_iP_i^2}{4a}\right)
 =e^{-C_2(\lambda)/(aN)}\exp(C_H(E)/(aN))A .
\]
Indeed the sum over the eight rotations is the full Casimir minus the stabilizer Casimir, and \(A\) intertwines the stabilizer. The latter operator on \(E\) is fixed and bounded. Consequently the multiplier divided by \(d_N\) differs from \(b e^{-C_2(\lambda)/(aN)} A\) by at most
\[
 \left[
 e^{-C_2(\lambda)/(aN)}
 \left(O((aN)^{-1})+2C\sum_{m\ge1}(\rho/R)^m\right)
 +O(N^{-\eta_2})
 \right]\|A\|_{\rm HS},
 \tag{M8}
\]
where \(\eta_2>0\) can be chosen independently of all sufficiently small \(\delta\). The comparison in (M8) is an operator-norm comparison on the whole multiplicity space restricted to exchange-invariant maps.

First take \(\epsilon\) sufficiently small, then \(\delta\) sufficiently small, so the geometric sum with its prefactor is less than \(b/4\). Keep \(\epsilon\) fixed. Since
\[
 C_2(\lambda)=\sum_{i=1}^4\lambda_i(\lambda_i+9-2i)
 \le 4j^2+16j,
\]
one may further decrease \(\delta\) so that \(C_2(\lambda)/(aN)\le(\eta_2/2)\log N\) for all large \(N\) in the stated range. The last error in (M8) is then little-oh of the leading multiplier, uniformly. Taking the Hermitian quadratic form proves (M1).

# Appendix B. Angular coefficients of the added gamma product

We use probability area on the unit sphere in nine spatial dimensions. Put
\(\lambda=7/2\), \(t=n(x-1)/2\), and define
\[
 P(x)=P^{[n]}(x)=\frac{\prod_{r=1}^{n-1}(t+r-1)(t+r+1)}
 {(n-1)!(n+1)!}.
\]
For a zonal kernel \(P(v\cdot w)\), write \(p_J\) for its operator eigenvalue on harmonics of degree \(J\). In particular this is the integral of \(P(x)C_J^\lambda(x)/C_J^\lambda(1)\) against the probability density proportional to \((1-x^2)^3\) on \([-1,1]\). Put \(W=n\log n\).

**Angular lemma.** There are absolute constants \(K,C,c>0\) such that for all sufficiently large \(n\),
\[
 \begin{split}
 J>K\sqrt n\log n &\quad\Longrightarrow\quad p_J\ge0,\\
 0\le J\le K\sqrt n\log n &\quad\Longrightarrow\quad
 |p_J|\le C n^{-2} W^{-4} \exp(-cJ^2/W).
 \end{split} \tag{T1}
\]
All odd coefficients vanish. The estimates are independent of any rescaling of the pole lattice.

## 1. Angular inversion on a circle

Write \(P(\cosh H)=\sum_{m=-d}^d b_m e^{mH}\), with \(b_m=b_{-m}\), \(d=2n-2\). For \(J\ge1\) and \(H=h+i\theta\), \(h>0\), the exact inversion is
\[
 p_J=\frac{J!}{(\lambda+1)_J}\int_{-\pi}^\pi
 P(\cosh H)e^{-JH}D_J(e^{-2H})\,\frac{d\theta}{2\pi},
\quad
 D_J(z)=\mathbb E\left[(1-zU)^\lambda
 -\frac{2\lambda zU}{J}(1-zU)^{\lambda-1}\right],
 \tag{T2}
\]
where \(U\) has the beta law with parameters \(J,\lambda+1\), and powers are principal. Indeed the normalized integral of \(T_m(x)=\cos(m\arccos x)\) vanishes unless \(m=J+2k\), \(k\ge0\). For these indices it is
\[
 \frac{m}{2}\frac{(m-k-1)!(-\lambda)_k}{k!(\lambda+1)_{m-k}} .
\]
For detail, Rodrigues' formula and \(J\) integrations by parts turn the integral of any polynomial \(f\) into the average of \(f^{(J)}\) against density proportional to \((1-x^2)^{J+\lambda-1/2}\), divided by \(2^J(\lambda+1)_J\). The \(J\)th derivative of \(T_m\) is \(2^{J-1}m(J-1)!C_{m-J}^J\). Expanding the latter by the Gegenbauer generating function, the even moments \((1/2)_l/(J+\lambda+1)_l\) give
\[
 \mathbb E C_{2k}^J=\frac{(-1)^k(J)_k}{k!}
 \sum_{l=0}^k\frac{(-k)_l(J+k)_l}{(J+\lambda+1)_l l!}
 =\frac{(J)_k(-\lambda)_k}{k!(J+\lambda+1)_k}.
\]
The last finite binomial identity follows by averaging \((1-u)^k\) against a beta law, then continuing the parameters rationally. Now \(P=b_0+2\sum_{m>0}b_mT_m\) and \(\mathbb E U^k=(J)_k/(J+\lambda+1)_k\), proving (T2).

For \(|z|<1\) the beta moments of \(1-U\) of any fixed positive order \(l\) are \(O_l(J^{-l})\). Thus
\[
 |D_J(z)|\le C(|1-z|+J^{-1})^\lambda,
 \qquad D_J(z)=(1-z)^\lambda(1+o(1))
 \quad\text{if } J|1-z|\to∞.
 \tag{T3}
\]
For the latter estimate integrate the derivative of the power along the segment from \(1-z\) to \(1-zU\), using the same moment bound. The prefactor in (T2) is comparable to \(J^{-\lambda}\).

## 2. Uniform control away from the two real ends of the ellipse

For \(n\ge3\), all roots of \(P\) lie on \([-1,1]\). They are the grid \(1-2r/n\) for \(0\le r\le n-2\) and \(2\le r\le n\), with multiplicities. Denote their power sums in the Chebyshev basis by \(S_k=\sum_{x_*}T_k(x_*)\). Odd sums vanish. For even \(k\ge2\),
\[
 S_k=-\frac{2n}{k^2-1}+E_k,\qquad
 |E_k|\le C\left(1+\frac{k^2\log(2k)}{n}\right). \tag{T4}
\]
Indeed the trapezoid rule on the full grid twice differs from this sum by a bounded number of endpoint terms. The integral of \(T_k\) is \(-2/(k^2-1)\), and the sum error is bounded by \(C n^{-1}\int|T_k''|\). With \(x=\cos u\), the last integral is the total variation of \(k\sin(ku)/\sin u\). On \([1/k,\pi-1/k]\) differentiation gives the asserted bound. On each end interval use \(\sin(ku)/\sin u=\sum_{l=0}^{k-1} e^{i(k-1-2l)u}\), giving \(O(k^2)\) variation after multiplication by \(k\).

Use the logarithm real for positive \(H\). Factoring each root in \(e^{-H}\) gives
\[
 f(H)=\log P(\cosh H)=c_n+dH-2\sum_{k\ge2,\ k\ {\rm even}} S_k e^{-kH}/k .
 \tag{T5}
\]
The leading coefficient is positive. There are constants \(A\) large, \(h_0\in(0,1/8)\) small and \(b>0\) such that for all large \(n\) and \(A/\sqrt n\le h\le h_0\),
\[
 \begin{split}
 V_h=f''(h)&\asymp n\log(1/h),\\
 f(h)-\Re f(h+i\theta)&\ge b n\theta^2
 \left(1+\log^+\frac1{h+|\theta|}\right),\qquad |\theta|\le\pi/2 .
 \end{split} \tag{T6}
\]
Here and below \(\log^+ y=\max(0,\log y)\). We include details of the uniform errors. In \(V_h\) the main contribution is \(4n\sum_{k\ {\rm even}} k e^{-kh}/(k^2-1)\), comparable to \(n\log(1/h)\). In the real difference the main contribution has summands
\(4n e^{-kh}(1-\cos k\theta)/(k(k^2-1))\).
The \(k=2\) term gives \(c n\theta^2\), and summing to \(1/(h+|\theta|)\) gives the logarithm by \(1-\cos u\ge c u^2\) for \(|u|\le1\).
The variance error is at most
\[
 C\left(h^{-2}+\frac{\log(2/h)}{nh^4}\right).
\]
This follows by comparing the exponentially cut off sums of powers and logarithms with integrals. Its ratio to \(n\log(1/h)\) can be made uniformly small by increasing \(A\). The same bound times \(\theta^2\) works for the real difference when \(|\theta|\le h\). For \(|\theta|>h\), set \(u=|\theta|/h\). Using \(1-\cos v\le\min(2,v^2/2)\), its error is bounded by
\[
 C\left(1+\log u+\frac{\log(2/h)}{nh^2}\right).
\]
Indeed split the harmonic sum at \(1/|\theta|\) and \(1/h\). This is absorbed by the main lower bound since \(nh^2\ge A^2\),
\(\log(2/h)\le C+\log u+\log^+(1/(h+|\theta|))\), and \((1+\log u)/u^2\) is bounded. The third derivative is at most
\(C(n/h+h^{-3}+\log(2/h)/(nh^5))\).
For the last term its ratio to \(n/h\) can grow like \(\log n\) at the lower endpoint. Accordingly the third derivative estimate used below is
\[
 \sup_\theta |f'''(h+i\theta)|\le C(n/h)\log(1/h). \tag{T7}
\]
For \(h\ge h_0\) the corresponding estimates are
\[
 V_h\asymp ne^{-2h},\qquad
 \sup_\theta |f'''(h+i\theta)|\le Cne^{-2h},\qquad
 f(h)-\Re f(h+i\theta)\ge bne^{-2h}\theta^2 \quad(|\theta|\le\pi/2).
 \tag{T8}
\]
Indeed the \(k=2\) main term suffices and the sum of the errors in the second derivative is \(O_{h_0}(e^{-2h})\). These estimates also give \(d-f'(h)\asymp ne^{-2h}\) in this last range by integration.

## 3. Positivity at high angular momentum

Take \(h_*=A/\sqrt n\). Each logarithmic derivative at \(h_*\) is \(\sinh h_* /(\cosh h_*-x_*)\). Summing the grid gives \(f'(h_*)\le C_A\sqrt n\log n\). Fix \(K>C_A\). For even \(K\sqrt n\log n<J<d\) there is a unique \(h>h_*\) with \(f'(h)=J\), by (T6) and (T8). Consider any sequence with \(n\to∞\) and \(d-J\to∞\). Then \(V_h\to∞\), \(\min(h,1)\sqrt{V_h}\to∞\), and the third derivative divided by \(V_h^{3/2}\) tends uniformly to zero by (T7) and (T8). Also \(J\min(h,1)\to∞\). With \(\theta=y/\sqrt{V_h}\),
\[
 e^{f(h+i\theta)-f(h)-iJ\theta}
 \frac{D_J(e^{-2h-2i\theta})}{(1-e^{-2h})^\lambda}
 \longrightarrow e^{-y^2/2}
\]
for bounded \(y\). This integral limit holds on \(|\theta|\le\pi/2\). The filter ratio is at most \(C(1+|y|)^\lambda\) by (T3). If \(h\) stays away from zero the real decay is Gaussian in \(y\). If \(h\to0\), it is Gaussian on \(|\theta|\le\sqrt h\) by (T6), while the rest costs at most a polynomial in \(n\) times \(e^{-bnh}\). The second half of the circle duplicates the first by parity. Thus (T2) is strictly positive eventually along every such sequence.

For bounded \(d-J=2l\), hold \(l\) fixed along a subsequence. After removing \(e^{c_n+dH}\), the coefficient of \(e^{-2lH}\) in (T5) exponentiated and multiplied by the filter is
\[
 \frac{(2n/3)^l}{l!}+O_l(n^{l-1})\quad(l\ge1),
\]
and is one for \(l=0\). Indeed \(-S_2=2n/3+O(1)\), all other fixed-index sums are \(O(n)\), and the fixed filter coefficients are bounded. This covers the upper edge. Degrees larger than \(d\) vanish. The sequence argument proves the first assertion uniformly.

## 4. Size in the remaining range

For any fixed \(M\), when \(0\le h\le h_*\) and \(|\theta|\le M/\sqrt n\), we have
\[
 |P(\cosh H)|\le C_{M,A} n^{-2}\exp\{W(h^2-\theta^2)/2\}. \tag{T9}
\]
Indeed \(t=n(\cosh H-1)/2\) is bounded and
\[
 P=\frac{\Gamma(n+t-1)\Gamma(n+t+1)}
 {\Gamma(n)\Gamma(n+2)\Gamma(t)\Gamma(2+t)}.
\]
Uniform Stirling estimates, including the zeros of the reciprocal gamma factors, give the bound since \(2t=nH^2/2+O_{M,A}(n^{-1})\). For any prescribed \(B>0\), by taking \(M\) sufficiently large and fixed we have
\[
 |P(\cosh H)|\le n^{-B},\qquad
 M/\sqrt n\le |\theta|\le\pi/2,\qquad 0\le h\le h_* .
\]
Indeed the absolute value of each factor \(\cosh H-x_*\) increases with \(h\) since its square is \(\cosh^2h-2x_*\cosh h\cos\theta+x_*^2-\sin^2\theta\). Apply (T9) at \((h_*,0)\) and (T6) at \(h_*\). Up to \(|\theta|=n^{-1/4}\) the logarithm in (T6) is bounded below by a fixed positive multiple of \(\log n\), and beyond that the exponent is at most \(-b\sqrt n\).

For \(J\le\sqrt W\), use the real integral with angular weight proportional to \(\sin^7\theta\) and \(|C_J^\lambda(x)|\le C_J^\lambda(1)\) by the harmonic addition formula. This gives \(O(n^{-2}W^{-4})\). For larger \(J\le K\sqrt n\log n\), put \(h=J/(D W)\) with \(D\ge\max(2,K/A)\). Equations (T2), (T3), (T9) give
\[
 |p_J|\le C n^{-2} e^{Wh^2/2-Jh}
 J^{-\lambda} W^{-1/2}(h+W^{-1/2}+J^{-1})^\lambda+O(n^{-B}).
\]
The product after the exponential is \(O(W^{-\lambda-1/2})\). Taking \(B>8+K^2\) proves (T1). All constants here may depend on the fixed choice of \(K\).
