import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdvocatesAct1961
import IndiaLaw.Corpus.A.AdvocatesWelfareFundAct2001
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.AdvocatesWelfareFundAct2001
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdvocatesAct1961.index, IndiaLaw.Corpus.A.AdvocatesWelfareFundAct2001.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"advocates-welfare-fund-act-2001", "38", ""⟩, ⟨"advocates-welfare-fund-act-2001", "32", "(2)"⟩, "sub-section (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"advocates-welfare-fund-act-2001", "2", "(a)"⟩, ⟨"advocates-act-1961", "17", ""⟩, "section 17 of the Advocates Act, 1961"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "2", "(c)"⟩, ⟨"advocates-act-1961", "26A", ""⟩, "section 26A of the Advocates Act, 1961"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "4", "(5)"⟩, ⟨"advocates-welfare-fund-act-2001", "4", "(3)(f)"⟩, "clause (e) or clause (f) of sub-section (3)"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "5", "(2)"⟩, ⟨"advocates-welfare-fund-act-2001", "5", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "5", "(2)"⟩, ⟨"advocates-welfare-fund-act-2001", "5", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "6", "(2)"⟩, ⟨"advocates-welfare-fund-act-2001", "4", "(3)(f)"⟩, "clause (f) of sub-section (3) of section 4"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "9", ""⟩, ⟨"advocates-welfare-fund-act-2001", "4", "(3)(f)"⟩, "clauses (e) and (f) of sub-section (3) of that section"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "15", ""⟩, ⟨"advocates-act-1961", "24", ""⟩, "clause (f) of section 24 of the Advocates Act, 1961"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "18", "(12)"⟩, ⟨"advocates-act-1961", "26A", ""⟩, "section 26A of the Advocates Act, 1961"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "28", ""⟩, ⟨"advocates-welfare-fund-act-2001", "24", "(b)"⟩, "clause (a) or clause (b) or clause (c) of section 24"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "28", ""⟩, ⟨"advocates-welfare-fund-act-2001", "24", "(c)"⟩, "clause (a) or clause (b) or clause (c) of section 24"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "35", "(2)(h)"⟩, ⟨"advocates-welfare-fund-act-2001", "24", "(b)"⟩, "clause (b) of section 24"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "35", "(2)(i)"⟩, ⟨"advocates-welfare-fund-act-2001", "24", "(f)"⟩, "clause (f) of section 24"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "36", "(2)(h)"⟩, ⟨"advocates-welfare-fund-act-2001", "24", "(b)"⟩, "clause (b) of section 24"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "36", "(2)(i)"⟩, ⟨"advocates-welfare-fund-act-2001", "24", "(f)"⟩, "clause (f) of section 24"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "38", ""⟩, ⟨"advocates-act-1961", "6", ""⟩, "sub-section (2) of section 6"⟩,
  ⟨⟨"advocates-welfare-fund-act-2001", "38", ""⟩, ⟨"advocates-act-1961", "7", ""⟩, "clause (a) of sub-section (2) of section 7 of the Advocates Act, 1961"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 6 := by decide +kernel

end IndiaLaw.Corpus.R.AdvocatesWelfareFundAct2001
