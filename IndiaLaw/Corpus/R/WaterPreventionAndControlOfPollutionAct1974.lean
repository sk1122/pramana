import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalGreenTribunalAct2010
import IndiaLaw.Corpus.A.WaterPreventionAndControlOfPollutionAct1974

namespace IndiaLaw.Corpus.R.WaterPreventionAndControlOfPollutionAct1974
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalGreenTribunalAct2010.index, IndiaLaw.Corpus.A.WaterPreventionAndControlOfPollutionAct1974.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(1)(a)(i)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "22", "(3)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(3)(e)"⟩, "clause (e) of sub-section (3)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "61", "(3)(a)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "61", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "5", "(2)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "5", "(b)"⟩, "clause (b) or clause (e)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "5", "(2)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "5", "(e)"⟩, "clause (b) or clause (e)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(2)(a)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(1)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(2)(b)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(1)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(2)(c)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(1)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(3)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "14", "(2)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 13"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "14", "(3)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "13", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 13"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "14", "(3)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "4", "(4)"⟩, "sub-section (4) of section 4"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(2)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(4)"⟩, "sub-sections (3), (4) and (5)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(3)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(4)"⟩, "sub-sections (4) and (5)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(3)(a)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(i)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(3)(a)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(ii)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(5)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(i)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(5)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(ii)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "22", "(3)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "21", "(4)"⟩, "sub-section (4) of section 21"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "25", "(4)(a)(i)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "25", "(1)(b)"⟩, "clauses (a) and (b) of sub-section (1) of section 25"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "33", "(4)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "33", "(3)(ii)"⟩, "clause (ii) of sub-section (3)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "49", "(2)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "49", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "50", ""⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "2", "(3)"⟩, "sub-section (3) thereof"⟩,
  ⟨⟨"water-prevention-and-control-of-pollution-act-1974", "64", "(2)(m)"⟩, ⟨"water-prevention-and-control-of-pollution-act-1974", "23", "(3)"⟩, "sub-section (3) of section 23"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.WaterPreventionAndControlOfPollutionAct1974
