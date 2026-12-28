import ModularTransfer
import R06Graph
import Q15Upper

/-! Kernel-replayable DSP lower bounds. Author dIHlHIb.
AI-generated, no human review. -/
namespace DSPLower
open MCM MCMResidues Q15Upper

def orient (p m x y z : Nat) : Bool :=
  (List.range p).any fun k =>
    let w := 2^k*z
    (x+y)%m == w%m || x%m == (y+w)%m || y%m == (x+w)%m

def nextGate (p m : Nat) (live : List Nat) (t : Nat) : Bool :=
  decide (t < m) && ((1%m)::live).any fun a => ((1%m)::live).any fun b =>
    orient p m a b t || orient p m a t b || orient p m b t a

def missing (m : Nat) (T live : List Nat) := T.filter (fun x => x ∉ (1%m)::live)

-- If every remaining slot must produce a different target, branch only on them.
def choices (m fuel : Nat) (todo : List Nat) :=
  if todo.length = fuel ∧ todo.Nodup then todo else List.range m

def search (p m : Nat) (T : List Nat) : Nat → List Nat → Bool
  | 0, live => (missing m T live).isEmpty
  | k+1, live =>
    let todo := missing m T live
    todo.isEmpty || (choices m (k+1) todo).any fun t =>
      nextGate p m live t && search p m T k (t::live)

def SearchSpec : Prop := ∀ p m T k, search p m T k [] = true ↔ fitsMod p m T k

-- Zero helper certificates may also be checked over the integers. Outside
-- the granted set G, no target can be the first gate to leave 1::G.
def blocked (T G : List Nat) : Bool :=
  !(T.all fun t => decide (t ∈ G)) &&
    T.all (fun t => decide (t ∈ G) || !(makes G t))

inductive Proof
  | count
  | cut (G : List Nat)
  | modSearch (period : Nat)

def lower (T : List Nat) (cost : Nat) (cert : Proof) : Bool :=
  match cert with
  | .count => decide (T.Nodup ∧ 1 ∉ T ∧ cost ≤ T.length)
  | .cut G => decide (T.Nodup ∧ 1 ∉ T ∧ cost = T.length+1) && blocked T G
  | .modSearch p =>
    let m := 2^p-1
    decide (1 < p) && !(search p m (T.map (·%m)) (cost-1) [])

def optimal (e : Entry) : Prop :=
  Fits unbounded e.targets e.gates.length ∧
  ∀ k, Fits unbounded e.targets k → e.gates.length ≤ k

def check (e : Entry) (c : Proof) := accepts e && lower e.targets e.gates.length c
def CheckerSpec : Prop := ∀ e c, check e c = true → optimal e

variable {p m k t : Nat} {T live xs G : List Nat}

theorem orient_iff (x y z : Nat) : orient p m x y z = true ↔ orientedMod p m x y z := by
  simp only [orient, List.any_eq_true, List.mem_range, Bool.or_eq_true,
    beq_iff_eq, orientedMod, or_assoc]

theorem gate_iff (h : validMod p m live) :
    nextGate p m live t = true ↔ validMod p m (t::live) := by
  simp only [nextGate, validMod, h, true_and, List.any_eq_true, Bool.and_eq_true,
    Bool.or_eq_true, decide_eq_true_eq, orient_iff, gateMod, or_assoc]

theorem suffix_valid (h : validMod p m (xs ++ live)) : validMod p m live := by
  induction xs with
  | nil => exact h
  | cons _ _ ih => exact ih h.1

theorem done_iff : (missing m T live).isEmpty = true ↔ T ⊆ (1%m)::live := by
  rw [List.isEmpty_iff, List.eq_nil_iff_forall_not_mem]
  simp only [missing, List.mem_filter, decide_eq_true_eq, not_and, Classical.not_not]
  exact ⟨fun h _ => h _, fun h _ => @h _⟩

theorem forced (len : xs.length ≤ k) (mt : t ∈ xs) (lt : t < m)
    (cov : T ⊆ (1%m)::(xs ++ live)) : t ∈ choices m k (missing m T live) := by
  unfold choices
  split
  next h =>
    apply Classical.byContradiction
    intro no
    have small : t::missing m T live ⊆ xs := by
      intro x hx
      rcases List.mem_cons.mp hx with rfl|hm
      · exact mt
      have hh := List.mem_filter.mp hm
      have absent := of_decide_eq_true hh.2
      rcases List.mem_cons.mp (cov hh.1) with e|mem
      · exact (absent (List.mem_cons.mpr (.inl e))).elim
      exact (List.mem_append.mp mem).resolve_right fun h' =>
        absent (List.mem_cons_of_mem _ h')
    have ct := R06Graph.card_le _ _ (List.nodup_cons.mpr ⟨no,h.2⟩) small
    rw [List.length_cons,h.1] at ct
    omega
  next => exact List.mem_range.mpr lt

-- live is a valid prefix in execution order, so new gates go on the left.
theorem complete (xs live : List Nat) (len : xs.length ≤ k)
    (v : validMod p m (xs ++ live)) (cov : T ⊆ (1%m)::(xs ++ live)) :
    search p m T k live = true := by
  induction k generalizing xs live with
  | zero =>
    have hx : xs = [] := List.length_eq_zero_iff.mp (by omega)
    subst xs
    exact done_iff.mpr cov
  | succ k ih =>
    simp only [search, Bool.or_eq_true, List.any_eq_true, Bool.and_eq_true]
    cases he : xs.reverse with
    | nil =>
      have hx : xs = [] := by simpa using congrArg List.reverse he
      subst xs
      exact .inl (done_iff.mpr cov)
    | cons t ys =>
      have hx := List.reverse_eq_cons_iff.mp he
      subst xs
      have ht : t ∈ ys.reverse ++ [t] := by simp
      have eq : (ys.reverse ++ [t]) ++ live = ys.reverse ++ (t::live) := by simp
      rw [eq] at v
      have step : validMod p m (t::live) := suffix_valid v
      refine .inr ⟨t, forced len ht step.2.1 cov, (gate_iff step.1).mpr step, ?_⟩
      rw [eq] at cov
      exact ih ys.reverse _ (by simp at len; simpa using len) v cov

theorem recover (h : validMod p m live) (ok : search p m T k live = true) :
    ∃ xs : List Nat, xs.length ≤ k ∧ validMod p m (xs ++ live) ∧
      T ⊆ (1%m)::(xs ++ live) := by
  induction k generalizing live with
  | zero => exact ⟨[],Nat.le_refl _,h,done_iff.mp ok⟩
  | succ k ih =>
    simp only [search, Bool.or_eq_true, List.any_eq_true, Bool.and_eq_true] at ok
    rcases ok with done|⟨t,_,gate,tail⟩
    · exact ⟨[],Nat.zero_le _,h,done_iff.mp done⟩
    obtain ⟨ys,len,v,cov⟩ := ih ((gate_iff h).mp gate) tail
    refine ⟨ys ++ [t],by simpa using len,?_,?_⟩
    · simpa using v
    · simpa using cov

theorem search_spec : SearchSpec := by
  intro p m T k
  constructor
  · intro h
    obtain ⟨xs,len,v,cov⟩ := recover (by trivial) h
    simp only [List.append_nil] at v cov
    exact ⟨xs,len,v,fun _ ht => cov ht⟩
  · rintro ⟨xs,len,v,cov⟩
    apply complete xs [] len <;> rw [List.append_nil]
    · exact v
    · exact fun {_} => cov _

theorem targets (hn : 1 ∉ T) (cov : ∀ t ∈ T, t ∈ 1::xs) : T ⊆ xs := by
  intro t ht
  exact (List.mem_cons.mp (cov t ht)).resolve_left fun e => hn (e ▸ ht)

theorem cutLower (nd : T.Nodup) (hn : 1 ∉ T) (b : blocked T G = true)
    (fit : Fits unbounded T k) : T.length < k := by
  obtain ⟨xs,len,v,cov⟩ := fit
  have sub := targets hn cov
  apply Classical.byContradiction
  intro small
  have back : xs ⊆ T := by
    intro x hx
    apply Classical.byContradiction
    intro fresh
    have h := R06Graph.card_le (x::T) xs (List.nodup_cons.mpr ⟨fresh,nd⟩)
      (List.cons_subset.mpr ⟨hx,sub⟩)
    rw [List.length_cons] at h
    omega
  obtain ⟨outside,closed⟩ := Bool.and_eq_true_iff.mp b
  have escape : ¬xs ⊆ 1::G := by
    intro hs
    have all : (T.all fun t => decide (t ∈ G)) = true := by
      apply List.all_eq_true.mpr
      intro t ht
      exact decide_eq_true ((List.mem_cons.mp (hs (sub ht))).resolve_left
        fun e => hn (e ▸ ht))
    simp [all] at outside
  obtain ⟨u,hu,ng,mk⟩ := R06Graph.escape v List.mem_cons_self escape
  have pass := (makes_iff G u).mpr mk
  have bad := List.all_eq_true.mp closed u (back hu)
  have hno : u ∉ G := fun h => ng (List.mem_cons_of_mem _ h)
  simp [pass,hno] at bad

theorem lower_sound {cost : Nat} {c : Proof} (h : lower T cost c = true)
    (fit : Fits unbounded T k) : cost ≤ k := by
  cases c with
  | count =>
    simp only [lower,decide_eq_true_eq] at h
    obtain ⟨xs,len,_,cov⟩ := fit
    exact Nat.le_trans h.2.2 (Nat.le_trans (R06Graph.card_le _ _ h.1 (targets h.2.1 cov)) len)
  | cut G =>
    simp only [lower,Bool.and_eq_true,decide_eq_true_eq] at h
    rw [h.1.2.2]
    exact cutLower h.1.1 h.1.2.1 h.2 fit
  | modSearch p =>
    simp only [lower,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at h
    have absent := mersenne_exclusion (T := T) (budget := cost-1) h.1
      (fun f => by have he := (search_spec _ _ _ _).mpr f; rw [h.2] at he; contradiction)
    apply Classical.byContradiction
    intro lt
    obtain ⟨xs,len,v,cov⟩ := fit
    exact absent ⟨xs,by omega,v,cov⟩

theorem checker_spec : CheckerSpec := by
  intro e c h
  obtain ⟨up,lo⟩ := Bool.and_eq_true_iff.mp h
  exact ⟨sound e up,fun _ => lower_sound lo⟩

#print axioms search_spec
#print axioms checker_spec
end DSPLower
