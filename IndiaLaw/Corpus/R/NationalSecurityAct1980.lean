import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ChandigarhDisturbedAreasAct1983
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.NationalSecurityAct1980
import IndiaLaw.Corpus.A.PunjabDisturbedAreasAct1983

namespace IndiaLaw.Corpus.R.NationalSecurityAct1980
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ChandigarhDisturbedAreasAct1983.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.NationalSecurityAct1980.index, IndiaLaw.Corpus.A.PunjabDisturbedAreasAct1983.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-security-act-1980", "3", "(2)"⟩, ⟨"national-security-act-1980", "3", "(1)/expl1"⟩, "the Explanation to sub-section (1) of section 3"⟩,
  ⟨⟨"national-security-act-1980", "5", "(a)"⟩, ⟨"national-security-act-1980", "5", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"national-security-act-1980", "14A", "(1)(i)(a)"⟩, ⟨"national-security-act-1980", "3", "(2)/expl1"⟩, "the Explanation to sub-section (2) of section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalSecurityAct1980
