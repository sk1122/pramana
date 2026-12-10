import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmyAct1950
import IndiaLaw.Corpus.A.TerritorialArmyAct1948

namespace IndiaLaw.Corpus.R.ArmyAct1950
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmyAct1950.index, IndiaLaw.Corpus.A.TerritorialArmyAct1948.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"army-act-1950", "4", "(3)"⟩, ⟨"army-act-1950", "2", "(1)(g)(i)"⟩, "clause (i) of sub-section (1) of section (2)"⟩,
  ⟨⟨"army-act-1950", "6", "(1)"⟩, ⟨"army-act-1950", "2", "(1)(g)(i)"⟩, "clause (i) of sub-section (1) of section 2"⟩,
  ⟨⟨"army-act-1950", "7", "(1)"⟩, ⟨"army-act-1950", "2", "(1)(g)(i)"⟩, "clause (i) of sub-section (1) of section 2"⟩,
  ⟨⟨"army-act-1950", "7", "(2)"⟩, ⟨"army-act-1950", "2", "(1)(g)(i)"⟩, "clause (i) of sub-section (1) of section 2"⟩,
  ⟨⟨"army-act-1950", "148", "(a)"⟩, ⟨"army-act-1950", "145", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"army-act-1950", "148", "(a)"⟩, ⟨"army-act-1950", "145", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"army-act-1950", "2", "(2)"⟩, ⟨"army-act-1950", "2", "(1)(f)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"army-act-1950", "40", "(a)"⟩, ⟨"army-act-1950", "40", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"army-act-1950", "42", "(a)"⟩, ⟨"army-act-1950", "42", "(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"army-act-1950", "42", "(a)"⟩, ⟨"army-act-1950", "42", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"army-act-1950", "52", "(a)"⟩, ⟨"army-act-1950", "52", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"army-act-1950", "52", "(a)"⟩, ⟨"army-act-1950", "52", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"army-act-1950", "81", "(2)"⟩, ⟨"army-act-1950", "81", "(a)"⟩, "clauses (a), (b), (c) and (d) of the said section"⟩,
  ⟨⟨"army-act-1950", "81", "(2)"⟩, ⟨"army-act-1950", "81", "(b)"⟩, "clauses (a), (b), (c) and (d) of the said section"⟩,
  ⟨⟨"army-act-1950", "81", "(2)"⟩, ⟨"army-act-1950", "81", "(c)"⟩, "clauses (a), (b), (c) and (d) of the said section"⟩,
  ⟨⟨"army-act-1950", "81", "(2)"⟩, ⟨"army-act-1950", "81", "(d)"⟩, "clauses (a), (b), (c) and (d) of the said section"⟩,
  ⟨⟨"army-act-1950", "81", "(3)"⟩, ⟨"army-act-1950", "81", "(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"army-act-1950", "81", "(3)"⟩, ⟨"army-act-1950", "81", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"army-act-1950", "81", "(3)"⟩, ⟨"army-act-1950", "81", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"army-act-1950", "81", "(5)"⟩, ⟨"army-act-1950", "81", "(g)"⟩, "clause (g) of the said section"⟩,
  ⟨⟨"army-act-1950", "139", "(5)"⟩, ⟨"army-act-1950", "52", "(b)"⟩, "clauses (a), (b), (c) and (d) of section 52"⟩,
  ⟨⟨"army-act-1950", "139", "(5)"⟩, ⟨"army-act-1950", "52", "(c)"⟩, "clauses (a), (b), (c) and (d) of section 52"⟩,
  ⟨⟨"army-act-1950", "139", "(5)"⟩, ⟨"army-act-1950", "52", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 52"⟩,
  ⟨⟨"army-act-1950", "148", "(a)"⟩, ⟨"army-act-1950", "146", "(b)"⟩, "clause (b) of section 146"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ArmyAct1950
