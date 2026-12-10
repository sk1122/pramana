import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianSuccessionAct1925
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.InformationTechnologyAct2000
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianSuccessionAct1925.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.NegotiableInstrumentsAct1881.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"information-technology-act-2000", "89", "(2)(d)"⟩, ⟨"information-technology-act-2000", "30", "(d)"⟩, "clause (d) of section 30"⟩,
  ⟨⟨"information-technology-act-2000", "94", ""⟩, ⟨"indian-succession-act-1925", "2", "(h)"⟩, "clause (h) of section 2 of the Indian Succession Act, 1925"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InformationTechnologyAct2000
