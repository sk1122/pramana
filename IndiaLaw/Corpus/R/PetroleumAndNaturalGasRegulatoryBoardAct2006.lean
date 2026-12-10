import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946
import IndiaLaw.Corpus.A.ElectricityAct2003
import IndiaLaw.Corpus.A.PetroleumAndNaturalGasRegulatoryBoardAct2006

namespace IndiaLaw.Corpus.R.PetroleumAndNaturalGasRegulatoryBoardAct2006
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946.index, IndiaLaw.Corpus.A.ElectricityAct2003.index, IndiaLaw.Corpus.A.PetroleumAndNaturalGasRegulatoryBoardAct2006.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(3)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(1)(a)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "34", ""⟩, ⟨"electricity-act-2003", "120", ""⟩, "sections 120 to 124"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "34", ""⟩, ⟨"electricity-act-2003", "121", ""⟩, "sections 120 to 124"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "34", ""⟩, ⟨"electricity-act-2003", "122", ""⟩, "sections 120 to 124"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "34", ""⟩, ⟨"electricity-act-2003", "123", ""⟩, "sections 120 to 124"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "34", ""⟩, ⟨"electricity-act-2003", "124", ""⟩, "sections 120 to 124"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "7", "(a)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "7", "(d)"⟩, "clause (d) or clause (e)"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "7", "(a)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "7", "(e)"⟩, "clause (d) or clause (e)"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(1)(a)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(b)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(1)(a)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(c)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(3)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(b)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(3)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "15", "(c)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "25", "(3)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "27", "(2)"⟩, "sub-section (2) of section 27"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "60", "(2)(d)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "13", "(1)(i)"⟩, "clause (i) of sub-section (1) of section 13"⟩,
  ⟨⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "61", "(2)(z)"⟩, ⟨"petroleum-and-natural-gas-regulatory-board-act-2006", "52", "(1)(d)(ii)"⟩, "sub-clause (ii) of clause (d) of sub-section (1) of section 52"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PetroleumAndNaturalGasRegulatoryBoardAct2006
