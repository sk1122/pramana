import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ElectricityAct2003
import IndiaLaw.Corpus.A.EnergyConservationAct2001
import IndiaLaw.Corpus.A.MotorVehiclesAct1988

namespace IndiaLaw.Corpus.R.EnergyConservationAct2001
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ElectricityAct2003.index, IndiaLaw.Corpus.A.EnergyConservationAct2001.index, IndiaLaw.Corpus.A.MotorVehiclesAct1988.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"energy-conservation-act-2001", "31A", ""⟩, ⟨"electricity-act-2003", "120", ""⟩, "sections 120 to 123"⟩,
  ⟨⟨"energy-conservation-act-2001", "31A", ""⟩, ⟨"electricity-act-2003", "121", ""⟩, "sections 120 to 123"⟩,
  ⟨⟨"energy-conservation-act-2001", "31A", ""⟩, ⟨"electricity-act-2003", "122", ""⟩, "sections 120 to 123"⟩,
  ⟨⟨"energy-conservation-act-2001", "31A", ""⟩, ⟨"electricity-act-2003", "123", ""⟩, "sections 120 to 123"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"energy-conservation-act-2001", "4", "(4)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(o)"⟩, "clauses (o), (p) and (q) of sub-section (2)"⟩,
  ⟨⟨"energy-conservation-act-2001", "4", "(4)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(p)"⟩, "clauses (o), (p) and (q) of sub-section (2)"⟩,
  ⟨⟨"energy-conservation-act-2001", "4", "(4)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(q)"⟩, "clauses (o), (p) and (q) of sub-section (2)"⟩,
  ⟨⟨"energy-conservation-act-2001", "4", "(5)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(o)"⟩, "clauses (o), (p) and (q) of sub-section (2)"⟩,
  ⟨⟨"energy-conservation-act-2001", "4", "(5)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(p)"⟩, "clauses (o), (p) and (q) of sub-section (2)"⟩,
  ⟨⟨"energy-conservation-act-2001", "4", "(5)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(q)"⟩, "clauses (o), (p) and (q) of sub-section (2)"⟩,
  ⟨⟨"energy-conservation-act-2001", "7", ""⟩, ⟨"energy-conservation-act-2001", "4", "(2)(o)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "7", ""⟩, ⟨"energy-conservation-act-2001", "4", "(2)(p)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "7", ""⟩, ⟨"energy-conservation-act-2001", "4", "(2)(q)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "47", "(2)(a)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(o)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "47", "(2)(a)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(p)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "47", "(2)(a)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(q)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "56", "(2)(a)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(o)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "56", "(2)(a)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(p)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩,
  ⟨⟨"energy-conservation-act-2001", "56", "(2)(a)"⟩, ⟨"energy-conservation-act-2001", "4", "(2)(q)"⟩, "clauses (o), (p) and (q) of sub-section (2) of section 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.EnergyConservationAct2001
