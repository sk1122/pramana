import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ElectricityAct2003
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997
import IndiaLaw.Corpus.A.TelecommunicationsAct2023

namespace IndiaLaw.Corpus.R.TelecommunicationsAct2023
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ElectricityAct2003.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index, IndiaLaw.Corpus.A.TelecommunicationsAct2023.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"telecommunications-act-2023", "11", "(2)"⟩, ⟨"telecommunications-act-2023", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"telecommunications-act-2023", "11", "(4)"⟩, ⟨"telecommunications-act-2023", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"telecommunications-act-2023", "11", "(7)"⟩, ⟨"telecommunications-act-2023", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"telecommunications-act-2023", "32", "(2)"⟩, ⟨"telecommunications-act-2023", "32", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TelecommunicationsAct2023
