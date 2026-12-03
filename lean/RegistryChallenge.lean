/-
Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0; see LICENSE.
-/
module

public import Mathlib

set_option backward.proofsInPublic true
@[expose] public section

open scoped Pointwise

namespace CosetCSP

/-! ### From `CosetCSP/Defs/Basic.lean` -/

/-- An instance of a multi-sorted constraint satisfaction problem over finite groups. -/
structure Instance where
  /-- The variables. -/
  X : Type
  [fintypeX : Fintype X]
  [decEqX : DecidableEq X]
  /-- The domain group of each variable. -/
  K : X → Type
  [groupK : ∀ x, Group (K x)]
  [fintypeK : ∀ x, Fintype (K x)]
  [decEqK : ∀ x, DecidableEq (K x)]
  /-- The index set of the constraints. -/
  C : Type
  [fintypeC : Fintype C]
  /-- The scope of each constraint. -/
  scope : C → Finset X
  /-- The relation of each constraint: a set of tuples on its scope. -/
  rel : ∀ c, Set (∀ x : scope c, K x)

attribute [instance] Instance.fintypeX Instance.decEqX Instance.groupK Instance.fintypeK
  Instance.decEqK Instance.fintypeC

namespace Instance

variable (J : Instance)

/-- A tuple on the set `U` of variables: one element of the domain group of each variable of `U`.
It is a group under the coordinatewise product. -/
abbrev Local (U : Finset J.X) : Type := ∀ x : U, J.K x

/-- A global assignment: one element of the domain group of every variable. -/
abbrev Assignment : Type := ∀ x : J.X, J.K x

/-- The restriction of a tuple on `U` to a subset `W` of `U`. -/
def restrict {U W : Finset J.X} (h : W ⊆ U) (t : J.Local U) : J.Local W :=
  fun x => t ⟨x.1, h x.2⟩

/-- The restriction of a global assignment to the set `U` of variables. -/
def proj (U : Finset J.X) (y : J.Assignment) : J.Local U :=
  fun x => y x.1

/-- The solution set: the global assignments whose restriction to the scope of every constraint
lies in its relation. -/
def Sol : Set J.Assignment :=
  {y | ∀ c, J.proj (J.scope c) y ∈ J.rel c}

/-- Every constraint has at most `r` variables in its scope. -/
def Arity (r : ℕ) : Prop :=
  ∀ c, (J.scope c).card ≤ r

/-- Every constraint relation is a left coset `g H` of a subgroup `H` of the product of the domain
groups over its scope. -/
def IsCoset : Prop :=
  ∀ c, ∃ (H : Subgroup (J.Local (J.scope c))) (g : J.Local (J.scope c)),
    J.rel c = g • (H : Set (J.Local (J.scope c)))

end Instance

/-- A class of groups. In every use it is closed under isomorphism. -/
abbrev GroupClass : Type 1 := ∀ (K : Type) [Group K], Prop

/-- The class of the groups isomorphic to a member of the family `G`. -/
def familyClass {ι : Type} (G : ι → Type) [∀ i, Group (G i)] : GroupClass :=
  fun (K : Type) [Group K] => ∃ i, Nonempty (K ≃* G i)

/-- Every domain group of the instance lies in the class `𝒦`. -/
def Instance.Over (J : Instance) (𝒦 : GroupClass) : Prop :=
  ∀ x, 𝒦 (J.K x)

/-! ### From `CosetCSP/Defs/Coh.lean` -/

namespace Instance

variable (J : Instance)

/-- The starting sets: the tuples on `U` that satisfy every constraint whose scope lies in `U`. -/
def localSol (U : Finset J.X) : Set (J.Local U) :=
  {t | ∀ (c : J.C) (h : J.scope c ⊆ U), J.restrict h t ∈ J.rel c}

/-- A family of sets of tuples, one set for every finite set of variables. Only the sets `S U` with
`U` of at most `k` elements are used. -/
abbrev Family : Type := ∀ U : Finset J.X, Set (J.Local U)

/-- A system of integer weights: one integer for every tuple on every finite set of variables. -/
abbrev Weights : Type := ∀ U : Finset J.X, J.Local U → ℤ

/-- `w` is a `ℤ`-affine `k`-solution on the family `S`: the weights vanish outside `S`, they sum to
`1` on every set of at most `k` variables, and the weights on `U` have the weights on `W` as their
marginals, for all `W ⊆ U`. -/
structure IsAffineSol (k : ℕ) (S : J.Family) (w : J.Weights) : Prop where
  /-- The weights vanish outside the family. -/
  support : ∀ U : Finset J.X, U.card ≤ k → ∀ t : J.Local U, t ∉ S U → w U t = 0
  /-- The weights on every set sum to `1`. -/
  sum_one : ∀ U : Finset J.X, U.card ≤ k → ∑ t : J.Local U, w U t = 1
  /-- Marginals: summing the weights on `U` over the tuples that restrict to `s` gives the weight
  of `s`. -/
  marginal : ∀ (U W : Finset J.X) (h : W ⊆ U), U.card ≤ k → ∀ s ∈ S W,
    (∑ t : J.Local U, if J.restrict h t = s then w U t else 0) = w W s

/-- The weights are pinned at `(U₀, s₀)`: on `U₀` they are the indicator of the tuple `s₀`. -/
def IsPinned (w : J.Weights) (U₀ : Finset J.X) (s₀ : J.Local U₀) : Prop :=
  ∀ t : J.Local U₀, w U₀ t = if t = s₀ then 1 else 0

/-- `S` lies inside the starting sets and the first rule (`k`-consistency) removes nothing from it:
for `W ⊆ U`, every tuple of `S U` restricts into `S W`, and every tuple of `S W` is the restriction
of a tuple of `S U`. -/
structure IsConsistentFamily (k : ℕ) (S : J.Family) : Prop where
  /-- The family lies inside the starting sets. -/
  subset_localSol : ∀ U : Finset J.X, U.card ≤ k → S U ⊆ J.localSol U
  /-- Restrictions stay in the family. -/
  restrict_mem : ∀ (U W : Finset J.X) (h : W ⊆ U), U.card ≤ k → ∀ t ∈ S U, J.restrict h t ∈ S W
  /-- Every tuple of the family extends to every larger set. -/
  exists_extension : ∀ (U W : Finset J.X) (h : W ⊆ U), U.card ≤ k → ∀ s ∈ S W,
    ∃ t ∈ S U, J.restrict h t = s

/-- `S` is a `Coh_k`-family: it lies inside the starting sets and neither rule removes anything from
it. The second rule keeps a tuple `s₀ ∈ S U₀` when a `ℤ`-affine `k`-solution on `S` pinned at
`(U₀, s₀)` exists. -/
structure IsCohFamily (k : ℕ) (S : J.Family) : Prop extends J.IsConsistentFamily k S where
  /-- Every tuple of the family has a pinned `ℤ`-affine `k`-solution on the family. -/
  exists_pinned : ∀ U₀ : Finset J.X, U₀.card ≤ k → ∀ s₀ ∈ S U₀,
    ∃ w : J.Weights, J.IsAffineSol k S w ∧ J.IsPinned w U₀ s₀

/-- The fixpoint of cohomological `k`-consistency: the union of all `Coh_k`-families, on the sets of
at most `k` variables (and empty on larger sets). -/
def cohFixpoint (k : ℕ) : J.Family :=
  fun U => {t | U.card ≤ k ∧ ∃ S : J.Family, J.IsCohFamily k S ∧ t ∈ S U}

/-- Cohomological `k`-consistency accepts the instance: its fixpoint is non-empty. (A fixpoint is
non-empty exactly when its set at the empty set of variables is.) -/
def Accepts (k : ℕ) : Prop :=
  (J.cohFixpoint k ∅).Nonempty

/-- The fixpoint of `k`-consistency alone: the union of all families that lie inside the starting
sets and from which the first rule removes nothing. -/
def consFixpoint (k : ℕ) : J.Family :=
  fun U => {t | U.card ≤ k ∧ ∃ S : J.Family, J.IsConsistentFamily k S ∧ t ∈ S U}

/-- `ℤ`-affine `k`-consistency accepts the instance: a `ℤ`-affine `k`-solution, with no pinning,
exists on the fixpoint of `k`-consistency. -/
def AffineAccepts (k : ℕ) : Prop :=
  ∃ w : J.Weights, J.IsAffineSol k (J.consFixpoint k) w

/-- One removal step of the algorithm of Definition 2.2 on the current family `S`: the tuple `t` of
`S U` may be removed when the first rule removes it (a restriction of `t` is missing, or `t` is not
a restriction of a tuple on a larger set) or the second rule removes it (no pinned solution). -/
def Removable (k : ℕ) (S : J.Family) (U : Finset J.X) (t : J.Local U) : Prop :=
  (∃ (W : Finset J.X) (h : W ⊆ U), J.restrict h t ∉ S W) ∨
  (∃ (U' : Finset J.X) (h : U ⊆ U'), U'.card ≤ k ∧ ¬ ∃ t' ∈ S U', J.restrict h t' = t) ∨
  ¬ ∃ w : J.Weights, J.IsAffineSol k S w ∧ J.IsPinned w U t

/-- One removal step of the first rule alone on the current family `S`: a restriction of `t` is
missing, or `t` is not a restriction of a tuple on a larger set. -/
def RemovableByRuleOne (k : ℕ) (S : J.Family) (U : Finset J.X) (t : J.Local U) : Prop :=
  (∃ (W : Finset J.X) (h : W ⊆ U), J.restrict h t ∉ S W) ∨
  (∃ (U' : Finset J.X) (h : U ⊆ U'), U'.card ≤ k ∧ ¬ ∃ t' ∈ S U', J.restrict h t' = t)

end Instance

/-- `Coh_k` solves the `r`-ary coset instances over the class `𝒦`: the width `k` is at least the
arity `r`, and every such instance that `Coh_k` accepts has a solution. -/
def CohSolves (𝒦 : GroupClass) (r k : ℕ) : Prop :=
  r ≤ k ∧ ∀ J : Instance, J.IsCoset → J.Over 𝒦 → J.Arity r → J.Accepts k → J.Sol.Nonempty

/-- `ℤ`-affine `k`-consistency solves the `r`-ary coset instances over the class `𝒦`. -/
def AffineSolves (𝒦 : GroupClass) (r k : ℕ) : Prop :=
  r ≤ k ∧ ∀ J : Instance, J.IsCoset → J.Over 𝒦 → J.Arity r → J.AffineAccepts k → J.Sol.Nonempty

/-- A group is a subdirect product of finitely many groups of the class `𝒦`: it embeds in their
product, and it projects onto every factor. A direct product of groups of `𝒦` is a special case. -/
def IsSubdirectProductOf (𝒦 : GroupClass) (Γ : Type) [Group Γ] : Prop :=
  ∃ (m : ℕ) (B : Fin m → Type) (_ : ∀ j, Group (B j)) (f : Γ →* ∀ j, B j),
    (∀ j, 𝒦 (B j)) ∧ Function.Injective f ∧ ∀ j, Function.Surjective (fun γ : Γ => f γ j)

/-- Every finite family of groups drawn from the class `𝒦` is solved by `Coh_k` of some constant
width, at every arity. -/
def SolvedAtEveryArity (𝒦 : GroupClass) : Prop :=
  ∀ (ι : Type) [Finite ι] (G : ι → Type) [∀ i, Group (G i)], (∀ i, 𝒦 (G i)) →
    ∀ r : ℕ, 1 ≤ r → ∃ k : ℕ, CohSolves (familyClass G) r k

/-! ### From `CosetCSP/Defs/Constructions.lean` -/

namespace Instance

variable (J : Instance)

/-- The coordinatewise image of a tuple on `U` under maps `π x` of the domains. -/
def mapLocal {K' : J.X → Type} (π : ∀ x, J.K x → K' x) (U : Finset J.X) (t : J.Local U) :
    ∀ x : U, K' x :=
  fun x => π x.1 (t x)

/-- The pinned instance: the instance `J` with one more constraint, of scope `{x}`, which says that
the variable `x` takes the value `a`. -/
def pin (x : J.X) (a : J.K x) : Instance where
  X := J.X
  K := J.K
  C := Option J.C
  scope := fun c => c.elim {x} J.scope
  rel := fun c =>
    match c with
    | none => {t | t ⟨x, Finset.mem_singleton_self x⟩ = a}
    | some c => J.rel c

/-- The refined quotient instance of Theorem 2.3(2), for group homomorphisms `π x : K x →* K' x`, a
family `S` and an arity `r`. Its variables are those of `J`, its domains are the groups `K' x`, and
its constraints are the images under `π` of `S (scope c)` for every constraint `c` of `J`, and of
`S U` for every set `U` of at most `r` variables. -/
def quotInst (K' : J.X → Type) [∀ x, Group (K' x)] [∀ x, Fintype (K' x)]
    [∀ x, DecidableEq (K' x)] (π : ∀ x, J.K x →* K' x) (S : J.Family) (r : ℕ) : Instance where
  X := J.X
  K := K'
  C := J.C ⊕ {U : Finset J.X // U.card ≤ r}
  scope := fun c => c.elim J.scope (fun U => U.1)
  rel := fun c =>
    match c with
    | .inl c => J.mapLocal (fun x => π x) (J.scope c) '' S (J.scope c)
    | .inr U => J.mapLocal (fun x => π x) U.1 '' S U.1

/-- The instance conjugated coordinatewise by the global assignment `g`: every relation is replaced
by its image under conjugation by the restriction of `g` to the scope. -/
def conj (g : J.Assignment) : Instance where
  X := J.X
  K := J.K
  C := J.C
  scope := J.scope
  rel := fun c => (fun t : J.Local (J.scope c) =>
    J.proj (J.scope c) g * t * (J.proj (J.scope c) g)⁻¹) '' J.rel c

/-- The instance restricted to subgroups `Q x` of the domain groups: the domain of `x` is `Q x`, and
a tuple of elements of the subgroups satisfies a constraint when it satisfies it in `J`. -/
noncomputable def restrictDomains (Q : ∀ x, Subgroup (J.K x)) : Instance where
  X := J.X
  K := fun x => Q x
  fintypeK := fun _ => Fintype.ofFinite _
  C := J.C
  scope := J.scope
  rel := fun c => {t | (fun x : J.scope c => ((t x : Q x.1) : J.K x.1)) ∈ J.rel c}

end Instance

/-! ### From `CosetCSP/Defs/Groups.lean` -/

/-- `O_p(G)`: the subgroup generated by all normal `p`-subgroups of `G`. -/
def pCore (p : ℕ) (G : Type*) [Group G] : Subgroup G :=
  ⨆ N : {N : Subgroup G // N.Normal ∧ IsPGroup p N}, N.1

/-- `O_{p'}(G)`: the subgroup generated by all normal subgroups of `G` of order prime to `p`. -/
def pPrimeCore (p : ℕ) (G : Type*) [Group G] : Subgroup G :=
  ⨆ N : {N : Subgroup G // N.Normal ∧ (Nat.card N).Coprime p}, N.1

/-- `P` is a Sylow `p`-subgroup of the subgroup `H`: it lies in `H`, it is a `p`-group, and its
index in `H` is prime to `p`. -/
def IsSylowIn (p : ℕ) {G : Type*} [Group G] (P H : Subgroup G) : Prop :=
  P ≤ H ∧ IsPGroup p P ∧ ∃ m : ℕ, Nat.card H = m * Nat.card P ∧ m.Coprime p

/-- `R` is a Hall `p'`-subgroup of the subgroup `H`: it lies in `H`, its order is prime to `p`, and
its index in `H` is a power of `p`. -/
def IsHallPrimeIn (p : ℕ) {G : Type*} [Group G] (R H : Subgroup G) : Prop :=
  R ≤ H ∧ (Nat.card R).Coprime p ∧ ∃ n : ℕ, Nat.card H = p ^ n * Nat.card R

section Cocycle

variable (H : Type*) {V : Type*} [Group H] [AddCommGroup V] [DistribMulAction H V]

/-- The elements of `H` that act trivially on `V` modulo the subset `U`. When `U` is an invariant
subgroup this is the kernel of `H → Aut (V / U)`. -/
def actionKernelMod (U : Set V) : Set H :=
  {g | ∀ v : V, g • v - v ∈ U}

variable {H}

/-- The chain of Lemma 3.4 for a map `Φ : H → V`, with the index shifted by one:
`kernelChain Φ 0 = {0}` is the lemma's `U*_{-1}`, and `kernelChain Φ (r + 1)` is its `U*_r`: the
set of all `v` that agree, modulo `U*_{r-1}`, with a value of `Φ` on `K_r`, where
`K_r = actionKernelMod H (kernelChain Φ r)`. -/
def kernelChain (Φ : H → V) : ℕ → Set V
  | 0 => {0}
  | r + 1 => {v | ∃ g ∈ actionKernelMod H (kernelChain Φ r), v - Φ g ∈ kernelChain Φ r}

end Cocycle

/-! ### From `CosetCSP/Defs/Shifted.lean` -/

/-- The situation of Proposition 2.5(2) after its normalizations. -/
structure ShiftedForm (p : ℕ) where
  /-- The instance. -/
  J : Instance
  /-- The quotient group `Q x` of the domain group of every variable. -/
  Q : J.X → Type
  [groupQ : ∀ x, Group (Q x)]
  /-- The quotient map `K x → Q x`. -/
  π : ∀ x, J.K x →* Q x
  π_surjective : ∀ x, Function.Surjective (π x)
  /-- The normal subgroup `Z x`, written additively. -/
  A : J.X → Type
  [addCommGroupA : ∀ x, AddCommGroup (A x)]
  [moduleA : ∀ x, Module (ZMod p) (A x)]
  [actionA : ∀ x, DistribMulAction (Q x) (A x)]
  /-- The inclusion of `Z x` in `K x`. -/
  ι : ∀ x, Multiplicative (A x) →* J.K x
  ι_injective : ∀ x, Function.Injective (ι x)
  /-- `Z x` is the kernel of the quotient map. -/
  range_ι : ∀ x, (ι x).range = (π x).ker
  /-- The action of `Q x` on `Z x` is conjugation. -/
  ι_smul : ∀ (x : J.X) (g : J.K x) (a : A x),
    ι x (Multiplicative.ofAdd (π x g • a)) = g * ι x (Multiplicative.ofAdd a) * g⁻¹
  /-- The subgroup `H_C` of every constraint. -/
  Hc : ∀ c : J.C, Subgroup (J.Local (J.scope c))
  /-- The element `z*_C` of every constraint. -/
  zstar : ∀ c : J.C, ∀ x : J.scope c, A x.1
  /-- Every constraint is the coset `z*_C H_C`. -/
  rel_eq : ∀ c : J.C, J.rel c =
    (fun x : J.scope c => ι x.1 (Multiplicative.ofAdd (zstar c x))) •
      (Hc c : Set (J.Local (J.scope c)))
  /-- The subgroup `H̄` of the product of the quotient groups. -/
  Hbar : Subgroup (∀ x, Q x)
  /-- `H̄` projects onto every `Q x`. -/
  Hbar_surjective : ∀ x, Function.Surjective (fun h : Hbar => (h : ∀ x, Q x) x)
  /-- The image of `H_C` in the quotient is the restriction of `H̄` to the scope. -/
  proj_Hc : ∀ c : J.C,
    (fun (t : J.Local (J.scope c)) (x : J.scope c) => π x.1 (t x)) '' (Hc c : Set _) =
      (fun (h : ∀ x, Q x) (x : J.scope c) => h x.1) '' (Hbar : Set (∀ x, Q x))
  /-- Every solution projects into `H̄`. -/
  sol_mem : ∀ y ∈ J.Sol, (fun x => π x (y x)) ∈ Hbar

attribute [instance] ShiftedForm.groupQ ShiftedForm.addCommGroupA ShiftedForm.moduleA
  ShiftedForm.actionA

namespace ShiftedForm

variable {p : ℕ} (D : ShiftedForm p)

/-- The product of the `Z x` over the scope of the constraint `c`, written additively. -/
abbrev Vloc (c : D.J.C) : Type := ∀ x : D.J.scope c, D.A x.1

/-- The inclusion of the product of the `Z x` over the scope of `c` in the product of the `K x`. -/
def incl (c : D.J.C) (a : D.Vloc c) : D.J.Local (D.J.scope c) :=
  fun x => D.ι x.1 (Multiplicative.ofAdd (a x))

/-- `K_{C,Z}`: the elements of the product of the `Z x` over the scope of `c` that lie in `H_C`. -/
def KCZ (c : D.J.C) : Set (D.Vloc c) :=
  {a | D.incl c a ∈ D.Hc c}

/-- The families `(a_C)` that are zero in `V_cok`: for one global element `z` of the product of all
`Z x`, every `a_C` agrees with the restriction of `z` modulo `K_{C,Z}`. -/
def cokRel : Set (∀ c, D.Vloc c) :=
  {a | ∃ z : ∀ x, D.A x, ∀ c, (a c - fun x : D.J.scope c => z x.1) ∈ D.KCZ c}

/-- The coordinatewise action of an element of the product of the `Q x` on the families `(a_C)`. -/
def act (h : ∀ x, D.Q x) (a : ∀ c, D.Vloc c) : ∀ c, D.Vloc c :=
  fun c x => h x.1 • a c x

/-- A model of the module `V_cok` of Proposition 2.5(2): a module `V` over the field with `p`
elements, with an action of `H̄`, and a surjective linear map `q` from the families `(a_C)` onto `V`
that is compatible with the actions and whose kernel is `cokRel`. -/
structure CokModel (V : Type) [AddCommGroup V] [Module (ZMod p) V]
    [DistribMulAction D.Hbar V] where
  /-- The quotient map onto `V_cok`. -/
  q : (∀ c, D.Vloc c) →ₗ[ZMod p] V
  q_surjective : Function.Surjective q
  q_eq_zero_iff : ∀ a : ∀ c, D.Vloc c, q a = 0 ↔ a ∈ D.cokRel
  q_act : ∀ (h : D.Hbar) (a : ∀ c, D.Vloc c), q (D.act (h : ∀ x, D.Q x) a) = h • q a

variable {V : Type} [AddCommGroup V] [Module (ZMod p) V] [DistribMulAction D.Hbar V]

/-- The element `c*` of `V_cok`: the class of the family `(-z*_C)`. -/
def cstar (M : D.CokModel V) : V :=
  M.q (fun c => - D.zstar c)

/-- `Φ` is the map of Proposition 2.5(2): whenever `y` is a global lift of `h ∈ H̄`, and for every
constraint `C` the element `incl (d C) * y|_{S_C}` is a lift of `h|_{S_C}` in `H_C`, the value
`Φ h` is the class of the family `d`. (With `y` the value of the chosen sections at `h`, the element
`d C` is the paper's `z` of the lift.) -/
def IsCocycleOf (M : D.CokModel V) (Φ : D.Hbar → V) : Prop :=
  ∀ (h : D.Hbar) (y : D.J.Assignment) (d : ∀ c, D.Vloc c),
    (∀ x, D.π x (y x) = (h : ∀ x, D.Q x) x) →
    (∀ c, D.incl c (d c) * D.J.proj (D.J.scope c) y ∈ D.Hc c) →
    Φ h = M.q d

/-- The variable `x` is in the support of the section `W₁ / W₂` of `V`: this section is isomorphic,
compatibly with the action of `H̄`, to a section `U₁ / U₂` of `Z x`, on which `H̄` acts through its
projection to `Q x`. The isomorphism is given by a linear map `f` from `W₁` to `Z x` with values in
`U₁`, onto `U₁` modulo `U₂`, with `f w ∈ U₂` exactly for `w ∈ W₂`, and compatible with the actions
modulo `U₂`. -/
def InSupport (W₁ W₂ : Submodule (ZMod p) V) (x : D.J.X) : Prop :=
  ∃ (U₁ U₂ : Submodule (ZMod p) (D.A x)) (f : W₁ →ₗ[ZMod p] D.A x),
    U₂ ≤ U₁ ∧
    (∀ (g : D.Q x), ∀ u ∈ U₁, g • u ∈ U₁) ∧
    (∀ (g : D.Q x), ∀ u ∈ U₂, g • u ∈ U₂) ∧
    (∀ w : W₁, f w ∈ U₁) ∧
    (∀ w : W₁, f w ∈ U₂ ↔ (w : V) ∈ W₂) ∧
    (∀ u ∈ U₁, ∃ w : W₁, f w - u ∈ U₂) ∧
    (∀ (h : D.Hbar) (w w' : W₁), (w' : V) = h • (w : V) →
      f w' - (h : ∀ x, D.Q x) x • f w ∈ U₂)

end ShiftedForm

/-! ### From `CosetCSP/Defs/Polynomials.lean` -/

/-- A bijection `e` of a group with the tuples of length `L` over the field with `p` elements is
given by coordinates of a central series with factors of order `p`: the identity has coordinates
`0`; the coordinate `j` of a product is the sum of the coordinates `j` plus a correction `ω j` that
depends only on the coordinates before `j`; and the elements whose coordinates before `j` vanish
commute with every element up to an element whose coordinates up to `j` vanish. -/
def IsCentralSeriesCoordinates (p : ℕ) {G : Type} [Group G] {L : ℕ} (e : G ≃ (Fin L → ZMod p)) :
    Prop :=
  e 1 = 0 ∧
  (∃ ω : Fin L → (Fin L → ZMod p) → (Fin L → ZMod p) → ZMod p,
    (∀ (j : Fin L) (a a' b b' : Fin L → ZMod p), (∀ i, i < j → a i = a' i) →
      (∀ i, i < j → b i = b' i) → ω j a b = ω j a' b') ∧
    ∀ (x y : G) (j : Fin L), e (x * y) j = e x j + e y j + ω j (e x) (e y)) ∧
  ∀ (j : Fin L) (x y : G), (∀ i, i < j → e y i = 0) → ∀ i, i ≤ j → e (x * y * x⁻¹ * y⁻¹) i = 0

namespace Instance

/-- Coordinates for an instance: every domain group is identified with the tuples of some length
over the field with `p` elements. -/
structure Coordinates (J : Instance) (p : ℕ) where
  /-- The number of coordinates of the variable `x`. -/
  len : J.X → ℕ
  /-- The coordinates of the elements of the domain group of `x`. -/
  coord : ∀ x, J.K x ≃ (Fin (len x) → ZMod p)

/-- The assignment that extends a tuple on `U` by the identity outside `U`. -/
def extendOne (J : Instance) {U : Finset J.X} (t : J.Local U) : J.Assignment :=
  fun x => if h : x ∈ U then t ⟨x, h⟩ else 1

namespace Coordinates

variable {J : Instance} {p : ℕ} (κ : J.Coordinates p)

/-- The indeterminates: one for every coordinate of every variable. -/
abbrev Var : Type := Σ x : J.X, Fin (κ.len x)

/-- The point of an assignment: the values of all coordinates. -/
def point (y : J.Assignment) : κ.Var → ZMod p :=
  fun v => κ.coord v.1 (y v.1) v.2

/-- The variables of the instance that occur in a monomial. -/
def monomialVars (m : κ.Var →₀ ℕ) : Finset J.X :=
  m.support.image Sigma.fst

/-- The variables of the instance that occur in a polynomial. -/
noncomputable def polyVars (P : MvPolynomial κ.Var (ZMod p)) : Finset J.X :=
  P.vars.image Sigma.fst

/-- The group-variable degree of `P` is at most `k`: every monomial of `P` involves at most `k`
variables of the instance. -/
def GroupDegreeLE (k : ℕ) (P : MvPolynomial κ.Var (ZMod p)) : Prop :=
  ∀ m ∈ P.support, (κ.monomialVars m).card ≤ k

/-- The field equation of an indeterminate. -/
noncomputable def fieldEquation (v : κ.Var) : MvPolynomial κ.Var (ZMod p) :=
  MvPolynomial.X v ^ p - MvPolynomial.X v

/-- A family of coset-defining polynomials: for every constraint a set of polynomials in the
coordinates of its scope whose common zeros, among the points of assignments, are exactly the
assignments that satisfy the constraint. -/
structure IsDefining (gen : J.C → Set (MvPolynomial κ.Var (ZMod p))) : Prop where
  polyVars_subset : ∀ c, ∀ A ∈ gen c, κ.polyVars A ⊆ J.scope c
  forall_eval_eq_zero_iff : ∀ (c : J.C) (y : J.Assignment),
    (∀ A ∈ gen c, MvPolynomial.eval (κ.point y) A = 0) ↔ J.proj (J.scope c) y ∈ J.rel c

/-- `F` has a Nullstellensatz representation of scope-width at most `k` in the ideal generated by
the coset-defining polynomials `gen` and the field equations. -/
def HasRepresentation (gen : J.C → Set (MvPolynomial κ.Var (ZMod p))) (k : ℕ)
    (F : MvPolynomial κ.Var (ZMod p)) : Prop :=
  ∃ (n : ℕ) (Q A : Fin n → MvPolynomial κ.Var (ZMod p)),
    (∀ i, (∃ c, A i ∈ gen c) ∨ ∃ v, A i = κ.fieldEquation v) ∧
    F = ∑ i, Q i * A i ∧
    ∀ i, ∀ m ∈ (Q i).support, (κ.monomialVars m ∪ κ.polyVars (A i)).card ≤ k

/-- The expectation modulo `p` of a polynomial under the integer weights `w`: every monomial is
summed, with the weights, over the tuples on the set of the variables that occur in it. -/
noncomputable def expectation (w : J.Weights) (P : MvPolynomial κ.Var (ZMod p)) : ZMod p :=
  ∑ m ∈ P.support, P.coeff m *
    ∑ t : J.Local (κ.monomialVars m), (w (κ.monomialVars m) t : ZMod p) *
      MvPolynomial.eval (κ.point (J.extendOne t)) (MvPolynomial.monomial m 1)

end Coordinates

end Instance

/-! ### Headline Theorems of the Focused Paper (`CosetCSP/Paper/Statements.lean`)

Note on numbering: Lean declaration names and copied docstrings below retain the Expanded edition's
Section 2–3 numbering (`thm_2_4_2` = Focused Remark 2.7(i), `prop_2_5_*` = Focused Proposition 2.8,
`lem_3_4_*` = Focused Lemma 3.3, `lem_3_5_*` = Focused Lemma 3.4, `lem_3_3_fixpoint` = Focused
Lemma 3.5, `thm_3_6` = Focused Theorem 1.1 & Theorem 3.6); see `lean/formalization.yaml` and
`lean/WHAT_TO_READ.md` for the full Focused-to-Expanded crosswalk. -/

/-- Theorem 2.3(1), for the fixpoint: every set of the non-empty fixpoint of a coset instance is a
left coset of a subgroup. -/
theorem thm_2_3_1 (J : Instance) (hJ : J.IsCoset) (k : ℕ) (hacc : J.Accepts k)
    (U : Finset J.X) (hU : U.card ≤ k) :
    ∃ (H : Subgroup (J.Local U)) (g : J.Local U),
      J.cohFixpoint k U = g • (H : Set (J.Local U)) :=
  sorry

/-- Theorem 2.3(2): the image of the non-empty fixpoint under surjective homomorphisms of the
domains is a non-empty `Coh_k`-family of the refined quotient instance, which is a coset
instance. -/
theorem thm_2_3_2 (J : Instance) (hJ : J.IsCoset) (r k : ℕ) (hr : J.Arity r) (hrk : r ≤ k)
    (hacc : J.Accepts k) (K' : J.X → Type) [∀ x, Group (K' x)] [∀ x, Fintype (K' x)]
    [∀ x, DecidableEq (K' x)] (π : ∀ x, J.K x →* K' x) (hπ : ∀ x, Function.Surjective (π x)) :
    (J.quotInst K' π (J.cohFixpoint k) r).IsCoset ∧
    (J.quotInst K' π (J.cohFixpoint k) r).IsCohFamily k
      (fun U => J.mapLocal (fun x => π x) U '' J.cohFixpoint k U) ∧
    (J.mapLocal (fun x => π x) ∅ '' J.cohFixpoint k ∅).Nonempty :=
  sorry

/-- Theorem 2.3(2), second half: on every set of at most `r` variables the image family is the
fixpoint of the refined quotient instance. -/
theorem thm_2_3_2_small (J : Instance) (hJ : J.IsCoset) (r k : ℕ) (hr : J.Arity r) (hrk : r ≤ k)
    (hacc : J.Accepts k) (K' : J.X → Type) [∀ x, Group (K' x)] [∀ x, Fintype (K' x)]
    [∀ x, DecidableEq (K' x)] (π : ∀ x, J.K x →* K' x) (hπ : ∀ x, Function.Surjective (π x))
    (U : Finset J.X) (hU : U.card ≤ r) :
    (J.quotInst K' π (J.cohFixpoint k) r).cohFixpoint k U =
      J.mapLocal (fun x => π x) U '' J.cohFixpoint k U :=
  sorry

/-- Theorem 2.3(3), Exact Pinning-Lifting, for the fixpoint: on every set of at most `m` variables
the fixpoint of `Coh_{k'+m}` is exactly the set of restrictions of the solutions. -/
theorem thm_2_3_3 (𝒞 : Instance → Prop)
    (hpin : ∀ J : Instance, 𝒞 J → ∀ (x : J.X) (a : J.K x), 𝒞 (J.pin x a)) (k' m : ℕ)
    (hsolve : ∀ J : Instance, 𝒞 J → J.Accepts k' → J.Sol.Nonempty)
    (J : Instance) (hJ : 𝒞 J) (U₀ : Finset J.X) (hU₀ : U₀.card ≤ m) :
    J.cohFixpoint (k' + m) U₀ = J.proj U₀ '' J.Sol :=
  sorry

/-- Theorem 2.4(1), the coordinates: every group of order `p ^ L` has coordinates of a central
series with factors of order `p`, in which the multiplication is the sum of the coordinates up to a
correction that depends on the earlier coordinates only. -/
theorem thm_2_4_1_coordinates (p : ℕ) [Fact p.Prime] (G : Type) [Group G] [Finite G] (L : ℕ)
    (hG : Nat.card G = p ^ L) :
    ∃ e : G ≃ (Fin L → ZMod p), IsCentralSeriesCoordinates p e :=
  sorry

/-- Theorem 2.4(1), Nullstellensatz membership: for a finite family of finite `p`-groups and every
arity `r` there is a width `k` such that, for every satisfiable coset instance, every polynomial of
group-variable degree at most `r` that vanishes on all solutions has a Nullstellensatz
representation of scope-width at most `k`. -/
theorem thm_2_4_1_nullstellensatz (p : ℕ) [Fact p.Prime] {ι : Type} [Finite ι] (G : ι → Type)
    [∀ i, Group (G i)] [∀ i, Finite (G i)] (hG : ∀ i, IsPGroup p (G i)) (r : ℕ) (hr : 1 ≤ r) :
    ∃ k : ℕ, r ≤ k ∧ ∀ J : Instance, J.IsCoset → J.Over (familyClass G) → J.Arity r →
      J.Sol.Nonempty →
      ∀ (κ : J.Coordinates p) (gen : J.C → Set (MvPolynomial κ.Var (ZMod p))), κ.IsDefining gen →
      ∀ F : MvPolynomial κ.Var (ZMod p), κ.GroupDegreeLE r F →
        (∀ y ∈ J.Sol, MvPolynomial.eval (κ.point y) F = 0) → κ.HasRepresentation gen k F :=
  sorry

/-- Theorem 2.4(1), "Moreover": there is a width `k` such that, for every coset instance without a
solution, the polynomial `1` has a Nullstellensatz representation of scope-width at most `k`. -/
theorem thm_2_4_1_nullstellensatz_one (p : ℕ) [Fact p.Prime] {ι : Type} [Finite ι] (G : ι → Type)
    [∀ i, Group (G i)] [∀ i, Finite (G i)] (hG : ∀ i, IsPGroup p (G i)) (r : ℕ) (hr : 1 ≤ r) :
    ∃ k : ℕ, r ≤ k ∧ ∀ J : Instance, J.IsCoset → J.Over (familyClass G) → J.Arity r →
      ¬ J.Sol.Nonempty →
      ∀ (κ : J.Coordinates p) (gen : J.C → Set (MvPolynomial κ.Var (ZMod p))), κ.IsDefining gen →
        κ.HasRepresentation gen k 1 :=
  sorry

/-- Theorem 2.4(1), "In particular", for polynomials: there is a width `k` such that, for every
satisfiable coset instance, every polynomial of group-variable degree at most `r` that vanishes on
all solutions has expectation `0` modulo `p` under every `ℤ`-affine `k`-solution on every
`k`-consistent family. -/
theorem thm_2_4_1_expectation_poly (p : ℕ) [Fact p.Prime] {ι : Type} [Finite ι] (G : ι → Type)
    [∀ i, Group (G i)] [∀ i, Finite (G i)] (hG : ∀ i, IsPGroup p (G i)) (r : ℕ) (hr : 1 ≤ r) :
    ∃ k : ℕ, r ≤ k ∧ ∀ J : Instance, J.IsCoset → J.Over (familyClass G) → J.Arity r →
      J.Sol.Nonempty →
      ∀ (κ : J.Coordinates p) (F : MvPolynomial κ.Var (ZMod p)), κ.GroupDegreeLE r F →
        (∀ y ∈ J.Sol, MvPolynomial.eval (κ.point y) F = 0) →
        ∀ (S : J.Family) (w : J.Weights), J.IsConsistentFamily k S → J.IsAffineSol k S w →
          κ.expectation w F = 0 :=
  sorry

/-- Theorem 2.4(2), nilpotent completeness: for a finite family of finite nilpotent groups and every
arity, `ℤ`-affine `k`-consistency of some constant width solves the coset instances, and so does
`Coh_k`. -/
theorem thm_2_4_2 {ι : Type} [Finite ι] (G : ι → Type) [∀ i, Group (G i)] [∀ i, Finite (G i)]
    [∀ i, Group.IsNilpotent (G i)] (r : ℕ) (hr : 1 ≤ r) :
    ∃ k : ℕ, AffineSolves (familyClass G) r k ∧ CohSolves (familyClass G) r k :=
  sorry

/-- Proposition 2.5(1), subdirect reduction: let `N₁`, `N₂` be normal subgroups of `Γ` with trivial
intersection. If `Coh_k` solves the instances of arity `2 r` over a class `𝒦` together with `Γ / N₁`
and `Γ / N₂`, then `Coh_k` solves the instances of arity `r` over `𝒦` together with `Γ`. -/
theorem prop_2_5_1 (𝒦 : GroupClass) (Γ : Type) [Group Γ] [Finite Γ] (N₁ N₂ : Subgroup Γ)
    [N₁.Normal] [N₂.Normal] (hN : N₁ ⊓ N₂ = ⊥) (r k : ℕ)
    (hsolve : CohSolves
      (fun (K : Type) [Group K] => 𝒦 K ∨ Nonempty (K ≃* Γ ⧸ N₁) ∨ Nonempty (K ≃* Γ ⧸ N₂))
      (2 * r) k) :
    CohSolves (fun (K : Type) [Group K] => 𝒦 K ∨ Nonempty (K ≃* Γ)) r k :=
  sorry

/-- Proposition 2.5(2), universal 1-cocycle exactness, for an instance in standard shifted form and
a model `V` of the module `V_cok`: the map `Φ` of the proposition exists (so it does not depend on
the lifts or on the sections), it is a 1-cocycle of `H̄` in `V_cok`, and the instance has a solution
if and only if `c*` is a value of `Φ`. -/
theorem prop_2_5_2 (p : ℕ) [Fact p.Prime] (D : ShiftedForm p) (V : Type) [AddCommGroup V]
    [Module (ZMod p) V] [DistribMulAction D.Hbar V] (M : D.CokModel V) :
    ∃ Φ : D.Hbar → V, D.IsCocycleOf M Φ ∧ groupCohomology.IsCocycle₁ Φ ∧
      (D.J.Sol.Nonempty ↔ ∃ h : D.Hbar, Φ h = D.cstar M) :=
  sorry

/-- Proposition 2.5(2): a model of the module `V_cok` exists for every instance in standard shifted
form. -/
theorem prop_2_5_2_cokModel_exists (p : ℕ) [Fact p.Prime] (D : ShiftedForm p) :
    ∃ (V : Type) (_ : AddCommGroup V) (_ : Module (ZMod p) V) (_ : DistribMulAction D.Hbar V),
      Nonempty (D.CokModel V) :=
  sorry

/-- Proposition 2.5(2), the normalizations. Let `J` be a coset instance of arity `r` with
non-empty `Coh_k` fixpoint, `r ≤ k`, and let `Z x` be abelian normal subgroups of exponent `p`
such that on every set of at most `r` variables the image of the fixpoint is the set of
restrictions of the solutions of the refined quotient instance. Then there is an instance in
standard shifted form, on the same variables, in which every set of at most `r` variables is the
scope of a constraint, with a non-empty `Coh_k`-family, which is the `Coh_k` fixpoint of the new
instance (the family is "unchanged"), whose sets on the scopes are the
constraints and whose refined quotient instance has solution set `H̄`. Its domain groups are
subgroups of the groups `K x` (the embeddings `κ x`), and it is the translate of `J` by an
assignment `g`: the solutions of `J` are the assignments `g * κ y` for the solutions `y` of the new
instance, and the family consists of the tuples `s` with `g * κ s` in the fixpoint of `J`. Its
quotient groups are subgroups of the groups `K x / Z x`, namely the translates by `g` of the images
of the sets of the fixpoint on the single variables; and its subgroups `Z x` are the given ones. -/
theorem prop_2_5_2_normalization (p : ℕ) [Fact p.Prime] (J : Instance) (hJ : J.IsCoset)
    (r k : ℕ) (hr : J.Arity r) (hr1 : 1 ≤ r) (hrk : r ≤ k) (hacc : J.Accepts k)
    (Z : ∀ x, Subgroup (J.K x)) [∀ x, (Z x).Normal] [∀ x, Fintype (J.K x ⧸ Z x)]
    [∀ x, DecidableEq (J.K x ⧸ Z x)]
    (hZcomm : ∀ x, ∀ a ∈ Z x, ∀ b ∈ Z x, a * b = b * a) (hZp : ∀ x, ∀ a ∈ Z x, a ^ p = 1)
    (hlift : ∀ T : Finset J.X, T.card ≤ r →
      J.mapLocal (fun x => QuotientGroup.mk' (Z x)) T '' J.cohFixpoint k T =
        (J.quotInst (fun x => J.K x ⧸ Z x) (fun x => QuotientGroup.mk' (Z x))
            (J.cohFixpoint k) r).proj T ''
          (J.quotInst (fun x => J.K x ⧸ Z x) (fun x => QuotientGroup.mk' (Z x))
            (J.cohFixpoint k) r).Sol) :
    ∃ (D : ShiftedForm p) (_ : ∀ x, Fintype (D.Q x)) (_ : ∀ x, DecidableEq (D.Q x))
      (S : D.J.Family) (e : D.J.X ≃ J.X) (κ : ∀ x, D.J.K x →* J.K (e x)) (g : J.Assignment),
      D.J.Arity r ∧ D.J.IsCohFamily k S ∧
      (∀ U : Finset D.J.X, U.card ≤ k → D.J.cohFixpoint k U = S U) ∧ (S ∅).Nonempty ∧
      (∀ c, D.J.rel c = S (D.J.scope c)) ∧
      (∀ U : Finset D.J.X, U.card ≤ r → ∃ c, D.J.scope c = U) ∧
      (D.J.quotInst D.Q D.π S r).Sol = (D.Hbar : Set (∀ x, D.Q x)) ∧
      (D.J.Sol.Nonempty ↔ J.Sol.Nonempty) ∧
      (∀ y ∈ D.J.Sol, ∃ z ∈ J.Sol, ∀ x, z (e x) = g (e x) * κ x (y x)) ∧
      (∀ z ∈ J.Sol, ∃ y ∈ D.J.Sol, ∀ x, z (e x) = g (e x) * κ x (y x)) ∧
      (∀ U : Finset D.J.X, U.card ≤ k → ∀ s : D.J.Local U, s ∈ S U ↔
        ∃ t ∈ J.cohFixpoint k (U.map e.toEmbedding),
          ∀ x : U, t ⟨e x, Finset.mem_map_of_mem e.toEmbedding x.2⟩ = g (e x) * κ x (s x)) ∧
      ∀ x : D.J.X, Function.Injective (κ x) ∧ ∃ f : D.Q x →* J.K (e x) ⧸ Z (e x),
        Function.Injective f ∧
        (∀ y, QuotientGroup.mk' (Z (e x)) (κ x y) = f (D.π x y)) ∧
        ((κ x).comp (D.ι x)).range = Z (e x) ∧
        ∀ q : J.K (e x) ⧸ Z (e x),
          q ∈ f.range ↔ ∃ t ∈ J.cohFixpoint k {e x},
            QuotientGroup.mk' (Z (e x)) (t ⟨e x, Finset.mem_singleton_self (e x)⟩) =
              QuotientGroup.mk' (Z (e x)) (g (e x)) * q :=
  sorry

/-- Proposition 2.5(3), composition-factor locality, for an instance in standard shifted form and a
model `V` of `V_cok`. Let `W₁ / W₂` be a simple section of `V` (a composition factor `L`). Then
`L` is isomorphic to a section of `Z x` for some variable `x`; for every such `x` the elements of
`H̄` with trivial coordinate at `x` act trivially on `L`; and `O_p (H̄ / K_L) = 1`, where `K_L` is
the kernel of the action of `H̄` on `L`. -/
theorem prop_2_5_3 (p : ℕ) [Fact p.Prime] (D : ShiftedForm p) (V : Type) [AddCommGroup V]
    [Module (ZMod p) V] [DistribMulAction D.Hbar V] (M : D.CokModel V)
    (W₁ W₂ : Submodule (ZMod p) V)
    (hW₁ : ∀ (h : D.Hbar), ∀ w ∈ W₁, h • w ∈ W₁) (hW₂ : ∀ (h : D.Hbar), ∀ w ∈ W₂, h • w ∈ W₂)
    (hle : W₂ ≤ W₁) (hne : W₂ ≠ W₁)
    (hsimple : ∀ W : Submodule (ZMod p) V, (∀ (h : D.Hbar), ∀ w ∈ W, h • w ∈ W) →
      W₂ ≤ W → W ≤ W₁ → W = W₂ ∨ W = W₁) :
    (∃ x, D.InSupport W₁ W₂ x) ∧
    (∀ x, D.InSupport W₁ W₂ x →
      ∀ h : D.Hbar, (h : ∀ x, D.Q x) x = 1 → ∀ w ∈ W₁, h • w - w ∈ W₂) ∧
    (∀ (N : Subgroup D.Hbar) [N.Normal],
      (N : Set D.Hbar) = {h | ∀ w ∈ W₁, h • w - w ∈ W₂} → pCore p (D.Hbar ⧸ N) = ⊥) :=
  sorry

/-- Lemma 3.1, Hall simultaneous alignment. For finite solvable groups `L x` with a Sylow
`p`-subgroup `Q x` and a Hall `p'`-subgroup `R x` each, every subgroup `H` of the product has a
conjugate `g H g⁻¹ = P R'` with `P` inside the product of the `Q x`, `R'` inside the product of the
`R x`, `P` a Sylow `p`-subgroup and `R'` a Hall `p'`-subgroup of `g H g⁻¹`; and `P` is the
intersection of `g H g⁻¹` with the product of the `Q x`. -/
theorem lem_3_1 (p : ℕ) [Fact p.Prime] {X : Type} [Finite X] (L : X → Type) [∀ x, Group (L x)]
    [∀ x, Finite (L x)] [∀ x, Group.IsSolvable (L x)] (Q R : ∀ x, Subgroup (L x))
    (hQ : ∀ x, IsSylowIn p (Q x) ⊤) (hR : ∀ x, IsHallPrimeIn p (R x) ⊤)
    (H : Subgroup (∀ x, L x)) :
    ∃ (g : ∀ x, L x) (P R' : Subgroup (∀ x, L x)),
      (P : Set (∀ x, L x)) * (R' : Set (∀ x, L x)) =
        (H.map (MulAut.conj g).toMonoidHom : Set (∀ x, L x)) ∧
      P ≤ Subgroup.pi Set.univ Q ∧ R' ≤ Subgroup.pi Set.univ R ∧
      IsSylowIn p P (H.map (MulAut.conj g).toMonoidHom) ∧
      IsHallPrimeIn p R' (H.map (MulAut.conj g).toMonoidHom) ∧
      H.map (MulAut.conj g).toMonoidHom ⊓ Subgroup.pi Set.univ Q = P :=
  sorry

/-- Proposition 3.2, central lifting. Let `G` be a finite family of finite solvable groups, closed
under subgroups, whose coset instances of every arity are solved by `Coh_k` for some `k`. Let `Γ` be
a finite solvable group with a central subgroup `Z` of exponent `p` such that `Γ / Z` belongs to the
family. Then for every arity some `Coh_k` solves the coset instances over the family together with
`Γ`. -/
theorem prop_3_2 {ι : Type} [Finite ι] (G : ι → Type) [∀ i, Group (G i)] [∀ i, Finite (G i)]
    [∀ i, Group.IsSolvable (G i)] (hsub : ∀ (i : ι) (H : Subgroup (G i)), ∃ j, Nonempty (H ≃* G j))
    (hsolve : ∀ r' : ℕ, 1 ≤ r' → ∃ k₀ : ℕ, CohSolves (familyClass G) r' k₀)
    (p : ℕ) [Fact p.Prime] (Γ : Type) [Group Γ] [Finite Γ] [Group.IsSolvable Γ] (Z : Subgroup Γ)
    [Z.Normal] (hZc : Z ≤ Subgroup.center Γ) (hZp : ∀ z ∈ Z, z ^ p = 1)
    (hΓ : ∃ i, Nonempty (Γ ⧸ Z ≃* G i)) (r : ℕ) (hr : 1 ≤ r) :
    ∃ k : ℕ, CohSolves (fun (K : Type) [Group K] => familyClass G K ∨ Nonempty (K ≃* Γ)) r k :=
  sorry

/-- Lemma 3.3 as printed, in one statement: for chosen Sylow `p`-subgroups of the groups of a finite
family of finite solvable groups there is a width `k_NS`, the one of the expectation clause of
Theorem 2.4(1) for these `p`-groups, such that for every width `k₀` at which `Coh` solves the coset
instances of arity `r` over the family, every `k` with `k − 1 ≥ max (k₀ + r) k_NS` and the non-empty
`Coh_k` fixpoint: if `W` is a maximal proper submodule of `V_cok` preserved by `H̄`, `x₁` a variable
in the support of `V_cok / W`, and `Φ` maps the elements of `H̄` with trivial coordinate at `x₁`
into `W`, then `c*` lies in `W`. -/
theorem lem_3_3_fixpoint (p : ℕ) [Fact p.Prime] {ι : Type} [Finite ι] (G : ι → Type)
    [∀ i, Group (G i)] [∀ i, Finite (G i)] [∀ i, Group.IsSolvable (G i)] (r : ℕ) (hr : 1 ≤ r)
    (P : ∀ i, Sylow p (G i)) :
    ∃ kNS : ℕ,
      (∀ J : Instance, J.IsCoset →
        J.Over (familyClass fun i => ((P i : Subgroup (G i)))) → J.Arity r → J.Sol.Nonempty →
        ∀ (E : Type) [Fintype E] (T : E → Finset J.X) (f : ∀ e, J.Local (T e) → ZMod p),
          (∀ e, (T e).card ≤ r) → (∀ y ∈ J.Sol, ∑ e, f e (J.proj (T e) y) = 0) →
          ∀ (S : J.Family) (w : J.Weights), J.IsConsistentFamily kNS S → J.IsAffineSol kNS S w →
            ∑ e, ∑ t : J.Local (T e), (w (T e) t : ZMod p) * f e t = 0) ∧
      ∀ k₀ : ℕ, CohSolves (familyClass G) r k₀ → ∀ k : ℕ, max (k₀ + r) kNS + 1 ≤ k →
      ∀ (D : ShiftedForm p) [∀ x, Fintype (D.Q x)] [∀ x, DecidableEq (D.Q x)],
        D.J.IsCoset → D.J.Arity r → (∀ x, familyClass G (D.Q x)) → D.J.Accepts k →
        (∀ c, D.J.rel c = D.J.cohFixpoint k (D.J.scope c)) →
        (D.J.quotInst D.Q D.π (D.J.cohFixpoint k) r).Sol = (D.Hbar : Set (∀ x, D.Q x)) →
        ∀ (V : Type) [AddCommGroup V] [Module (ZMod p) V] [DistribMulAction D.Hbar V]
          (M : D.CokModel V) (Φ : D.Hbar → V), D.IsCocycleOf M Φ →
        ∀ (W : Submodule (ZMod p) V), (∀ (h : D.Hbar), ∀ w ∈ W, h • w ∈ W) → W ≠ ⊤ →
          (∀ W' : Submodule (ZMod p) V, (∀ (h : D.Hbar), ∀ w ∈ W', h • w ∈ W') →
            W ≤ W' → W' = W ∨ W' = ⊤) →
        ∀ x₁ : D.J.X, D.InSupport ⊤ W x₁ →
          (∀ h : D.Hbar, (h : ∀ x, D.Q x) x₁ = 1 → Φ h ∈ W) →
          D.cstar M ∈ W :=
  sorry

section Lemma34
variable {H V : Type} [Group H] [Finite H] (p : ℕ) [Fact p.Prime] [AddCommGroup V]
  [Module (ZMod p) V] [DistribMulAction H V] [SMulCommClass H (ZMod p) V] [Finite V]

/-- Lemma 3.4(1): `Φ (K_r) = U*_r` as sets. -/
theorem lem_3_4_1 (Φ : H → V) (hΦ : groupCohomology.IsCocycle₁ Φ) (r : ℕ) :
    Φ '' actionKernelMod H (kernelChain Φ r) = kernelChain Φ (r + 1) :=
  sorry

/-- Lemma 3.4(2): `U*_r` is a submodule of `V` that the action of `H` preserves, and it contains
`U*_{r-1}`. -/
theorem lem_3_4_2 (Φ : H → V) (hΦ : groupCohomology.IsCocycle₁ Φ) (r : ℕ) :
    (∃ U : Submodule (ZMod p) V, (U : Set V) = kernelChain Φ (r + 1) ∧
      ∀ (g : H), ∀ u ∈ U, g • u ∈ U) ∧
    kernelChain Φ r ⊆ kernelChain Φ (r + 1) :=
  sorry

/-- Lemma 3.4(3), in terms of `H` and `V`: the chain stabilizes at some `r₀`. With `U* = U*_{r₀}`
and `K* = K_{r₀+1}`: `K*` is a normal subgroup, `U*` is a submodule preserved by `H`,
`Φ (K*) = U*` lies in the image of `Φ`, the value of `Φ` modulo `U*` depends only on the coset of
`K*`, and an element of `H` that acts trivially on `V / U*` lies in `K*`. -/
theorem lem_3_4_3 (Φ : H → V) (hΦ : groupCohomology.IsCocycle₁ Φ) :
    ∃ (r₀ : ℕ) (N : Subgroup H) (U : Submodule (ZMod p) V),
      kernelChain Φ (r₀ + 2) = kernelChain Φ (r₀ + 1) ∧
      (U : Set V) = kernelChain Φ (r₀ + 1) ∧
      (N : Set H) = actionKernelMod H (kernelChain Φ (r₀ + 1)) ∧
      N.Normal ∧
      (∀ (g : H), ∀ u ∈ U, g • u ∈ U) ∧
      Φ '' (N : Set H) = (U : Set V) ∧
      (U : Set V) ⊆ Set.range Φ ∧
      (∀ (g : H), ∀ n ∈ N, Φ (g * n) - Φ g ∈ U) ∧
      (∀ g : H, (∀ v : V, g • v - v ∈ U) → g ∈ N) :=
  sorry
end Lemma34

section Lemma35
variable (p : ℕ) [Fact p.Prime] {A : Type} [Group A] [Finite A] [Group.IsSolvable A] [Nontrivial A]
  {T : Type} [Fintype T] (B : T → Type) [∀ j, Group (B j)]

/-- Lemma 3.5(1): let `A` be a non-trivial finite solvable group with `O_p(A) = 1` and let `Q` be a
subdirect product of groups `B j`, each isomorphic to `A`. Then `O_{p'}(Q)` projects non-trivially
to every factor. -/
theorem lem_3_5_1 (hA : pCore p A = ⊥) (e : ∀ j, B j ≃* A) (Q : Subgroup (∀ j, B j))
    (hQ : ∀ j, Function.Surjective (fun q : Q => (q : ∀ j, B j) j)) (j : T) :
    ∃ n ∈ pPrimeCore p Q, (n : ∀ j, B j) j ≠ 1 :=
  sorry

/-- Lemma 3.5(2): in the situation of (1), let every `L j` be a finite, faithful, irreducible module
of `B j` over the field with `p` elements, and let `Q` act on the direct sum of the `L j`
coordinatewise through its projections. Then every 1-cocycle of `Q` in this module is a
1-coboundary. -/
theorem lem_3_5_2 (hA : pCore p A = ⊥) (e : ∀ j, B j ≃* A) (Q : Subgroup (∀ j, B j))
    (hQ : ∀ j, Function.Surjective (fun q : Q => (q : ∀ j, B j) j))
    (L : T → Type) [∀ j, AddCommGroup (L j)] [∀ j, Module (ZMod p) (L j)]
    [∀ j, DistribMulAction (B j) (L j)] [∀ j, SMulCommClass (B j) (ZMod p) (L j)]
    [∀ j, Finite (L j)]
    (hfaithful : ∀ j, ∀ b : B j, (∀ v : L j, b • v = v) → b = 1)
    (hirreducible : ∀ j, Nontrivial (L j) ∧ ∀ U : Submodule (ZMod p) (L j),
      (∀ (b : B j), ∀ u ∈ U, b • u ∈ U) → U = ⊥ ∨ U = ⊤)
    (Φ : Q → ∀ j, L j) (hΦ : groupCohomology.IsCocycle₁ Φ) :
    groupCohomology.IsCoboundary₁ Φ :=
  sorry
end Lemma35

/-- Theorem 3.6. For every finite family of finite solvable groups and every arity `r ≥ 1` there is
a width `k ≥ r` such that, for every coset instance of arity at most `r` over the family,
cohomological `k`-consistency accepts the instance if and only if the instance has a solution. -/
theorem thm_3_6 {ι : Type} [Finite ι] (G : ι → Type) [∀ i, Group (G i)] [∀ i, Finite (G i)]
    [∀ i, Group.IsSolvable (G i)] (r : ℕ) (hr : 1 ≤ r) :
    ∃ k : ℕ, r ≤ k ∧ ∀ J : Instance, J.IsCoset → J.Over (familyClass G) → J.Arity r →
      (J.Accepts k ↔ J.Sol.Nonempty) :=
  sorry

end CosetCSP
