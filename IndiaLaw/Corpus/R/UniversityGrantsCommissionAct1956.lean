import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.UniversityGrantsCommissionAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"university-grants-commission-act-1956", "26", "(2)"⟩, ⟨"university-grants-commission-act-1956", "26", "(1)(a)"⟩, "clause (a) or clause (b) or clause (c) or clause (d)"⟩,
  ⟨⟨"university-grants-commission-act-1956", "26", "(2)"⟩, ⟨"university-grants-commission-act-1956", "26", "(1)(b)"⟩, "clause (a) or clause (b) or clause (c) or clause (d)"⟩,
  ⟨⟨"university-grants-commission-act-1956", "26", "(2)"⟩, ⟨"university-grants-commission-act-1956", "26", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) or clause (d)"⟩,
  ⟨⟨"university-grants-commission-act-1956", "26", "(2)"⟩, ⟨"university-grants-commission-act-1956", "26", "(1)(d)"⟩, "clause (a) or clause (b) or clause (c) or clause (d)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"university-grants-commission-act-1956", "5", "(3)"⟩, ⟨"university-grants-commission-act-1956", "5", "(1)(iii)"⟩, "clause (iii) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.UniversityGrantsCommissionAct1956
