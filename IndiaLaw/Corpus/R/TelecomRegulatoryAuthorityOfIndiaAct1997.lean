import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.IndianTelegraphAct1885
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.TelecomRegulatoryAuthorityOfIndiaAct1997
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.IndianTelegraphAct1885.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "7", "(2)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "7", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "7", "(2)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "7", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "12", "(2)(b)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "12", "(c)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "14G", "(2)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "14G", "(1)(d)"⟩, "clause (d) or clause (e) of that sub-section"⟩,
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "14G", "(2)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "14G", "(1)(e)"⟩, "clause (d) or clause (e) of that sub-section"⟩,
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "23", "(2)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "23", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "35", "(2)(dd)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "16", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 16"⟩,
  ⟨⟨"telecom-regulatory-authority-of-india-act-1997", "35", "(2)(e)"⟩, ⟨"telecom-regulatory-authority-of-india-act-1997", "15", "(1)"⟩, "sub-section (1) of section 15"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TelecomRegulatoryAuthorityOfIndiaAct1997
