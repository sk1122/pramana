import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.SpecialEconomicZonesAct2005
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"special-economic-zones-act-2005", "58", "(1)(c)(i)"⟩, ⟨"special-economic-zones-act-2005", "58", "(9)(d)"⟩, "clauses (a) to (d)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"special-economic-zones-act-2005", "6", "(a)"⟩, ⟨"special-economic-zones-act-2005", "6", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"special-economic-zones-act-2005", "58", "(2)(b)"⟩, ⟨"special-economic-zones-act-2005", "10A", ""⟩, "clause (b) of sub-section (IB) of section 10A"⟩,
  ⟨⟨"special-economic-zones-act-2005", "58", "(3)(a)(i)"⟩, ⟨"special-economic-zones-act-2005", "10A", ""⟩, "sub-section (7B) of section 10A"⟩,
  ⟨⟨"special-economic-zones-act-2005", "58", "(8)"⟩, ⟨"special-economic-zones-act-2005", "10A", ""⟩, "sub-sections (5) and (6) of section 10A"⟩,
  ⟨⟨"special-economic-zones-act-2005", "58", "(1)"⟩, ⟨"special-economic-zones-act-2005", "54G", ""⟩, "section 54G"⟩,
  ⟨⟨"special-economic-zones-act-2005", "58", "(1)(a)"⟩, ⟨"special-economic-zones-act-2005", "58", "(za)"⟩, "clause (za) of the Special Economic Zones Act, 2005"⟩,
  ⟨⟨"special-economic-zones-act-2005", "58", "(2)"⟩, ⟨"special-economic-zones-act-2005", "58", "(1)(d)"⟩, "clauses (a) to (d) of sub-section (1)"⟩,
  ⟨⟨"special-economic-zones-act-2005", "58", "(1D)(a)"⟩, ⟨"special-economic-zones-act-2005", "2C", ""⟩, "section 2C"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 5 := by decide +kernel

end IndiaLaw.Corpus.R.SpecialEconomicZonesAct2005
