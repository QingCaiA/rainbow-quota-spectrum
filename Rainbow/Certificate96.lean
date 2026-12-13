import Rainbow.Laws96

/-! A finite positive certificate. Embedding into an arm-decorated forest
gives the lower bound even if the input is missing many of its edges. -/
open Finset Filter
namespace Rainbow.Spectrum
open Profile Ranks

variable {W : Type*} {X : Finset W} {H : W → W → Prop} {r : ℕ}

def Certificate (X : Finset W) (H : W → W → Prop) (r : ℕ) :=
  (¬ FewEdges (deepSet X H (r-1)) H) ∧
  ∃ (P : Profile) (G : ℕ → ℕ → Prop), (∀ i j, G i j → G j i) ∧ (∀ i, ¬ G i i) ∧
    Forest (range P.q) G ∧ P.Bounded r ∧
    ∃ f : W → ℕ × ℕ, Set.InjOn f ↑X ∧ (∀ x ∈ X, f x ∈ P.vertices) ∧
      ∀ x ∈ X, ∀ y ∈ X, H x y → P.Edge G (f x) (f y)

theorem certified (hr : 1 ≤ r) (loop : ∀ x, ¬ H x x) (cert : Certificate X H r) :
    EvenLaw X H r := by
  obtain ⟨hit,P,G,s,l,t,b,f,inj,loc,hom⟩ := cert
  obtain ⟨D,p,ev⟩ := even_lower hr s l t b
  refine ⟨D,p,?_⟩
  filter_upwards [ev,eventually_ge_atTop 1] with k z hk
  obtain ⟨n,bnd,e,v,_,all⟩ := z
  obtain ⟨N,u,hi⟩ := upper hr loop hit hk
  have low : n < N := by
    by_contra! ge
    obtain ⟨c,sc,eq,free⟩ := u.1 n ge e v
    obtain ⟨g,gj,col⟩ := all c ⟨sc,eq⟩
    apply free
    refine ⟨g ∘ f,fun _ hx _ hy h => inj hx hy (gj (loc _ hx) (loc _ hy) h),?_⟩
    intro x hx y hy a w hw z hz d same
    rcases col _ (loc _ hx) _ (loc _ hy) (hom _ hx _ hy a)
      _ (loc _ hw) _ (loc _ hz) (hom _ hw _ hz d) same with q|q
    · exact .inl ⟨inj hx hw q.1,inj hy hz q.2⟩
    exact .inr ⟨inj hx hz q.1,inj hy hw q.2⟩
  exact ⟨N,u,bnd.trans_lt (Nat.cast_lt.mpr low),hi⟩

/-- Testing only vertices with two longest arms suffices.
All other vertices may carry shorter arms or none at all. -/
theorem unequal {P : Profile} {G : ℕ → ℕ → Prop} (hr : 1 ≤ r)
    (s : ∀ i j, G i j → G j i) (l : ∀ i, ¬ G i i)
    (tree : Forest (range P.q) G) (short : P.Bounded r)
    (D : Finset ℕ) (sub : D ⊆ range P.q) (t : ∀ i ∈ D, P.Twin r i)
    (two : ¬ FewEdges D G) : EvenLaw P.vertices (P.Edge G) r := by
  apply Profile.forest hr s l tree short
  intro one
  apply two
  have d (i) (hi : i ∈ D) : base i ∈ deepSet P.vertices (P.Edge G) (r-1) :=
    mem_deep.mpr ((t i hi).survive (by omega)).1
  have q (i) (hi : i ∈ D) : i < P.q := mem_range.mp (sub hi)
  intro x hx y hy e u hu v hv g
  have z := one _ (d _ hx) _ (d _ hy) (edge_base (q _ hx) (q _ hy) e)
    _ (d _ hu) _ (d _ hv) (edge_base (q _ hu) (q _ hv) g)
  simpa [base] using z

end Rainbow.Spectrum
