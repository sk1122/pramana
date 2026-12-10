import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CardamomAct1965
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.SpicesBoardAct1986

namespace IndiaLaw.Corpus.R.SpicesBoardAct1986
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CardamomAct1965.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.SpicesBoardAct1986.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"spices-board-act-1986", "11", ""⟩, ⟨"spices-board-act-1986", "2", "(n)"⟩, "clause (n) of section 2"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "4", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "5", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "6", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "7", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "14", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "15", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "16", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "20", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "23", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "24", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "25", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "26", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "27", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "28", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "29", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "30", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "31", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "32", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩,
  ⟨⟨"spices-board-act-1986", "42", "(1)"⟩, ⟨"cardamom-act-1965", "33", ""⟩, "Sections 3 to 33 of the Cardamom Act, 1965"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 19 := by decide +kernel

end IndiaLaw.Corpus.R.SpicesBoardAct1986
