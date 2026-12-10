import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalSportsUniversityAct2018

namespace IndiaLaw.Corpus.R.NationalSportsUniversityAct2018
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalSportsUniversityAct2018.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-sports-university-act-2018", "44", "(5)"⟩, ⟨"national-sports-university-act-2018", "44", "(d)"⟩, "sub-clause (d)"⟩,
  ⟨⟨"national-sports-university-act-2018", "44", "(4)"⟩, ⟨"national-sports-university-act-2018", "44", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"national-sports-university-act-2018", "61", "(2)"⟩, ⟨"national-sports-university-act-2018", "61", "(i)"⟩, "sub-clause (i)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalSportsUniversityAct2018
