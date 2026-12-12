import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (baseRate : Fin n × Fin n → ℝ)
        (inputOne inputTwo output : Fin n × Fin n),
      let reverse (edge : Fin n × Fin n) : Fin n × Fin n := (edge.2, edge.1)
      (∀ edge, 0 ≤ baseRate edge) →
      inputOne.1 ≠ inputOne.2 →
      inputTwo.1 ≠ inputTwo.2 →
      inputOne ≠ inputTwo →
      inputOne ≠ reverse inputTwo →
      baseRate inputOne = 0 →
      baseRate (reverse inputOne) = 0 →
      baseRate inputTwo = 0 →
      baseRate (reverse inputTwo) = 0 →
      (∀ x y, Relation.ReflTransGen (fun a b => 0 < baseRate (a, b)) x y) →
      output.1 ≠ output.2 →
      0 < baseRate output →
      0 < baseRate (reverse output) →
      ∃ offset slopeOne slopeTwo : ℝ,
        ∀ (forwardOne backwardOne forwardTwo backwardTwo : ℝ),
          0 < forwardOne → 0 < backwardOne → 0 < forwardTwo → 0 < backwardTwo →
          let rate (edge : Fin n × Fin n) : ℝ :=
            if edge = inputOne then forwardOne
            else if edge = reverse inputOne then backwardOne
            else if edge = inputTwo then forwardTwo
            else if edge = reverse inputTwo then backwardTwo
            else baseRate edge
          let treeWeight (root : Fin n) : ℝ :=
            Finset.sum
              (Finset.univ.filter (fun parent : Fin n → Fin n =>
                parent root = root ∧
                (∀ vertex, vertex ≠ root → 0 < rate (vertex, parent vertex)) ∧
                ∀ vertex, ∃ steps : ℕ, parent^[steps] vertex = root))
              (fun parent => Finset.prod (Finset.univ.erase root)
                (fun vertex => rate (vertex, parent vertex)))
          let probability (vertex : Fin n) : ℝ :=
            treeWeight vertex / Finset.sum Finset.univ treeWeight
          let current (edge : Fin n × Fin n) : ℝ :=
            rate edge * probability edge.1 - rate (reverse edge) * probability edge.2
          current output = offset + slopeOne * current inputOne + slopeTwo * current inputTwo
