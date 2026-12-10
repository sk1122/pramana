import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.MinesAndMineralsDevelopmentAndRegulationAct1957

namespace IndiaLaw.Corpus.R.MinesAndMineralsDevelopmentAndRegulationAct1957
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.MinesAndMineralsDevelopmentAndRegulationAct1957.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(1)"⟩, ⟨"companies-act-2013", "5", ""⟩, "section 5"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(k)"⟩, ⟨"companies-act-2013", "6", ""⟩, "section 6"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(s)"⟩, ⟨"companies-act-2013", "8", "(5)"⟩, "sub-section (5) of section 8"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "5", ""⟩, "Sections 5 to 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "6", ""⟩, "Sections 5 to 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "7", ""⟩, "Sections 5 to 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "8", ""⟩, "Sections 5 to 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "9", ""⟩, "Sections 5 to 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "10", ""⟩, "Sections 5 to 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "12", ""⟩, "Sections 5 to 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(c)"⟩, ⟨"companies-act-2013", "13", ""⟩, "Sections 5 to 13"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "4B", ""⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "4B", ""⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "8B", ""⟩, "section 8B"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "4B", "(1)(a)(i)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "17A", ""⟩, "sub-section (1A) or sub-section (2) of section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "10", ""⟩, "section 10"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "8A", ""⟩, "sub-section (4) of section 8A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "6", ""⟩, "sub-section (1) of section 6"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9", ""⟩, "section 9"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(5)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "10A", ""⟩, "sub-section (2) of section 10A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(6)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "10A", ""⟩, "sub-section (2) of section 10A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(5)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "4", ""⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(4)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11B", ""⟩, "sections 10B, 10BA, 11, 11A, 11B or 11D"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(4)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11D", ""⟩, "sections 10B, 10BA, 11, 11A, 11B or 11D"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(4)(b)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(2)(b)(iii)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "5", ""⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(2)(b)(iii)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(c)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "6A", "(2)(b)(iii)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11B", ""⟩, "section 11B"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "10B", "(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "10BA", "(1)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "10BA", "(10)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "7", ""⟩, "section 7"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "10BA", "(14)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11D", ""⟩, "section 10B or section 11 or section 11D"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11", "(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11", "(2)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "5", ""⟩, "clause (a) of sub-section (2) of section 5"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11", "(3)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "5", ""⟩, "clause (a) of sub-section (2) of section 5"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11", "(9)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "7", ""⟩, "section 7"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(ab)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "8B", ""⟩, "sub-section (2) of section 8B"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(jj)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "5", ""⟩, "clause (a) of sub-section (2) of section 5"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqa)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9B", ""⟩, "sub-sections (5) and (6) of section 9B"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqa)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9C", ""⟩, "sub-section (2) of section 9C"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqc)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9C", ""⟩, "sub-section (3) of section 9C"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqd)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9C", ""⟩, "sub-section (4) of section 9C"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqg)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11B", ""⟩, "section 10B, 10BA, 11, 11A, 11B, 11D, and section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqg)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11D", ""⟩, "section 10B, 10BA, 11, 11A, 11B, 11D, and section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqg)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "17A", ""⟩, "section 10B, 10BA, 11, 11A, 11B, 11D, and section 17A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(qqja)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "12A", ""⟩, "sub-section (6) of section 12A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(r)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "8", ""⟩, "sub-section (4) of section 8"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(t)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "8A", ""⟩, "sub-section (7A) of section 8A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(ta)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9D", ""⟩, "sub-section (1) of section 9D"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(u)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "10A", ""⟩, "clause (b) of sub-section (2) of section 10A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(x)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11", "(10)"⟩, "sub-section (10) of section 11"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(xa)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11D", ""⟩, "sub-section (1) of section 11D"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(2)(xb)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "11D", ""⟩, "sub-section (2) of section 11D"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(4)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9B", ""⟩, "sub-section (2) of section 9B"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(4)(b)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9B", ""⟩, "sub-section (3) of section 9B"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "11A", "(4)(b)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "15A", ""⟩, "section 15A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(1A)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "8", ""⟩, "section 8"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(3)(f)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "6", ""⟩, "section 6"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "4", ""⟩, "sub-section (1) or sub-section (1A) of section 4"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(2)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "23C", ""⟩, "section 23C"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(3)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "4", ""⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(5)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "23C", ""⟩, "section 23C"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "22", ""⟩, "section 22"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(2)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "15B", "(1)(f)"⟩, "clause (e) or clause (f) of that sub-section"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25A", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "23C", ""⟩, "section 23C"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(2)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "16", ""⟩, "clause (c) of sub-section (2) of section 16"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(3)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(3)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9", ""⟩, "sub-section (1) of section 9"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(3)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "16", ""⟩, "sub-section (1) of section 16"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(3)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "13", ""⟩, "sections 13 and 18"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(3)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "18", ""⟩, "sections 13 and 18"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(1)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "4", ""⟩, "sub-section (1) or sub-section (1A) of section 4"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(4)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "13", ""⟩, "section 13"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(4)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "4", ""⟩, "sections 4"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(4)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9", ""⟩, "Section 9"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(4)(i)(a)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "9A", ""⟩, "section 9A"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(4)(i)(d)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "3", ""⟩, "clause (ea) of section 3"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(4)(i)(d)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "8", ""⟩, "sections 8"⟩,
  ⟨⟨"mines-and-minerals-development-and-regulation-act-1957", "25D", "(4)(i)"⟩, ⟨"mines-and-minerals-development-and-regulation-act-1957", "3", ""⟩, "sections 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 63 := by decide +kernel

end IndiaLaw.Corpus.R.MinesAndMineralsDevelopmentAndRegulationAct1957
