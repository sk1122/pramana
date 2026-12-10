import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AirForceAct1950
import IndiaLaw.Corpus.A.ReserveAndAuxiliaryAirForcesAct1952

namespace IndiaLaw.Corpus.R.AirForceAct1950
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AirForceAct1950.index, IndiaLaw.Corpus.A.ReserveAndAuxiliaryAirForcesAct1952.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"air-force-act-1950", "84", "(3)"⟩, ⟨"air-force-act-1950", "82", "(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"air-force-act-1950", "84", "(3)"⟩, ⟨"air-force-act-1950", "82", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"air-force-act-1950", "147", "(a)"⟩, ⟨"air-force-act-1950", "144", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"air-force-act-1950", "147", "(a)"⟩, ⟨"air-force-act-1950", "144", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"air-force-act-1950", "40", "(a)"⟩, ⟨"air-force-act-1950", "40", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"air-force-act-1950", "42", "(a)"⟩, ⟨"air-force-act-1950", "42", "(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"air-force-act-1950", "42", "(a)"⟩, ⟨"air-force-act-1950", "42", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"air-force-act-1950", "52", "(a)"⟩, ⟨"air-force-act-1950", "52", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"air-force-act-1950", "52", "(a)"⟩, ⟨"air-force-act-1950", "52", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"air-force-act-1950", "84", "(2)"⟩, ⟨"air-force-act-1950", "84", "(a)"⟩, "clauses (a), (b) and (c) of the said section"⟩,
  ⟨⟨"air-force-act-1950", "84", "(2)"⟩, ⟨"air-force-act-1950", "84", "(b)"⟩, "clauses (a), (b) and (c) of the said section"⟩,
  ⟨⟨"air-force-act-1950", "84", "(2)"⟩, ⟨"air-force-act-1950", "84", "(c)"⟩, "clauses (a), (b) and (c) of the said section"⟩,
  ⟨⟨"air-force-act-1950", "84", "(5)"⟩, ⟨"air-force-act-1950", "84", "(f)"⟩, "clause (f) of the said section"⟩,
  ⟨⟨"air-force-act-1950", "86", "(d)"⟩, ⟨"air-force-act-1950", "42", "(e)"⟩, "clause (e) of section 42"⟩,
  ⟨⟨"air-force-act-1950", "95", ""⟩, ⟨"air-force-act-1950", "92", "(i)"⟩, "clauses (e) and (g) to (i) of section 92"⟩,
  ⟨⟨"air-force-act-1950", "121", "(1)"⟩, ⟨"air-force-act-1950", "121", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"air-force-act-1950", "138", "(5)"⟩, ⟨"air-force-act-1950", "52", "(b)"⟩, "clauses (a), (b), (c) and (d) of section 52"⟩,
  ⟨⟨"air-force-act-1950", "138", "(5)"⟩, ⟨"air-force-act-1950", "52", "(c)"⟩, "clauses (a), (b), (c) and (d) of section 52"⟩,
  ⟨⟨"air-force-act-1950", "138", "(5)"⟩, ⟨"air-force-act-1950", "52", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 52"⟩,
  ⟨⟨"air-force-act-1950", "147", "(a)"⟩, ⟨"air-force-act-1950", "145", "(b)"⟩, "clause (b) of section 145"⟩,
  ⟨⟨"air-force-act-1950", "194", ""⟩, ⟨"air-force-act-1950", "128L", ""⟩, "sections 126 to 128L"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.AirForceAct1950
