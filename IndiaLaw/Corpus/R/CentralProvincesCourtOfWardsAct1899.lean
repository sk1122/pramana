import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralProvincesCourtOfWardsAct1899

namespace IndiaLaw.Corpus.R.CentralProvincesCourtOfWardsAct1899
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralProvincesCourtOfWardsAct1899.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"central-provinces-court-of-wards-act-1899", "12", "(2)"⟩, ⟨"central-provinces-court-of-wards-act-1899", "16", "(2)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"central-provinces-court-of-wards-act-1899", "26", ""⟩, ⟨"central-provinces-court-of-wards-act-1899", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-provinces-court-of-wards-act-1899", "34", "(2)"⟩, ⟨"central-provinces-court-of-wards-act-1899", "34", "(1)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-provinces-court-of-wards-act-1899", "5", "(2)"⟩, ⟨"central-provinces-court-of-wards-act-1899", "5", "(c)"⟩, "clause (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralProvincesCourtOfWardsAct1899
