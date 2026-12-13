import Rainbow.Certificate96
import Rainbow.Geometry96

/-! Every reciprocal increment with denominator at least four is realized
by one fixed connected graph of degeneracy exactly two. -/

open Finset Filter
namespace Rainbow.Spectrum
open Profile Ranks

noncomputable def depth (d : ℕ) := (d-1)/2
noncomputable def orderBase (d : ℕ) := if d%2=0 then 3 else 2
noncomputable def model (d : ℕ) := exampleGraph (orderBase d) (depth d)
noncomputable def points (d : ℕ) := (model d).vertices
def edges (d : ℕ) := (model d).Edge line
noncomputable def threshold (d k : ℕ) := start (points d) (edges d) k
noncomputable def rate (d : ℕ) : ℝ := 1+1/(d:ℝ)

variable {q r d e k : ℕ}

lemma example_card (q r : ℕ) : (exampleGraph q r).vertices.card = q + (2*q)*(2*r) := by
  let A := (range q).image base
  let B := range (2*q) ×ˢ ((range (2*r+1)).erase 0)
  have eq : (exampleGraph q r).vertices = A ∪ B := by
    ext ⟨i,x⟩
    constructor
    · intro h
      rcases member h with ⟨rfl,u⟩|⟨p,u,b⟩
      · exact mem_union_left _ (mem_image_of_mem base (mem_range.mpr u))
      exact mem_union_right _ (mem_product.mpr ⟨mem_range.mpr u,
        mem_erase.mpr ⟨p,mem_range.mpr (Nat.lt_succ_of_le b)⟩⟩)
    intro h
    rcases mem_union.mp h with a|b
    · exact mem_union_left _ a
    obtain ⟨u,v⟩ := mem_product.mp b
    obtain ⟨p,t⟩ := mem_erase.mp v
    simpa only [atArm,if_neg p] using arm_in (P:=exampleGraph q r)
      (a:=i) (mem_range.mp u) (x:=x) (Nat.le_of_lt_succ (mem_range.mp t))
  have dis : Disjoint A B := by
    apply disjoint_left.mpr
    intro x h k
    obtain ⟨i,_,rfl⟩ := mem_image.mp h
    exact (mem_erase.mp (mem_product.mp k).2).1 rfl
  have inj : Function.Injective base := fun _ _ h => congrArg Prod.fst h
  rw [eq,card_union_of_disjoint dis,show A.card=q by unfold A;rw [card_image_of_injective _ inj,card_range]]
  simp [B,card_erase_of_mem]

theorem geometry (hd : 4 ≤ d) :
    (∀ x, ¬ edges d x x) ∧ (∀ x y, edges d x y → edges d y x) ∧
    Graph.Connected (edges d) (points d) ∧ Two (points d) (edges d) ∧
    (points d).card = orderBase d + (2*orderBase d)*(2*depth d) := by
  have ne : 1 ≤ (model d).q := by change 1 ≤ orderBase d;unfold orderBase;split <;> decide
  exact ⟨(model d).loop line_loop,(model d).symm line_sym,(model d).connected ne,
    Profile.two ne (show 1 ≤ depth d by unfold depth;omega) (example_full (orderBase d) (depth d)),example_card (orderBase d) (depth d)⟩

theorem six : (points 6).card = 27 ∧
    Graph.Connected (edges 6) (points 6) ∧ Two (points 6) (edges 6) ∧
    EvenLaw (points 6) (edges 6) 2 :=
  ⟨(geometry (by decide : 4 ≤ 6)).2.2.2.2,(geometry (by decide : 4 ≤ 6)).2.2.1,
    (geometry (by decide : 4 ≤ 6)).2.2.2.1,
    Profile.even (by decide : 1 ≤ 2) line_sym line_loop (line_tree 3)
      (example_bounded 3 2) (example_full 3 2) line_many⟩

theorem least (hd : 4 ≤ d) (hk : 1 ≤ k) : Start (points d) (edges d) k (threshold d k) := by
  suffices ∃ N, Start (points d) (edges d) k N by
    obtain ⟨N,p⟩ := this
    unfold threshold
    rw [p.eq]
    exact p
  by_cases par : d%2=0
  · have h : 1 ≤ depth d := by unfold depth;omega
    obtain ⟨N,p,_⟩ := even_upper h line_loop (example_full 3 _) line_many hk
    exact ⟨N,by simpa only [points,edges,model,orderBase,if_pos par] using p⟩
  have h : 2 ≤ depth d := by unfold depth;omega
  have t := (example_full 2 (depth d)) 0 (by change 0 < 2;decide)
  obtain ⟨N,p,_⟩ := PruneRank.upper h ((exampleGraph 2 (depth d)).loop line_loop)
    (odd_conflict h t) hk
  refine ⟨N,?_⟩
  simp only [points,edges,model,orderBase,if_neg par]
  exact p

theorem bounds (hd : 4 ≤ d) :
    ∃ D : ℕ, 0 < D ∧ ∀ᶠ k : ℕ in atTop,
      (k:ℝ)^rate d/D < threshold d k ∧
      (threshold d k:ℝ) ≤ (16*(depth d:ℝ)+19)*(k:ℝ)^rate d := by
  by_cases par : d%2=0
  · have h : 1 ≤ depth d := by unfold depth;omega
    obtain ⟨D,p,ev⟩ := Profile.even h line_sym line_loop (line_tree 3)
      (example_bounded 3 _) (example_full 3 (depth d)) line_many
    have eq : (d:ℝ) = 2*(depth d:ℝ)+2 := by exact_mod_cast (show d = 2*depth d+2 by unfold depth;omega)
    refine ⟨D,p,?_⟩
    filter_upwards [ev] with k z
    obtain ⟨N,l,lo,hi⟩ := z
    simp only [threshold,points,edges,model,orderBase,if_pos par,l.eq,rate,eq]
    exact ⟨lo,hi⟩
  have h : 2 ≤ depth d := by unfold depth;omega
  obtain ⟨D,p,ev⟩ := Profile.odd h line_loop (example_bounded 2 _)
    ((example_full 2 _) 0 (by change 0 < 2;decide)) line_few
  have eq : (d:ℝ) = 2*(depth d:ℝ)+1 := by exact_mod_cast (show d = 2*depth d+1 by unfold depth;omega)
  refine ⟨D,p,?_⟩
  filter_upwards [ev] with k z
  obtain ⟨N,l,lo,hi⟩ := z
  simp only [threshold,points,edges,model,orderBase,if_neg par,l.eq,rate,eq]
  exact ⟨lo,hi.trans (mul_le_mul_of_nonneg_right (by linarith) (by positivity))⟩

theorem fixed (hd : 4 ≤ d) :
    (∀ k, 1 ≤ k → IsLeast {N | Graph.Universal (points d) (edges d) k N} (threshold d k)) ∧
    Graph.Connected (edges d) (points d) ∧ Two (points d) (edges d) ∧
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ K : ℕ, ∀ k ≥ K,
      c*(k:ℝ)^(1+1/(d:ℝ)) ≤ threshold d k ∧
      (threshold d k:ℝ) ≤ C*(k:ℝ)^(1+1/(d:ℝ)) := by
  obtain ⟨D,p,ev⟩ := bounds hd
  obtain ⟨K,h⟩ := eventually_atTop.1 ev
  have a := geometry hd
  refine ⟨fun _ hk => least hd hk,a.2.2.1,a.2.2.2.1,(D:ℝ)⁻¹,
    16*(depth d:ℝ)+19,by positivity,by positivity,K,?_⟩
  intro k hk
  rw [inv_mul_eq_div]
  exact ⟨(h k hk).1.le,(h k hk).2⟩

theorem seven_sixths :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∃ K : ℕ, ∀ k ≥ K,
      c*(k:ℝ)^((7:ℝ)/6) ≤ threshold 6 k ∧ (threshold 6 k:ℝ) ≤ C*(k:ℝ)^((7:ℝ)/6) := by
  have a := (fixed (by decide : 4 ≤ 6)).2.2.2
  rw [show (1:ℝ)+1/↑(6:ℕ) = 7/6 by norm_num] at a
  exact a

theorem separation (hd : 4 ≤ d) (de : d < e) :
    Tendsto (fun k => (threshold e k:ℝ)/threshold d k) atTop (nhds 0) := by
  obtain ⟨D,p,a⟩ := bounds hd
  obtain ⟨_,_,b⟩ := bounds (hd.trans de.le)
  have lt : rate e < rate d := by
    unfold rate
    apply add_lt_add_left
    exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast de)
  let C := (16*(depth e:ℝ)+19)*D
  have g : Tendsto (fun k : ℕ => (k:ℝ)^(rate d-rate e)) atTop atTop :=
    (tendsto_rpow_atTop (sub_pos.mpr lt)).comp tendsto_natCast_atTop_atTop
  have t : Tendsto (fun k : ℕ => C/(k:ℝ)^(rate d-rate e)) atTop (nhds 0) :=
    tendsto_const_nhds.div_atTop g
  apply squeeze_zero' _ _ t
  · exact Eventually.of_forall fun k => by positivity
  filter_upwards [a,b,eventually_ge_atTop 1] with k l u hk
  have kp : 0 < (k:ℝ) := by positivity
  have pos : 0 < (threshold d k:ℝ) := lt_trans (by positivity) l.1
  rw [div_le_div_iff₀ pos (by positivity)]
  apply le_trans (mul_le_mul_of_nonneg_right u.2 (by positivity))
  rw [mul_assoc,← Real.rpow_add kp,add_sub_cancel]
  unfold C
  have lo := (div_lt_iff₀ (by positivity : (0:ℝ)<D)).mp l.1
  rw [mul_assoc,mul_comm (D:ℝ)]
  exact mul_le_mul_of_nonneg_left lo.le (by positivity)

end Rainbow.Spectrum
