import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.TradeMarksAct1999

namespace IndiaLaw.Corpus.R.TradeMarksAct1999
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.TradeMarksAct1999.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"trade-marks-act-1999", "116", ""⟩, ⟨"customs-act-1962", "111", "(d)"⟩, "clause (d) of section 111"⟩,
  ⟨⟨"trade-marks-act-1999", "118", ""⟩, ⟨"customs-act-1962", "111", "(d)"⟩, "clause (d) of section 111"⟩,
  ⟨⟨"trade-marks-act-1999", "124", "(2)"⟩, ⟨"trade-marks-act-1999", "30", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"trade-marks-act-1999", "157", "(3)"⟩, ⟨"trade-marks-act-1999", "157", "(2)(ixd)(xxix)"⟩, "clauses (xxix) and (xxxi) of sub-section (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"trade-marks-act-1999", "20", "(2)(a)(i)"⟩, ⟨"trade-marks-act-1999", "20", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"trade-marks-act-1999", "29", "(3)"⟩, ⟨"trade-marks-act-1999", "29", "(2)(c)"⟩, "clause (c) of sub-section (2)"⟩,
  ⟨⟨"trade-marks-act-1999", "36", "(2)"⟩, ⟨"trade-marks-act-1999", "36", "(1)/proviso(b)"⟩, "clause (b) of the proviso to sub-section (1)"⟩,
  ⟨⟨"trade-marks-act-1999", "36", "(2)(b)(i)"⟩, ⟨"trade-marks-act-1999", "36", "(1)/proviso(a)"⟩, "clause (a) of the proviso to sub-section (1)"⟩,
  ⟨⟨"trade-marks-act-1999", "36", "(2)(b)(i)"⟩, ⟨"trade-marks-act-1999", "36", "(1)/proviso(b)"⟩, "clause (b) of the said proviso"⟩,
  ⟨⟨"trade-marks-act-1999", "47", "(1)(a)"⟩, ⟨"trade-marks-act-1999", "47", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"trade-marks-act-1999", "47", "(2)(a)"⟩, ⟨"trade-marks-act-1999", "47", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"trade-marks-act-1999", "47", "(3)"⟩, ⟨"trade-marks-act-1999", "47", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"trade-marks-act-1999", "53", ""⟩, ⟨"trade-marks-act-1999", "2", "(1)(r)(ii)"⟩, "sub-clause (ii) of clause (r) of sub-section (1) of section 2"⟩,
  ⟨⟨"trade-marks-act-1999", "111", "(1)"⟩, ⟨"trade-marks-act-1999", "104", "(b)"⟩, "clause (a), clause (b) or clause (c) of that section"⟩,
  ⟨⟨"trade-marks-act-1999", "111", "(1)"⟩, ⟨"trade-marks-act-1999", "104", "(c)"⟩, "clause (a), clause (b) or clause (c) of that section"⟩,
  ⟨⟨"trade-marks-act-1999", "115", "(1)"⟩, ⟨"trade-marks-act-1999", "107", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 107"⟩,
  ⟨⟨"trade-marks-act-1999", "116", ""⟩, ⟨"customs-act-1962", "112", "(b)"⟩, "clause (b) of section 112 of the Customs Act, 1962"⟩,
  ⟨⟨"trade-marks-act-1999", "118", ""⟩, ⟨"customs-act-1962", "112", "(b)"⟩, "clause (b) of section 112 of the Customs Act, 1962"⟩,
  ⟨⟨"trade-marks-act-1999", "134", "(2)"⟩, ⟨"trade-marks-act-1999", "134", "(1)(b)"⟩, "clauses (a) and (b) of sub-section (1)"⟩,
  ⟨⟨"trade-marks-act-1999", "151", "(a)"⟩, ⟨"customs-act-1962", "112", "(h)"⟩, "clause (h) of section 112 of the Customs Act, 1962"⟩,
  ⟨⟨"trade-marks-act-1999", "151", "(a)"⟩, ⟨"customs-act-1962", "111", "(2)(n)"⟩, "clause (n) of sub-section (2) of section 11 thereof"⟩,
  ⟨⟨"trade-marks-act-1999", "157", "(2)(ixd)(xxix)"⟩, ⟨"trade-marks-act-1999", "88", "(1)"⟩, "sub-section (1) of section 88"⟩,
  ⟨⟨"trade-marks-act-1999", "157", "(2)(ixd)(xxx)"⟩, ⟨"trade-marks-act-1999", "89", "(3)"⟩, "sub-section (3) of section 89"⟩,
  ⟨⟨"trade-marks-act-1999", "157", "(3)"⟩, ⟨"trade-marks-act-1999", "157", "(2)(xxxi)"⟩, "clauses (xxix) and (xxxi) of sub-section (2)"⟩,
  ⟨⟨"trade-marks-act-1999", "159", "(3)"⟩, ⟨"trade-marks-act-1999", "159", "(2)(ii)"⟩, "clause (ii) of sub-section (2)"⟩,
  ⟨⟨"trade-marks-act-1999", "159", "(3)(ii)(b)"⟩, ⟨"trade-marks-act-1999", "159", "(9)"⟩, "clauses 9 and 11"⟩,
  ⟨⟨"trade-marks-act-1999", "159", "(3)(ii)(b)"⟩, ⟨"trade-marks-act-1999", "159", "(11)"⟩, "clauses 9 and 11"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TradeMarksAct1999
