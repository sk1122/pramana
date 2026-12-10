import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MarriedWomenSPropertyAct1874

namespace IndiaLaw.Corpus.R.MarriedWomenSPropertyAct1874
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MarriedWomenSPropertyAct1874.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"married-women-s-property-act-1874", "8", "(i)"⟩, ⟨"married-women-s-property-act-1874", "8", "(a)(i)"⟩, "sub-clause (i) or sub-clause (ii) of clause (a)"⟩,
  ⟨⟨"married-women-s-property-act-1874", "8", "(i)"⟩, ⟨"married-women-s-property-act-1874", "8", "(a)(ii)"⟩, "sub-clause (i) or sub-clause (ii) of clause (a)"⟩,
  ⟨⟨"married-women-s-property-act-1874", "8", "(i)"⟩, ⟨"married-women-s-property-act-1874", "8", "(a)(iii)"⟩, "sub-clause (iii) of clause (a)"⟩,
  ⟨⟨"married-women-s-property-act-1874", "8", "(i)"⟩, ⟨"married-women-s-property-act-1874", "8", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MarriedWomenSPropertyAct1874
