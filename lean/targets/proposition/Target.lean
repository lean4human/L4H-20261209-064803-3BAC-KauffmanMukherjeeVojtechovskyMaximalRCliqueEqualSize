import Mathlib.Data.Fintype.Card

def problem522IsRack {Q : Type} (mul : Q → Q → Q) : Prop :=
  (∀ y, Function.Bijective (fun x => mul x y)) ∧
    ∀ x y z, mul (mul x y) z = mul (mul x z) (mul y z)

def problem522RCommute {Q : Type} (mul : Q → Q → Q) (a b : Q) : Prop :=
  ∀ x, mul (mul x a) b = mul (mul x b) a

def problem522IsRClique {Q : Type} (mul : Q → Q → Q) (C : Finset Q) : Prop :=
  ∀ a ∈ C, ∀ b ∈ C, problem522RCommute mul a b

def problem522IsMaximalRClique {Q : Type} (mul : Q → Q → Q) (C : Finset Q) : Prop :=
  problem522IsRClique mul C ∧ ∀ D, problem522IsRClique mul D → C ⊆ D → D = C

/-- An empty word is allowed. In a finite rack, inverses of right translations
are powers of those translations. -/
def problem522Connected {Q : Type} (mul : Q → Q → Q) : Prop :=
  ∀ x y : Q, ∃ word : List Q, word.foldl mul x = y

def wishpool_target_prop : Prop :=
  ∀ (Q : Type) [Fintype Q] [DecidableEq Q] (mul : Q → Q → Q),
    problem522IsRack mul → problem522Connected mul → ∀ C D : Finset Q,
      problem522IsMaximalRClique mul C → problem522IsMaximalRClique mul D → C.card = D.card
