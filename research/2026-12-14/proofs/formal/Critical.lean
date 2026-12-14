import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Critical algebraic interfaces in the odd-axis proof.
These declarations do not formalize the cyclotomic classification or the
number-field interpretation of the hypotheses. See VERIFICATION.md.
-/

namespace OddAxis

variable {K : Type*} [Field K]

/-- The general polynomial obstruction produced by the squaring automorphism. -/
theorem powerMapFactorization (z v : K) :
    (1 + z)^2 * (v^2 + 1)^2 - (1 - z)^2 * (v + 1)^4 -
      4 * v * z * (v + 1)^2 =
        -4 * (z - v) * (v*z - 1) * (v^2 + v + 1) := by
  ring

/-- The obstruction has exactly three algebraic branches, in every such field. -/
theorem powerMapBranches [CharZero K] (z v : K)
    (h : (1 + z)^2 * (v^2 + 1)^2 - (1 - z)^2 * (v + 1)^4 -
      4 * v * z * (v + 1)^2 = 0) :
    v = z ∨ v*z = 1 ∨ v^2 + v + 1 = 0 := by
  rw [powerMapFactorization] at h
  rcases mul_eq_zero.mp h with h | h
  · rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · norm_num at h
      · exact Or.inl (sub_eq_zero.mp h).symm
    · exact Or.inr (Or.inl (sub_eq_zero.mp h))
  · exact Or.inr (Or.inr h)

/-- Squaring has no sign ambiguity on elements of odd exponent. -/
theorem oddExponentSquareOne (a : K) (n : ℕ)
    (ha : a^(2*n+1) = 1) (hsq : a^2 = 1) : a = 1 := by
  have hpow : a^(2*n+1) = a := by
    calc
      a^(2*n+1) = (a^2)^n * a := by rw [pow_add, pow_mul]; ring
      _ = a := by rw [hsq]; simp
  exact hpow.symm.trans ha

/-- Equality of antisymmetric traces is injective unless the product is -1. -/
theorem antisymmetricInjective (a b : K) (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : a*b ≠ -1) (h : a - a⁻¹ = b - b⁻¹) : a = b := by
  have hf : (a-b)*(a*b+1) = 0 := by
    field_simp at h
    linear_combination h
  rcases mul_eq_zero.mp hf with hf | hf
  · exact sub_eq_zero.mp hf
  · exfalso
    apply hab
    linear_combination hf

/-- The compatibility equation, including all denominator clearing, forces
the same three branches. No bound on the orders is part of this theorem. -/
theorem compatibilityBranches [CharZero K] (w z : K)
    (hw : w ≠ 0) (hz : z ≠ 0) (hz1 : z ≠ 1)
    (h : (w^2*(1-z^2) - (w^2)⁻¹*(1-(z^2)⁻¹))^2 =
      (w*(1-z) - w⁻¹*(1-z⁻¹))^2 *
        ((w*(1-z) - w⁻¹*(1-z⁻¹))^2+4)) :
    w^2*z = z ∨ (w^2*z)*z = 1 ∨ (w^2*z)^2+w^2*z+1 = 0 := by
  have hid :
      (w^2*(1-z^2) - (w^2)⁻¹*(1-(z^2)⁻¹))^2 -
      (w*(1-z) - w⁻¹*(1-z⁻¹))^2 *
        ((w*(1-z) - w⁻¹*(1-z⁻¹))^2+4) =
      -4*(1-z)^2*(z-w^2*z)*((w^2*z)*z-1)*
        ((w^2*z)^2+w^2*z+1)/(w^4*z^4) := by
    field_simp
    ring
  have hzero : -4*(1-z)^2*(z-w^2*z)*((w^2*z)*z-1)*
      ((w^2*z)^2+w^2*z+1) = 0 := by
    have hd : w^4*z^4 ≠ 0 := mul_ne_zero (pow_ne_zero _ hw) (pow_ne_zero _ hz)
    have hdiv : -4*(1-z)^2*(z-w^2*z)*((w^2*z)*z-1)*
        ((w^2*z)^2+w^2*z+1)/(w^4*z^4) = 0 := by
      rw [← hid, h, sub_self]
    exact (div_eq_zero_iff.mp hdiv).resolve_right hd
  have h1 : (1-z)^2 ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr (Ne.symm hz1))
  have h4 : (-4 : K) ≠ 0 := by norm_num
  have hp : (z-w^2*z)*((w^2*z)*z-1)*((w^2*z)^2+w^2*z+1) = 0 := by
    apply (mul_eq_zero.mp ?_).resolve_left (mul_ne_zero h4 h1)
    convert hzero using 1; ring
  rcases mul_eq_zero.mp hp with hp | hp
  · rcases mul_eq_zero.mp hp with hp | hp
    · exact Or.inl (sub_eq_zero.mp hp).symm
    · exact Or.inr (Or.inl (sub_eq_zero.mp hp))
  · exact Or.inr (Or.inr hp)

/-- The original reality equation and its squaring-automorphism image
imply the three exhaustive compatibility branches, for unbounded orders. -/
theorem twoPowerEquationsBranches [CharZero K] (x w z s : K)
    (hx : x ≠ 0) (hw : w ≠ 0) (hz : z ≠ 0) (hz1 : z ≠ 1)
    (hs : s^2 = 1)
    (hfirst : x-x⁻¹ = s*(w*(1-z)-w⁻¹*(1-z⁻¹)))
    (hsecond : x^2-(x^2)⁻¹ =
      s*(w^2*(1-z^2)-(w^2)⁻¹*(1-(z^2)⁻¹))) :
    w^2*z = z ∨ (w^2*z)*z = 1 ∨ (w^2*z)^2+w^2*z+1 = 0 := by
  have hid : (x^2-(x^2)⁻¹)^2 = (x-x⁻¹)^2*((x-x⁻¹)^2+4) := by
    field_simp
    ring
  rw [hfirst, hsecond] at hid
  simp only [mul_pow, hs, one_mul] at hid
  exact compatibilityBranches w z hw hz hz1 hid

/-- A square has even value under any additive multiplicative valuation.
The value group is Z; nonzero assumptions are explicit because v(0) is not Z.
-/
theorem squareHasEvenValuation (v : K → ℤ)
    (vmul : ∀ a b : K, a ≠ 0 → b ≠ 0 → v (a*b) = v a + v b)
    (a b : K) (ha : a ≠ 0) (h : b^2 = a) : Even (v a) := by
  have hb : b ≠ 0 := by intro hb; subst b; simp at h; exact ha h.symm
  refine ⟨v b, ?_⟩
  rw [← h, pow_two, vmul b b hb hb]

/-- An unramified extension preserves an odd valuation obstruction.
The equality of valuations is the unramified number-field bridge, supplied
explicitly rather than silently assumed to have been formalized.
-/
theorem oddValuationObstructsSquare {L : Type*} [Field L]
    (f : K →+* L) (v : K → ℤ) (w : L → ℤ)
    (wmul : ∀ a b : L, a ≠ 0 → b ≠ 0 → w (a*b) = w a + w b)
    (a : K) (ha : a ≠ 0) (hodd : ¬ Even (v a))
    (hunramified : w (f a) = v a) : ¬ ∃ b : L, b^2 = f a := by
  rintro ⟨b, hb⟩
  have hfa : f a ≠ 0 := (map_ne_zero f).mpr ha
  have he : Even (w (f a)) := squareHasEvenValuation w wmul (f a) b hfa hb
  rw [hunramified] at he
  exact hodd he

#print axioms powerMapFactorization
#print axioms powerMapBranches
#print axioms oddExponentSquareOne
#print axioms antisymmetricInjective
#print axioms compatibilityBranches
#print axioms twoPowerEquationsBranches
#print axioms squareHasEvenValuation
#print axioms oddValuationObstructsSquare

end OddAxis
