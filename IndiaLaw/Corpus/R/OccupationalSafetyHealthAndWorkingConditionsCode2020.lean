import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ApprenticesAct1961
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.OccupationalSafetyHealthAndWorkingConditionsCode2020
import IndiaLaw.Corpus.A.RailwaysAct1989
import IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.OccupationalSafetyHealthAndWorkingConditionsCode2020
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ApprenticesAct1961.index, IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.OccupationalSafetyHealthAndWorkingConditionsCode2020.index, IndiaLaw.Corpus.A.RailwaysAct1989.index, IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "2", "(1)(w)(i)"⟩, ⟨"small-industries-development-bank-of-india-act-1989", "2", "(i)(ii)"⟩, "clause (i) or clause (ii)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "134", "(2)(v)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "25", "(3)(iv)"⟩, "clause (iv)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "2", "(1)(d)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "2", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "3", "(6)(a)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "3", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "69", "(1)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "38", "(1)(B)"⟩, "clause (B) of sub-section (1) of section 38"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "79", "(1)(b)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "79", "(119)"⟩, "sub-section 119"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(a)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(b)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(c)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(d)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(e)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(f)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(g)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "102", "(1)(h)"⟩, "clauses (a) to (h) of sub-section (1)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "109", "(2)(a)(i)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "109", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "114", "(1)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "103", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 103"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "133", "(2)(l)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "13", "(g)"⟩, "clause (g) of section 13"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "133", "(2)(v)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "33", "(d)"⟩, "clause (d) of section 33"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "133", "(2)(y)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "35", "(1)(xiv)"⟩, "clause (xiv) of sub-section (1) of section 35"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "133", "(2)(za)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "133", "(A)(d)"⟩, "sub-clause (d) of clause (A)"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "133", "(2)(zs)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "57", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 57"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "133", "(2)(zy)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "66", "(4)(vii)"⟩, "clause (vii) of sub-section (4) of section 66"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "134", "(2)(b)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "2", "(1)(iii)"⟩, "clause (iii) of clause (zs) of sub-section (1) of section 2"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "134", "(2)(q)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "25", "(1)/expl1"⟩, "clause (a) of the Explanation to sub-section (1) of section 25"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "134", "(2)(z)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "51", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 51"⟩,
  ⟨⟨"occupational-safety-health-and-working-conditions-code-2020", "135", "(2)(q)"⟩, ⟨"occupational-safety-health-and-working-conditions-code-2020", "85", "(c)(ii)"⟩, "sub-clause (ii) of clause (c) of section 85"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.OccupationalSafetyHealthAndWorkingConditionsCode2020
