import Lower
namespace DSPLower
open MCM MCMResidues Q15Upper

/-! A shared certificate for pairs whose two targets both need more than
two gates. Author dIHlHIb. AI-generated, no human review. -/

def diffMod (m x y : Nat) := (x + (m - y%m))%m
def sums (m x y : Nat) := [(x+y)%m,diffMod m x y,diffMod m y x]

-- Solve each of the three orientations for the output, undoing a
-- shift of the output with the complementary power in the cycle.
def outputs (p m x y : Nat) := (List.range p).flatMap fun k =>
  ((sums m x y).map fun z => (2^(p-k)*z)%m) ++
    sums m x (2^k*y) ++ sums m y (2^k*x)

-- H is a cover of the first-gate labels. F flags the forbidden residues.
def clean (F : Nat → Bool) (xs : List Nat) := xs.all fun x => !F x

def screen (p m : Nat) (H : List Nat) (F : Nat → Bool) :=
  let u := 1%m
  !F u && (outputs p m u u).all (fun h => decide (h ∈ H)) &&
    H.all (fun h => !F h && clean F (outputs p m u h) && clean F (outputs p m h h))

def ScreenSpec : Prop :=
  ∀ p m H F, 0 < m → 2^p%m = 1%m → screen p m H F = true →
  ∀ x y, x ≠ y → F x = true → F y = true → ¬ fitsMod p m [x,y] 3

def PairSpec : Prop :=
  ∀ p H F, 1 < p → screen p (2^p-1) H F = true →
  ∀ e : Entry, accepts e = true → e.gates.length = 4 →
  ∀ x y, e.targets = [x,y] →
  let m := 2^p-1
  x%m ≠ y%m → F (x%m) = true → F (y%m) = true → optimal e

variable {p m x y t : Nat}

private theorem minus_mod (hm : 0 < m) (e : x%m = (y+t)%m) :
    t%m = diffMod m x y := by
  have hy := Nat.mod_lt y hm
  unfold diffMod
  rw [← Nat.mod_add_mod x m,e,Nat.mod_add_mod,Nat.add_comm y t,
    ← Nat.mod_add_mod (t+y) m,← Nat.add_mod_mod t y m,Nat.mod_add_mod,Nat.add_assoc,
    Nat.add_sub_of_le (Nat.le_of_lt hy),Nat.add_mod_right]

private theorem firstForm (hm : 0 < m) (s : (x+y)%m = t%m ∨
    x%m = (y+t)%m ∨ y%m = (x+t)%m) : t%m ∈ sums m x y := by
  simp only [sums,List.mem_cons,List.not_mem_nil,or_false]
  rcases s with a|b|c
  · exact .inl a.symm
  · exact .inr (.inl (minus_mod hm b))
  · exact .inr (.inr (minus_mod hm c))

private theorem secondForm (hm : 0 < m) (ht : t < m)
    (s : (x+t)%m = y%m ∨ x%m = (t+y)%m ∨ t%m = (x+y)%m) : t ∈ sums m x y := by
  have he : t%m ∈ sums m x y := by
    apply firstForm hm
    rcases s with a|b|c
    · exact .inr (.inr a.symm)
    · exact .inr (.inl (by rwa [Nat.add_comm t y] at b))
    · exact .inl c.symm
  rwa [Nat.mod_eq_of_lt ht] at he

theorem covered (hm : 0 < m) (cyc : 2^p%m = 1%m) (ht : t < m)
    (g : gateMod p m x y t) : t ∈ outputs p m x y := by
  unfold outputs
  apply List.mem_flatMap.mpr
  rcases g with ⟨k,hk,h⟩|⟨k,hk,h⟩|⟨k,hk,h⟩
  · refine ⟨k,List.mem_range.mpr hk,List.mem_append.mpr (.inl
      (List.mem_append.mpr (.inl (List.mem_map.mpr ⟨_,firstForm hm h,?_⟩))))⟩
    rw [Nat.mul_mod_mod,← Nat.mul_assoc,← Nat.pow_add,
      Nat.sub_add_cancel (Nat.le_of_lt hk),← Nat.mod_mul_mod,cyc,Nat.mod_mul_mod,
      Nat.one_mul,Nat.mod_eq_of_lt ht]
  · exact ⟨k,List.mem_range.mpr hk,List.mem_append.mpr
      (.inl (List.mem_append.mpr (.inr (secondForm hm ht h))))⟩
  · exact ⟨k,List.mem_range.mpr hk,List.mem_append.mpr (.inr (secondForm hm ht h))⟩

private theorem swapGate (h : gateMod p m x y t) : gateMod p m y x t := by
  rcases h with ⟨k,hk,g⟩|g|g
  · exact .inl ⟨k,hk,by rw [Nat.add_comm y x]; exact g.imp_right Or.symm⟩
  · exact .inr (.inr g)
  · exact .inr (.inl g)

theorem screen_spec : ScreenSpec := by
  intro p m H F hm cyc ok x y ne fx fy
  simp only [screen,Bool.and_eq_true,List.all_eq_true,decide_eq_true_eq,
    Bool.not_eq_true'] at ok
  obtain ⟨⟨source,first⟩,second⟩ := ok
  have early (xs : List Nat) (v : validMod p m xs) (l : xs.length ≤ 2) :
      ∀ t ∈ (1%m)::xs, F t = false := by
    have get {h} (vh : validMod p m [h]) : h ∈ H := by
      obtain ⟨_,lt,a,ha,b,hb,g⟩ := vh
      simp only [List.mem_singleton] at ha hb
      subst a; subst b
      exact first _ (covered hm cyc lt g)
    intro t ht
    rcases List.mem_cons.mp ht with rfl|mem
    · exact source
    match xs with
    | [] => contradiction
    | [h] =>
      rw [List.mem_singleton.mp mem]
      exact (second h (get v)).1.1
    | [u,h] =>
      obtain ⟨prev,lt,a,ha,b,hb,g⟩ := v
      obtain ⟨⟨fh,ch⟩,hh⟩ := second _ (get prev)
      simp only [List.mem_cons,List.not_mem_nil,or_false] at mem ha hb
      rcases mem with rfl|rfl
      · have run {a b} (c : clean F (outputs p m a b) = true)
            (gate : gateMod p m a b t) : F t = false :=
          by simpa using List.all_eq_true.mp c _ (covered hm cyc lt gate)
        rcases ha with rfl|rfl <;> rcases hb with rfl|rfl
        · exact (second _ (first _ (covered hm cyc lt g))).1.1
        · exact run ch g
        · exact run ch (swapGate g)
        · exact run hh g
      · exact fh
    | _::_::_::_ => simp at l
  rintro ⟨xs,len,v,cov⟩
  have mx := cov x (by simp)
  have my := cov y (by simp)
  cases xs with
  | nil => have h := early [] v (by decide) _ mx; rw [fx] at h; contradiction
  | cons u xs =>
    have tail := early xs v.1 (by simpa using len)
    have forced (a : Nat) (ma : a ∈ (1%m)::u::xs) (fa : F a = true) : a = u := by
      rcases List.mem_cons.mp ma with rfl|m
      · rw [source] at fa; contradiction
      rcases List.mem_cons.mp m with eq|m'
      · exact eq
      · rw [tail _ (List.mem_cons_of_mem _ m')] at fa; contradiction
    exact ne ((forced x mx fx).trans (forced y my fy).symm)

theorem pair_spec : PairSpec := by
  intro p H F hp cert e yes len x y ts m ne fx fy
  have big : 2^2 ≤ 2^p := Nat.pow_le_pow_right (by decide) hp
  have hm : 0 < m := by unfold m; omega
  have cyc : 2^p%m = 1%m := by
    rw [show 2^p = 1+m by unfold m; omega,Nat.add_mod_right]
  have no := screen_spec p m H F hm cyc cert _ _ ne fx fy
  refine ⟨sound e yes,?_⟩
  intro k fit
  rw [len]
  apply Classical.byContradiction
  intro lt
  rw [ts] at fit
  obtain ⟨xs,l,v,c⟩ := fit
  exact mersenne_exclusion (T := [x,y]) (budget := 3) hp no ⟨xs,by omega,v,c⟩

#print axioms screen_spec
#print axioms pair_spec
end DSPLower
