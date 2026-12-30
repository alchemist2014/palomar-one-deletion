module

public import Mathlib

@[expose] public section

/-!
# When one deletion fails for generalized Sidon sets

Partial formalization. With `F = A ∩ (s - A)`, `k = |A \ F|` exterior marks, `r_A(s) = g + 1`
and every positive difference occurring at most `b = 2*g + 1 - k` times, the statements
below are the Lean part of the paper: the hitting criterion (`criterion`), the mixed pair
of deletions (`two_suffice`), the exact optimum at difference cap two (`cap_two`), the
midpoint theorem (`midpoint`), the dichotomy for `b + 1 < 2*k` (`dichotomy`), and the
optimal deletion pair criterion for two complementary rows (`optimal_pairs`).

Not formalized here: the bound `L <= 3` on other excessive sums, the failure counts, the
case `L = 3` with `2k - 1 <= b <= 2k + 1`, Theorem 2 (classification at `k = 2`) and
Theorem 3 (infinite construction and span estimates), which are written arguments.
-/

namespace SidonReflection
open Finset

def fiber (A : Finset ℤ) (s : ℤ) : Finset ℤ := A.filter (fun x => s-x ∈ A)
def half (A : Finset ℤ) (s : ℤ) : Finset ℤ := (fiber A s).filter (fun x => 2*x ≤ s)
def starts (A : Finset ℤ) (d : ℤ) : Finset ℤ := A.filter (fun x => x+d ∈ A)

end SidonReflection

namespace OneDeletion
open Finset SidonReflection

theorem criterion (A B : Finset ℤ) (s : ℤ) (b g : ℕ)
    (cap : ∀ d : ℤ, 0 < d → (starts A d).card ≤ b)
    (bound : b + (A \ fiber A s).card = 2*g+1)
    (excess : (half A s).card = g+1) (sub : B ⊆ A) :
    (∀ t, (half B t).card ≤ g) ↔
      ∀ t, g < (half A t).card → ∃ z ∈ fiber A t, z ∉ B := by
  sorry

theorem two_suffice (A : Finset ℤ) (s : ℤ) (b g : ℕ)
    (cap : ∀ d : ℤ, 0 < d → (starts A d).card ≤ b)
    (bound : b + (A \ fiber A s).card = 2*g+1)
    (excess : (half A s).card = g+1)
    (z x : ℤ) (hz : z ∈ A \ fiber A s) (hx : x ∈ fiber A s) :
    (∀ t, (half ((A.erase x).erase z) t).card ≤ g) ∧
    ((A.erase x).erase z).card + 2 = A.card := by
  sorry

theorem cap_two (A : Finset ℤ) (s : ℤ) (g : ℕ)
    (cap : ∀ d : ℤ, 0 < d → (starts A d).card ≤ 2)
    (bound : 2 + (A \ fiber A s).card = 2*g+1)
    (excess : (half A s).card = g+1) :
    ∃ x ∈ A, (A.erase x).card + 1 = A.card ∧
      (∀ t, (half (A.erase x) t).card ≤ g) ∧
      (∀ B ⊆ A, (∀ t, (half B t).card ≤ g) → B.card ≤ (A.erase x).card) := by
  sorry

theorem midpoint (A : Finset ℤ) (s : ℤ) (b g : ℕ)
    (cap : ∀ d : ℤ, 0 < d → (starts A d).card ≤ b)
    (bound : b + (A \ fiber A s).card = 2*g+1)
    (excess : (half A s).card = g+1)
    (mid : ∃ x ∈ A, 2*x=s) :
    ∃ x ∈ A, ∀ t, (half (A.erase x) t).card ≤ g := by
  sorry

theorem dichotomy (A : Finset ℤ) (s : ℤ) (b g : ℕ)
    (cap : ∀ d : ℤ, 0 < d → (starts A d).card ≤ b)
    (bound : b + (A \ fiber A s).card = 2*g+1)
    (excess : (half A s).card = g+1)
    (pos : 0 < b)
    (narrow : b+1 < 2*(A \ fiber A s).card)
    (fail : ¬ ∃ x ∈ A, ∀ t, (half (A.erase x) t).card ≤ g) :
    (A \ fiber A s).card = g ∧ b = g+1 ∧ A.card = 3*g+2 ∧
    (∀ x ∈ A, 2*x ≠ s) ∧
    ∃ t u : ℤ, t ≠ s ∧ u ≠ s ∧ t ≠ u ∧
      (∀ v, g < (half A v).card ↔ v = s ∨ v = t ∨ v = u) ∧
      (∀ x ∈ fiber A s, x ∈ fiber A t ↔ x ∉ fiber A u) := by
  sorry

theorem optimal_pairs (A : Finset ℤ) (s t u : ℤ) (b g : ℕ)
    (cap : ∀ d : ℤ, 0 < d → (starts A d).card ≤ b)
    (bound : b + (A \ fiber A s).card = 2*g+1)
    (excess : (half A s).card = g+1)
    (rows : ∀ v, g < (half A v).card ↔ v = s ∨ v = t ∨ v = u)
    (split : ∀ z ∈ fiber A s, z ∈ fiber A t ↔ z ∉ fiber A u)
    (x y : ℤ) (hx : x ∈ A) (hy : y ∈ A) :
    (∀ v, (half ((A.erase x).erase y) v).card ≤ g) ↔
      (x ∈ fiber A s ∨ y ∈ fiber A s) ∧
      (x ∈ fiber A s → y ∈ fiber A s → (x ∈ fiber A t ↔ y ∉ fiber A t)) := by
  sorry

end OneDeletion
