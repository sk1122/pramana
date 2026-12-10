import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MedicalTerminationOfPregnancyAct1971

namespace IndiaLaw.Corpus.R.MedicalTerminationOfPregnancyAct1971
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MedicalTerminationOfPregnancyAct1971.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)(a)(i)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2D)(b)"⟩, "clauses (a) and (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "3", "(3)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "5", "(4)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "4", "(b)"⟩, "clause (b) of section 4"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "6", "(2)(a)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MedicalTerminationOfPregnancyAct1971
