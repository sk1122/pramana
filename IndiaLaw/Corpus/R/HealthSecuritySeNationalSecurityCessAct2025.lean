import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.CentralBoardsOfRevenueAct1963
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.HealthSecuritySeNationalSecurityCessAct2025

namespace IndiaLaw.Corpus.R.HealthSecuritySeNationalSecurityCessAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.CentralBoardsOfRevenueAct1963.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.HealthSecuritySeNationalSecurityCessAct2025.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"health-security-se-national-security-cess-act-2025", "35", "(2)(u)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "24", "(11)"⟩, "sub-section (11)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(b)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(c)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(d)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(e)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(f)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(g)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(h)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "18", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(i)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(1)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(b)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(1)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(1)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(d)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(f)"⟩, "clause (f) or clause (i) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(2)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(i)"⟩, "clause (f) or clause (i) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(6)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(b)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(6)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "19", "(6)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(d)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "23", "(2)(a)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(b)"⟩, "clauses (a) to (f) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "23", "(2)(a)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(c)"⟩, "clauses (a) to (f) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "23", "(2)(a)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(d)"⟩, "clauses (a) to (f) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "23", "(2)(a)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(e)"⟩, "clauses (a) to (f) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "23", "(2)(a)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(f)"⟩, "clauses (a) to (f) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "26", "(1)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(b)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "26", "(1)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(c)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "26", "(1)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "18", "(1)(d)"⟩, "clause (a) or clause (b) or clause (c) or clause (d) of sub-section (1) of section 18"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "28", "(3)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "28", "(2)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "28", "(5)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "28", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "28", "(6)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "28", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"health-security-se-national-security-cess-act-2025", "35", "(2)(x)"⟩, ⟨"health-security-se-national-security-cess-act-2025", "31", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 31"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.HealthSecuritySeNationalSecurityCessAct2025
