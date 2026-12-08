-- trureturing-ref: 6a75e45ffa17e072af804ba14016546336421869
import Target
import D5.S3.Combinatorics.Graph.EdgeColouring.IntervalOrder19.Optimum19

/-!
Yu-Chia Lin, arXiv:2612.05310v1, Section 11, printed p. 31 asks which odd
orders attain the Takagi bound. Theorem 1.1 and Lemma 3.6 give W*(19) = 31
(q = 5, and 19 < 3 * 2^3 = 24). Theorem 1.2 gives 30 ≤ M(19) ≤ 31.

Any simple graph of order 19 can be labeled by Fin 19. Each undirected
edge has a unique increasing endpoint pair. A palette is proper when
distinct edges meeting at a vertex have different colors, and covers
every color from 1 through its span globally. The spectrum equivalence
encodes a contiguous half-open integer interval at each vertex.
At isolates it is empty (one may take first = stop), and disconnected
graphs are permitted. A positive span and coverage imply existence of
an edge, as required in the paper.

The TrureTuring team establishes the exact optimum in
IntervalOrder19.exactOptimum19 at the frozen revision above, by a checked
152-edge witness and a universal bound proved by excluding span 32
after truncation. The following equivalence transfers both components
of IsGreatest to the positive-span carrier in the frozen target. Its first
component supplies a 31-color interval coloring on a graph of order 19.
Its second component bounds the span of every such coloring, hence also
each graph's maximum W(G). Since an attaining graph exists, the maximum
of those graph maxima is 31, equal to the evaluated W*(19).
-/

private theorem lin19_attainable_iff (w : ℕ) :
    lin19Attainable w ↔ 0 < w ∧ Nonempty (IntervalColoring.Coloring 19 w) := by
  constructor
  · rintro ⟨hw, edges, color, first, stop, ho, hp, hproper, hcover, hs⟩
    refine ⟨hw, ⟨{
      edges := edges
      color := color
      ordered := ho
      palette := hp
      proper := ?_
      covers := hcover
      first := first
      stop := stop
      spectrum := ?_ }⟩⟩
    · simpa [IntervalColoring.ends] using hproper
    · simpa [IntervalColoring.ends] using hs
  · rintro ⟨hw, ⟨G⟩⟩
    refine ⟨hw, G.edges, G.color, G.first, G.stop, G.ordered,
      G.palette, ?_, G.covers, ?_⟩
    · simpa [IntervalColoring.ends] using G.proper
    · simpa [IntervalColoring.ends] using G.spectrum

theorem wishpool_solution : wishpool_target_prop := by
  have hw : lin19WStar = 31 := by decide
  have h := IntervalOrder19.exactOptimum19
  unfold wishpool_target_prop
  rw [hw]
  constructor
  · exact (lin19_attainable_iff 31).mpr ⟨by decide, h.1⟩
  · intro w hw
    exact h.2 ((lin19_attainable_iff w).mp hw).2
