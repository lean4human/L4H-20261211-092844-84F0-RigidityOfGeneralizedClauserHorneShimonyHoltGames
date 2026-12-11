import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
  let tensor {rowA colA rowB colB : Type} (a : Matrix rowA colA ℂ)
      (b : Matrix rowB colB ℂ) : Matrix (rowA × rowB) (colA × colB) ℂ :=
    fun i j => a i.1 j.1 * b i.2 j.2
  let act {ι κ : Type} [Fintype κ] (a : Matrix ι κ ℂ) (v : κ → ℂ) : ι → ℂ :=
    fun i => Finset.sum Finset.univ (fun j => a i j * v j)
  let normSquared {ι : Type} [Fintype ι] (v : ι → ℂ) : ℝ :=
    Finset.sum Finset.univ (fun i => Complex.normSq (v i))
  let angle : ℝ := Real.pi / (2 * (n : ℝ))
  let z : ℂ := Complex.exp ((angle : ℂ) * Complex.I)
  let rootOfUnity : ℂ := z ^ (4 : ℕ)
  let normalization : ℝ := Real.sqrt (2 * (n : ℝ) + 2 / Real.sin angle)
  let shift : Matrix (Fin n) (Fin n) ℂ :=
    fun i j => if i.val = (j.val + 1) % n then 1 else 0
  let signAtZero : Matrix (Fin n) (Fin n) ℂ :=
    fun i j => if i = j then (if i.val = 0 then -1 else 1) else 0
  let idealAlice (question : Fin 2) : Matrix (Fin n) (Fin n) ℂ :=
    if question = 0 then shift else (z ^ (2 : ℕ)) • (signAtZero * shift)
  let idealBob (question : Fin 2) : Matrix (Fin n) (Fin n) ℂ :=
    if question = 0 then shift else (z ^ (2 : ℕ)) • (signAtZero * shift.conjTranspose)
  let idealState (ij : Fin n × Fin n) : ℂ :=
    if ij.2.val = (n - ij.1.val) % n then
      (1 - z ^ (n + 2 * ij.1.val + 1)) / (normalization : ℂ)
    else 0
  let admissible (dA dB : ℕ) (alice : Fin 2 → Matrix (Fin dA) (Fin dA) ℂ)
      (bob : Fin 2 → Matrix (Fin dB) (Fin dB) ℂ) (state : Fin dA × Fin dB → ℂ) : Prop :=
    normSquared state = 1 ∧
    (∀ i, (alice i).conjTranspose * alice i = 1 ∧ alice i ^ n = 1) ∧
    (∀ j, (bob j).conjTranspose * bob j = 1 ∧ bob j ^ n = 1)
  let win (dA dB : ℕ) (alice : Fin 2 → Matrix (Fin dA) (Fin dA) ℂ)
      (bob : Fin 2 → Matrix (Fin dB) (Fin dB) ℂ) (state : Fin dA × Fin dB → ℂ) : ℝ :=
    let bias : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ :=
      Finset.sum (Finset.range n) (fun k =>
        if k = 0 then 0 else
          tensor (alice 0 ^ k) ((bob 0).conjTranspose ^ k) +
          tensor (alice 0 ^ k) (bob 1 ^ k) +
          tensor (alice 1 ^ k) ((bob 0).conjTranspose ^ k) +
          ((star rootOfUnity) ^ k) • tensor (alice 1 ^ k) (bob 1 ^ k))
    let acted := act bias state
    let expectation : ℂ := Finset.sum Finset.univ (fun i => star (state i) * acted i)
    1 / (n : ℝ) + expectation.re / (4 * (n : ℝ))
  let idealScore := win n n idealAlice idealBob idealState
  admissible n n idealAlice idealBob idealState ∧
  (∀ (dA dB : ℕ) (alice : Fin 2 → Matrix (Fin dA) (Fin dA) ℂ)
      (bob : Fin 2 → Matrix (Fin dB) (Fin dB) ℂ) (state : Fin dA × Fin dB → ℂ),
    admissible dA dB alice bob state → win dA dB alice bob state ≤ idealScore) ∧
  ∃ (epsilonMax : ℝ) (delta : ℝ → ℝ),
    0 ≤ epsilonMax ∧ ContinuousOn delta (Set.Ici (0 : ℝ)) ∧ delta 0 = 0 ∧
    (∀ x : ℝ, 0 ≤ x → 0 ≤ delta x) ∧
    ∀ (epsilon : ℝ), 0 ≤ epsilon → epsilon ≤ epsilonMax →
    ∀ (dA dB : ℕ) (alice : Fin 2 → Matrix (Fin dA) (Fin dA) ℂ)
      (bob : Fin 2 → Matrix (Fin dB) (Fin dB) ℂ) (state : Fin dA × Fin dB → ℂ),
      admissible dA dB alice bob state →
      idealScore - epsilon ≤ win dA dB alice bob state →
      ∃ (kA kB : ℕ)
        (vA : Matrix (Fin n × Fin kA) (Fin dA) ℂ)
        (vB : Matrix (Fin n × Fin kB) (Fin dB) ℂ)
        (junk : Fin kA × Fin kB → ℂ),
        vA.conjTranspose * vA = 1 ∧ vB.conjTranspose * vB = 1 ∧ normSquared junk = 1 ∧
        let embed := act (tensor vA vB)
        let withJunk (w : Fin n × Fin n → ℂ)
            (ij : (Fin n × Fin kA) × (Fin n × Fin kB)) : ℂ :=
          w (ij.1.1, ij.2.1) * junk (ij.1.2, ij.2.2)
        let withinError (u v : (Fin n × Fin kA) × (Fin n × Fin kB) → ℂ) : Prop :=
          normSquared (fun i => u i - v i) ≤ delta epsilon ^ (2 : ℕ)
        withinError (embed state) (withJunk idealState) ∧
        (∀ i : Fin 2,
          withinError (embed (act (tensor (alice i) (1 : Matrix (Fin dB) (Fin dB) ℂ)) state))
            (withJunk (act (tensor (idealAlice i) (1 : Matrix (Fin n) (Fin n) ℂ)) idealState))) ∧
        (∀ j : Fin 2,
          withinError (embed (act (tensor (1 : Matrix (Fin dA) (Fin dA) ℂ) (bob j)) state))
            (withJunk (act (tensor (1 : Matrix (Fin n) (Fin n) ℂ) (idealBob j)) idealState)))
