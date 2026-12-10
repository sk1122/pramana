import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ReserveAndAuxiliaryAirForcesAct1952

namespace IndiaLaw.Corpus.R.ReserveAndAuxiliaryAirForcesAct1952
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ReserveAndAuxiliaryAirForcesAct1952.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(a)(i)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(b)"⟩, "clauses (a) to (f)"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(a)(i)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(c)"⟩, "clauses (a) to (f)"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(a)(i)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(d)"⟩, "clauses (a) to (f)"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(a)(i)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(e)"⟩, "clauses (a) to (f)"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(a)(i)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(f)"⟩, "clauses (a) to (f)"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(a)(i)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(g)"⟩, "clauses (g) and (h)"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(a)(i)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(h)"⟩, "clauses (g) and (h)"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "12", "(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(b)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "12", "(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(c)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "12", "(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(d)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "12", "(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(e)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "12", "(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(f)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "12", "(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(g)"⟩, "clauses (g) and (h) of the said sub-section"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "12", "(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(h)"⟩, "clauses (g) and (h) of the said sub-section"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(1)(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(b)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(1)(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(c)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(1)(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(d)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(1)(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(e)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(1)(a)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "11", "(1)(f)"⟩, "clauses (a) to (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(1)(b)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(g)"⟩, "clauses (g) and (h) of the said sub-section"⟩,
  ⟨⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(1)(b)"⟩, ⟨"reserve-and-auxiliary-air-forces-act-1952", "17", "(h)"⟩, "clauses (g) and (h) of the said sub-section"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ReserveAndAuxiliaryAirForcesAct1952
