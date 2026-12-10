import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957
import IndiaLaw.Corpus.A.IndianStampAct1899
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951

namespace IndiaLaw.Corpus.R.DelhiMunicipalCorporationAct1957
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957.index, IndiaLaw.Corpus.A.IndianStampAct1899.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"delhi-municipal-corporation-act-1957", "9", "(2)(b)"⟩, ⟨"delhi-municipal-corporation-act-1957", "9", "(1)(g)"⟩, "clause (f) or clause (g) of that sub-section"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-municipal-corporation-act-1957", "2", "(1A)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116E", ""⟩, "section 116E"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "2", "(15A)"⟩, ⟨"delhi-municipal-corporation-act-1957", "7", ""⟩, "section 7"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "2", "(15B)"⟩, ⟨"delhi-municipal-corporation-act-1957", "7", ""⟩, "section 7"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "5", "(1)(d)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(6)"⟩, "sub-sections (6) and (8) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "7F", "(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "7F", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "7F", "(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "7F", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "9", "(2)(b)"⟩, ⟨"delhi-municipal-corporation-act-1957", "9", "(f)"⟩, "clause (f) or clause (g) of that sub-section"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "32", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "32", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "32", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "32", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "32", "(b)(i)"⟩, "sub-clause (i) of clause (b)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "32", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(i)"⟩, "sub-clause (i) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "34", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "39", "(3)(d)"⟩, ⟨"delhi-municipal-corporation-act-1957", "39", "(3)(a)(i)"⟩, "sub-clauses (i), (ii) and (iii) of clause (a) of sub-section (3)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "39", "(3)(d)"⟩, ⟨"delhi-municipal-corporation-act-1957", "39", "(3)(a)(ii)"⟩, "sub-clauses (i), (ii) and (iii) of clause (a) of sub-section (3)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "39", "(3)(d)"⟩, ⟨"delhi-municipal-corporation-act-1957", "39", "(3)(a)(iii)"⟩, "sub-clauses (i), (ii) and (iii) of clause (a) of sub-section (3)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "45", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "45", "(1)(i)"⟩, "clause (i) of sub-section (1)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "46", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(i)"⟩, "sub-clause (i) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "50", "(1)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(i)"⟩, "sub-clause (i) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "67", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clause (ii) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "72", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "74", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "75", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "75", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "75", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "76", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "76", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "76", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "78", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "79", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "79", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "79", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "2", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 2 3 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "79", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "2", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 2 3 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "79", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "2", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 2 3 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "80", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "80", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "80", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "81", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "81", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "81", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "85", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "86", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "86", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "88", "(1)(c)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(ii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "88", "(1)(c)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iii)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "88", "(1)(c)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)(iv)"⟩, "sub-clauses (ii), (iii) and (iv) of clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "99", "(1)(f)(i)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(1A)"⟩, "sub-section (1A) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "101", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "101", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "104", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "104", "(c)"⟩, "clause (c), (e) or (f)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "104", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "104", "(e)"⟩, "clause (c), (e) or (f)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "104", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "104", "(f)"⟩, "clause (c), (e) or (f)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "113", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "113", "(2)"⟩, "sub-section (1) sub-section (2)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "114A", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "116E", ""⟩, "sub-section (1) of section 116E"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "114C", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "116E", ""⟩, "sub-section (3) of section 116E"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "116B", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 116A"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "116C", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 116A"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "116C", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116A", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 116A"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "116D", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 116"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "116D", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116D", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "123B", "(7)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116E", ""⟩, "section 116E or section 116F"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "123C", "(3)(i)"⟩, ⟨"delhi-municipal-corporation-act-1957", "116E", ""⟩, "section 116E or section 116F"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "125", "(3)"⟩, ⟨"delhi-municipal-corporation-act-1957", "125", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "150", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "113", "(2)"⟩, "sub-section (2) of section 113"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "150", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "109", "(2)"⟩, "sub-section (2) of section 109"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "151", ""⟩, ⟨"delhi-municipal-corporation-act-1957", "111", "(2)"⟩, "sub-section (2) of section 111"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "152", "(2)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "123", "(3)"⟩, "sub-section (3) of section 123"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "161", "(2)"⟩, ⟨"delhi-municipal-corporation-act-1957", "158", "(7)"⟩, "sub-sections (6) and (7) of section 158"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "170", "(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "126", ""⟩, "section 126"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(3)(i)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(3)(i)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "9", "(1)(i)"⟩, "clause (i) of sub-section (1) of section 9"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(3)(i)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "9", "(2)(ii)"⟩, "clauses (ii) and (iii) of clause (c) of sub-section (2) of that section"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(3)(i)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "9", "(2)(iii)"⟩, "clauses (ii) and (iii) of clause (c) of sub-section (2) of that section"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3A", "(2)"⟩, "sub-section (2) of section 3A"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(1)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(1)"⟩, ⟨"delhi-municipal-corporation-act-1957", "3", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 3"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(3)(b)"⟩, ⟨"delhi-municipal-corporation-act-1957", "209", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(4)"⟩, ⟨"delhi-municipal-corporation-act-1957", "209", "(i)"⟩, "clauses (b), (d) and (i)"⟩,
  ⟨⟨"delhi-municipal-corporation-act-1957", "209", "(2)(a)"⟩, ⟨"delhi-municipal-corporation-act-1957", "178", ""⟩, "section 178"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 9 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiMunicipalCorporationAct1957
