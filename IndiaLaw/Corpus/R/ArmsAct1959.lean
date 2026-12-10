import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmsAct1959
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.ArmsAct1959
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmsAct1959.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"arms-act-1959", "25", "(2)(i)"⟩, ⟨"customs-act-1962", "18", ""⟩, "section 18"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)(j)"⟩, ⟨"customs-act-1962", "4", ""⟩, "section 3 or section 4"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"arms-act-1959", "2", "(2)"⟩, ⟨"arms-act-1959", "21", ""⟩, "sub-section (1) of section 21"⟩,
  ⟨⟨"arms-act-1959", "2", "(4)"⟩, ⟨"arms-act-1959", "2", "(5)"⟩, "sub-sections (2) to (6)"⟩,
  ⟨⟨"arms-act-1959", "2", "(4)"⟩, ⟨"arms-act-1959", "2", "(6)"⟩, "sub-sections (2) to (6)"⟩,
  ⟨⟨"arms-act-1959", "2", "(4)"⟩, ⟨"arms-act-1959", "21", ""⟩, "section 21"⟩,
  ⟨⟨"arms-act-1959", "5", "(2)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"arms-act-1959", "5", "(2)"⟩, ⟨"arms-act-1959", "4", ""⟩, "section 4"⟩,
  ⟨⟨"arms-act-1959", "10", "(3)(a)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"arms-act-1959", "10", "(3)(b)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"arms-act-1959", "10", "(3)(b)"⟩, ⟨"arms-act-1959", "4", ""⟩, "section 4, section 5, section 6, section 10 or section 12"⟩,
  ⟨⟨"arms-act-1959", "10", "(3)(b)"⟩, ⟨"arms-act-1959", "6", ""⟩, "section 4, section 5, section 6, section 10 or section 12"⟩,
  ⟨⟨"arms-act-1959", "10", "(3)(b)"⟩, ⟨"arms-act-1959", "12", ""⟩, "section 4, section 5, section 6, section 10 or section 12"⟩,
  ⟨⟨"arms-act-1959", "10", "(1)"⟩, ⟨"arms-act-1959", "13", ""⟩, "section 13"⟩,
  ⟨⟨"arms-act-1959", "10", "(1)(a)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3, section 4 or section 5"⟩,
  ⟨⟨"arms-act-1959", "10", "(1)(a)"⟩, ⟨"arms-act-1959", "4", ""⟩, "section 3, section 4 or section 5"⟩,
  ⟨⟨"arms-act-1959", "10", "(1)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"arms-act-1959", "10", "(1)"⟩, ⟨"arms-act-1959", "9", ""⟩, "sub-clauses (ii) and (iii) of clause (a) of sub-section (1) of section 9"⟩,
  ⟨⟨"arms-act-1959", "10", "(3)"⟩, ⟨"arms-act-1959", "13", ""⟩, "sections 13 and 14"⟩,
  ⟨⟨"arms-act-1959", "10", "(3)"⟩, ⟨"arms-act-1959", "14", ""⟩, "sections 13 and 14"⟩,
  ⟨⟨"arms-act-1959", "10", "(1)"⟩, ⟨"arms-act-1959", "4", ""⟩, "section 4"⟩,
  ⟨⟨"arms-act-1959", "22", "(1)(b)"⟩, ⟨"arms-act-1959", "21", ""⟩, "section 21"⟩,
  ⟨⟨"arms-act-1959", "25", "(a)"⟩, ⟨"arms-act-1959", "6", ""⟩, "section 6"⟩,
  ⟨⟨"arms-act-1959", "25", "(a)"⟩, ⟨"arms-act-1959", "11", ""⟩, "section 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(1A)"⟩, ⟨"arms-act-1959", "7", ""⟩, "section 7"⟩,
  ⟨⟨"arms-act-1959", "25", "(1AB)"⟩, ⟨"arms-act-1959", "7", ""⟩, "section 7"⟩,
  ⟨⟨"arms-act-1959", "25", "(1AAA)"⟩, ⟨"arms-act-1959", "24A", ""⟩, "section 24A"⟩,
  ⟨⟨"arms-act-1959", "25", "(1AAA)"⟩, ⟨"arms-act-1959", "24B", ""⟩, "section 24B"⟩,
  ⟨⟨"arms-act-1959", "25", "(1B)(a)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"arms-act-1959", "25", "(1B)(a)"⟩, ⟨"arms-act-1959", "4", ""⟩, "section 4"⟩,
  ⟨⟨"arms-act-1959", "25", "(1B)(a)"⟩, ⟨"arms-act-1959", "8", ""⟩, "sub-section (2) of section 8"⟩,
  ⟨⟨"arms-act-1959", "25", "(1B)(a)"⟩, ⟨"arms-act-1959", "9", ""⟩, "sub-clause (ii) or sub-clause (iii) of clause (a) of sub-section (1) of section 9"⟩,
  ⟨⟨"arms-act-1959", "25", "(1B)(a)"⟩, ⟨"arms-act-1959", "12", ""⟩, "section 12"⟩,
  ⟨⟨"arms-act-1959", "25", "(1B)(a)"⟩, ⟨"arms-act-1959", "21", ""⟩, "sub-section (1) of section 21"⟩,
  ⟨⟨"arms-act-1959", "25", "(1C)"⟩, ⟨"arms-act-1959", "24A", ""⟩, "section 24A or section 24B"⟩,
  ⟨⟨"arms-act-1959", "25", "(1C)"⟩, ⟨"arms-act-1959", "24B", ""⟩, "section 24A or section 24B"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)"⟩, ⟨"arms-act-1959", "9", ""⟩, "sub-clause (i) of clause (a) of sub-section (1) of section 9"⟩,
  ⟨⟨"arms-act-1959", "25", "(3)(i)"⟩, ⟨"arms-act-1959", "5", "(2)/proviso(b)"⟩, "clause (b) of the proviso to sub-section (2) of section 5"⟩,
  ⟨⟨"arms-act-1959", "25", "(4)"⟩, ⟨"arms-act-1959", "17", ""⟩, "sub-section (1) of section 17"⟩,
  ⟨⟨"arms-act-1959", "25", "(5)"⟩, ⟨"arms-act-1959", "19", ""⟩, "section 19"⟩,
  ⟨⟨"arms-act-1959", "25", "(7)(i)"⟩, ⟨"arms-act-1959", "6", ""⟩, "section 6"⟩,
  ⟨⟨"arms-act-1959", "25", "(7)(i)"⟩, ⟨"arms-act-1959", "11", ""⟩, "section 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(8)"⟩, ⟨"arms-act-1959", "3", ""⟩, "sections 3, 5, 6, 7 and 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(8)"⟩, ⟨"arms-act-1959", "6", ""⟩, "sections 3, 5, 6, 7 and 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(8)"⟩, ⟨"arms-act-1959", "7", ""⟩, "sections 3, 5, 6, 7 and 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(8)"⟩, ⟨"arms-act-1959", "11", ""⟩, "sections 3, 5, 6, 7 and 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(1)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3, 4, 10 or 12"⟩,
  ⟨⟨"arms-act-1959", "25", "(1)"⟩, ⟨"arms-act-1959", "4", ""⟩, "section 3, 4, 10 or 12"⟩,
  ⟨⟨"arms-act-1959", "25", "(1)"⟩, ⟨"arms-act-1959", "12", ""⟩, "section 3, 4, 10 or 12"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)"⟩, ⟨"arms-act-1959", "6", ""⟩, "section 5, 6, 7 or 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)"⟩, ⟨"arms-act-1959", "7", ""⟩, "section 5, 6, 7 or 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)"⟩, ⟨"arms-act-1959", "11", ""⟩, "section 5, 6, 7 or 11"⟩,
  ⟨⟨"arms-act-1959", "25", "(3)"⟩, ⟨"arms-act-1959", "7", ""⟩, "section 7"⟩,
  ⟨⟨"arms-act-1959", "25", "(3)"⟩, ⟨"arms-act-1959", "6", ""⟩, "section 6"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)(b)(i)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)(j)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"arms-act-1959", "25", "(2)(l)"⟩, ⟨"arms-act-1959", "21", ""⟩, "sub-section (1) of section 21"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 52 := by decide +kernel

end IndiaLaw.Corpus.R.ArmsAct1959
