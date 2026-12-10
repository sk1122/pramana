import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985
import IndiaLaw.Corpus.A.PensionFundRegulatoryAndDevelopmentAuthorityAct2013
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.PensionFundRegulatoryAndDevelopmentAuthorityAct2013
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985.index, IndiaLaw.Corpus.A.PensionFundRegulatoryAndDevelopmentAuthorityAct2013.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "50A", "(2)(a)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "5", "(3)"⟩, "sub-section (3) of section 5"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "50A", "(2)(b)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "5", "(4)"⟩, "sub-section (4) of section 5"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "2", "(1)(u)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "41", ""⟩, "sub-section (1) of section 41"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "6", "(2)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "6", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "6", "(2)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "6", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "12", "(2)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "12", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "15", ""⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "14", ""⟩, "section 14"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "29", ""⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "41", ""⟩, "sub-section (1) of section 41"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "50A", "(2)(c)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "14", ""⟩, "clause (p) of sub-section (2) of section 14"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "50A", "(2)(d)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "14", ""⟩, "clause (v) of sub-section (3) of section 14"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "52", "(2)(d)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "14", ""⟩, "clause (f) of sub-section (2) of section 14"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "52", "(2)(e)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "14", ""⟩, "clause (n) of sub-section (2) of section 14"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "52", "(2)(i)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "20", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 20"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "52", "(2)(m)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "52", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "52", "(2)(t)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "41", ""⟩, "sub-section (3) of section 41"⟩,
  ⟨⟨"pension-fund-regulatory-and-development-authority-act-2013", "56", "(d)(v)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "56", "(7)"⟩, "clause 7"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 8 := by decide +kernel

end IndiaLaw.Corpus.R.PensionFundRegulatoryAndDevelopmentAuthorityAct2013
