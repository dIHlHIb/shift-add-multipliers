import Lower
namespace DSPLower
open Q15Upper
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000
-- Zero-based positions in the public banks. Every gate is replayed here.

def Q15Bank01_3 : Entry := ⟨[101], [⟨3,1,1,.second,.plus,2⟩,⟨5,1,1,.second,.reverseMinus,2⟩,⟨101,3,5,.first,.reverseMinus,5⟩]⟩
theorem Q15Bank01_3_min : optimal Q15Bank01_3 :=
  checker_spec _ (.modSearch 7) (by decide +kernel)
def Q15Bank01_13 : Entry := ⟨[151], [⟨3,1,1,.second,.plus,2⟩,⟨19,1,3,.first,.reverseMinus,4⟩,⟨151,1,19,.second,.plus,3⟩]⟩
theorem Q15Bank01_13_min : optimal Q15Bank01_13 :=
  checker_spec _ (.modSearch 8) (by decide +kernel)
def Q15Bank01_28 : Entry := ⟨[201], [⟨3,1,1,.second,.plus,2⟩,⟨9,1,1,.second,.reverseMinus,3⟩,⟨201,3,9,.first,.reverseMinus,6⟩]⟩
theorem Q15Bank01_28_min : optimal Q15Bank01_28 :=
  checker_spec _ (.modSearch 8) (by decide +kernel)
def SingleLower : List Entry := [Q15Bank01_3, Q15Bank01_13, Q15Bank01_28]
theorem SingleLower_optimal : ∀ e ∈ SingleLower, optimal e := by
  intro e h
  simp only [SingleLower, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl|rfl|rfl
  · exact Q15Bank01_3_min
  · exact Q15Bank01_13_min
  · exact Q15Bank01_28_min
#print axioms SingleLower_optimal
end DSPLower
