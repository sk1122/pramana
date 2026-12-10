import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MaulanaAzadNationalUrduUniversityAct1996

namespace IndiaLaw.Corpus.R.MaulanaAzadNationalUrduUniversityAct1996
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MaulanaAzadNationalUrduUniversityAct1996.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(6)(i)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(iii)"⟩, "sub-clause (iii)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(4)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(7)(i)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MaulanaAzadNationalUrduUniversityAct1996
