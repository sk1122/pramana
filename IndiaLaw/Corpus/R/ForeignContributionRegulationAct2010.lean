import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.ForeignContributionRegulationAct2010
import IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.ForeignContributionRegulationAct2010
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.ForeignContributionRegulationAct2010.index, IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"foreign-contribution-regulation-act-2010", "25", ""⟩, ⟨"foreign-contribution-regulation-act-2010", "2", "(1)(h)(i)"⟩, "sub-clause (i) of clause (h) of sub-section (1) of section 2"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "31", "(1)(a)"⟩, ⟨"foreign-contribution-regulation-act-2010", "29", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 29"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "48", "(2)(a)"⟩, ⟨"foreign-contribution-regulation-act-2010", "2", "(1)(h)(i)"⟩, "sub-clause (i) of clause (h) of sub-section (1) of section 2"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "48", "(2)(c)"⟩, ⟨"foreign-contribution-regulation-act-2010", "4", "(d)"⟩, "clause (d) of section 4"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "48", "(2)(w)"⟩, ⟨"foreign-contribution-regulation-act-2010", "29", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 29"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "54", "(2)(d)"⟩, ⟨"foreign-contribution-regulation-act-2010", "10", "(a)"⟩, "clause (a) of section 10"⟩,
  ⟨⟨"foreign-contribution-regulation-act-2010", "54", "(2)(e)"⟩, ⟨"foreign-contribution-regulation-act-2010", "10", "(b)"⟩, "clause (b) of section 10"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ForeignContributionRegulationAct2010
