import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.FieldTheory.PrimeField
import Mathlib.Combinatorics.SimpleGraph.Clique

/-- The class of powers of `g` with exponent congruent to `j` modulo `p + 1`. -/
def AsgarliYip59.cyclotomicClass (p : ℕ) [Fact p.Prime]
    (g : GaloisField p 4) (j : ℕ) : Set (GaloisField p 4) :=
  {x | ∃ m : ℕ, x = g ^ (j + (p + 1) * m)}

def AsgarliYip59.connection (p : ℕ) [Fact p.Prime]
    (g : GaloisField p 4) (I : Finset ℕ) : Set (GaloisField p 4) :=
  ⋃ j ∈ I, AsgarliYip59.cyclotomicClass p g j

def AsgarliYip59.PP (p : ℕ) [Fact p.Prime]
    (g : GaloisField p 4) (I : Finset ℕ) : SimpleGraph (GaloisField p 4) :=
  SimpleGraph.fromRel (fun x y => y - x ∈ AsgarliYip59.connection p g I)

/-- Asgarli–Yip Conjecture 5.9, arXiv:2110.07176v5, p. 17. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime], p ≠ 2 →
    ∀ g : GaloisField p 4, IsPrimitiveRoot g (p ^ 4 - 1) →
    ∀ V : Submodule (ZMod p) (GaloisField p 4),
      Module.finrank (ZMod p) V = 2 → (1 : GaloisField p 4) ∈ V →
      ((∃ I : Finset ℕ, I ⊆ Finset.range (p + 1) ∧ I.card = (p + 1) / 2 ∧
          (AsgarliYip59.PP p g I).IsClique (V : Set (GaloisField p 4))) ↔
        ∃ k : ℕ, Odd k ∧ V = Submodule.span (ZMod p) {1, g ^ ((p + 1) * k)})
