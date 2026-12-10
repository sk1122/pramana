import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.HajCommitteeAct2002
import IndiaLaw.Corpus.A.PassportsAct1967

namespace IndiaLaw.Corpus.R.HajCommitteeAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.HajCommitteeAct2002.index, IndiaLaw.Corpus.A.PassportsAct1967.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"haj-committee-act-2002", "17", "(3)(a)(i)"⟩, ⟨"haj-committee-act-2002", "17", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"haj-committee-act-2002", "17", "(4)"⟩, ⟨"haj-committee-act-2002", "17", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"haj-committee-act-2002", "17", "(4)"⟩, ⟨"haj-committee-act-2002", "17", "(2)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"haj-committee-act-2002", "23", "(iii)"⟩, ⟨"haj-committee-act-2002", "18", "(1)(vi)"⟩, "clause (vi) of sub-section (1) of section 18"⟩,
  ⟨⟨"haj-committee-act-2002", "44", "(2)(vii)"⟩, ⟨"haj-committee-act-2002", "18", "(1)(vi)"⟩, "clause (vi) of sub-section (1) of section 18"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.HajCommitteeAct2002
