import Mathlib.Data.Nat.Squarefree

namespace Hillclimb

def radical (n : Nat) : Nat := n.primeFactors.prod id

def tower : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => 2 ^ tower k n

def IsUpperBound (bound : Nat) : Prop :=
  ∀ a b c : Nat, 0 < a → 0 < b → a + b = c → Nat.Coprime a b →
    radical (a * b * c) ^ 3 ≤ c ^ 2 → c ≤ bound

end Hillclimb
