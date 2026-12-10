import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirportsAuthorityOfIndiaAct1994
import IndiaLaw.Corpus.A.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirportsAuthorityOfIndiaAct1994.index, IndiaLaw.Corpus.A.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"airports-economic-regulatory-authority-of-india-act-2008", "49", "(1)(a)"⟩, ⟨"airports-economic-regulatory-authority-of-india-act-2008", "49", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"airports-economic-regulatory-authority-of-india-act-2008", "49", "(3)(a)"⟩, ⟨"airports-economic-regulatory-authority-of-india-act-2008", "49", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"airports-economic-regulatory-authority-of-india-act-2008", "14", "(2)(a)"⟩, ⟨"airports-economic-regulatory-authority-of-india-act-2008", "14", "(b)"⟩, "clauses (b) or (c)"⟩,
  ⟨⟨"airports-economic-regulatory-authority-of-india-act-2008", "14", "(2)(a)"⟩, ⟨"airports-economic-regulatory-authority-of-india-act-2008", "14", "(c)"⟩, "clauses (b) or (c)"⟩,
  ⟨⟨"airports-economic-regulatory-authority-of-india-act-2008", "55", "(2)"⟩, ⟨"airports-economic-regulatory-authority-of-india-act-2008", "55", "(ab)"⟩, "clause (ab)"⟩,
  ⟨⟨"airports-economic-regulatory-authority-of-india-act-2008", "55", "(2)"⟩, ⟨"airports-economic-regulatory-authority-of-india-act-2008", "22A", ""⟩, "Section 22A"⟩,
  ⟨⟨"airports-economic-regulatory-authority-of-india-act-2008", "55", "(2)(ii)"⟩, ⟨"airports-economic-regulatory-authority-of-india-act-2008", "55", "(ee)"⟩, "clause (ee)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.AirportsEconomicRegulatoryAuthorityOfIndiaAct2008
