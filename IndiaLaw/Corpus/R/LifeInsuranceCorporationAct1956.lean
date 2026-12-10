import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956

namespace IndiaLaw.Corpus.R.LifeInsuranceCorporationAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"life-insurance-corporation-act-1956", "51", "(2)(a)"⟩, ⟨"life-insurance-corporation-act-1956", "35", "(3)"⟩, "sub-section (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"life-insurance-corporation-act-1956", "2", "(4)(iv)"⟩, ⟨"life-insurance-corporation-act-1956", "4", "(2)(g)"⟩, "clause (g) of sub-section (2) of section 4"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "4", "(4)"⟩, ⟨"life-insurance-corporation-act-1956", "4", "(2)(g)"⟩, "clause (f) or clause (g) of sub-section (2)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "19", "(1)(iii)"⟩, ⟨"life-insurance-corporation-act-1956", "4", "(2)(g)"⟩, "clauses (e), (f) and (g) of sub-section (2) of section 4"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "19B", "(1)"⟩, ⟨"life-insurance-corporation-act-1956", "19B", "(a)(i)"⟩, "sub-clause (i) of clause (a)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "19B", "(1)"⟩, ⟨"life-insurance-corporation-act-1956", "19B", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "19B", "(2)(i)"⟩, ⟨"life-insurance-corporation-act-1956", "4", "(2)(g)"⟩, "clause (e) or clause (f) or clause (g) of sub-section (2) of section 4"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "28", "(1)(a)"⟩, ⟨"life-insurance-corporation-act-1956", "24", ""⟩, "sub-section (2) of section 24"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "28", "(2)"⟩, ⟨"life-insurance-corporation-act-1956", "28", "(1)(a)(ii)"⟩, "sub-clause (ii) of clause (a) of sub-section (1)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "34", ""⟩, ⟨"life-insurance-corporation-act-1956", "34", "(8)"⟩, "sub-section (8)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "43", "(1)"⟩, ⟨"life-insurance-corporation-act-1956", "2B", ""⟩, "Sections 2, 2B, 3, 18, 26, 33, 38, 39, 41, 45, 46"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "43", "(2)"⟩, ⟨"life-insurance-corporation-act-1956", "2D", ""⟩, "Sections 2D, 10, 11, 13, 14, 15, 20, 21, 22, 23, 25, 27A"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "43", "(2)"⟩, ⟨"life-insurance-corporation-act-1956", "27A", ""⟩, "Sections 2D, 10, 11, 13, 14, 15, 20, 21, 22, 23, 25, 27A"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "48", "(2A)"⟩, ⟨"life-insurance-corporation-act-1956", "48", "(2)(cc)"⟩, "clause (cc) of sub-section (2)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "48", "(2B)"⟩, ⟨"life-insurance-corporation-act-1956", "48", "(2)(cc)"⟩, "clause (cc) of sub-section (2)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "48", "(2C)"⟩, ⟨"life-insurance-corporation-act-1956", "48", "(2)(cc)"⟩, "clause (cc) of sub-section (2)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "48", "(2C)"⟩, ⟨"life-insurance-corporation-act-1956", "48", "(cc)"⟩, "clause (cc)"⟩,
  ⟨⟨"life-insurance-corporation-act-1956", "49", "(2)(r)"⟩, ⟨"life-insurance-corporation-act-1956", "24", ""⟩, "section 24"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 5 := by decide +kernel

end IndiaLaw.Corpus.R.LifeInsuranceCorporationAct1956
