import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianRedCrossSocietyAct1920

namespace IndiaLaw.Corpus.R.IndianRedCrossSocietyAct1920
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianRedCrossSocietyAct1920.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-red-cross-society-act-1920", "9", "(1)"⟩, ⟨"indian-red-cross-society-act-1920", "7", "(a)"⟩, "clause (a) of section 7"⟩,
  ⟨⟨"indian-red-cross-society-act-1920", "9", "(1)"⟩, ⟨"indian-red-cross-society-act-1920", "7", "(b)"⟩, "clause (b) of section 7"⟩,
  ⟨⟨"indian-red-cross-society-act-1920", "9", "(3)"⟩, ⟨"indian-red-cross-society-act-1920", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-red-cross-society-act-1920", "9", "(4)"⟩, ⟨"indian-red-cross-society-act-1920", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-red-cross-society-act-1920", "9", "(4)"⟩, ⟨"indian-red-cross-society-act-1920", "8", "(1)"⟩, "sub-section (1) of that section"⟩,
  ⟨⟨"indian-red-cross-society-act-1920", "12", ""⟩, ⟨"indian-red-cross-society-act-1920", "7", "(b)"⟩, "clause (b) of section 7"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianRedCrossSocietyAct1920
