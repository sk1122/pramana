import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873
import IndiaLaw.Corpus.A.PunjabLandRevenueAct1887
import IndiaLaw.Corpus.A.PunjabLawsAct1872

namespace IndiaLaw.Corpus.R.PunjabLandRevenueAct1887
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873.index, IndiaLaw.Corpus.A.PunjabLandRevenueAct1887.index, IndiaLaw.Corpus.A.PunjabLawsAct1872.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"punjab-land-revenue-act-1887", "105", "(1)"⟩, ⟨"punjab-land-revenue-act-1887", "46", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "106", "(1)"⟩, ⟨"punjab-land-revenue-act-1887", "46", "(c)"⟩, "clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"punjab-land-revenue-act-1887", "3", "(9)(b)"⟩, ⟨"punjab-land-revenue-act-1887", "3", "(i)"⟩, "clauses (i) and (j)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "3", "(9)(b)"⟩, ⟨"punjab-land-revenue-act-1887", "3", "(j)"⟩, "clauses (i) and (j)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "35", ""⟩, ⟨"punjab-land-revenue-act-1887", "35", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "35", "(a)"⟩, ⟨"punjab-land-revenue-act-1887", "35", "(4)"⟩, "sub-sections (4) and (5)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "35", "(a)"⟩, ⟨"punjab-land-revenue-act-1887", "35", "(5)"⟩, "sub-sections (4) and (5)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "54", ""⟩, ⟨"punjab-land-revenue-act-1887", "54", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "57", "(1)"⟩, ⟨"punjab-land-revenue-act-1887", "57", "(3)"⟩, "sub-section (1) or sub-section (3)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "59", "(1)(f)"⟩, ⟨"punjab-land-revenue-act-1887", "42", ""⟩, "section 41 or section 42"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "75", "(a)"⟩, ⟨"punjab-land-revenue-act-1887", "75", "(b)"⟩, "clause (a), (b), (c) or (d)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "75", "(a)"⟩, ⟨"punjab-land-revenue-act-1887", "75", "(c)"⟩, "clause (a), (b), (c) or (d)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "75", "(a)"⟩, ⟨"punjab-land-revenue-act-1887", "75", "(d)"⟩, "clause (a), (b), (c) or (d)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "95", "(2)"⟩, ⟨"punjab-land-revenue-act-1887", "95", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "98", "(b)"⟩, ⟨"punjab-land-revenue-act-1887", "42", ""⟩, "section 41 or section 42"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "98", "(c)"⟩, ⟨"punjab-land-revenue-act-1887", "98", "(i)"⟩, "clauses (i) and (j)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "98", "(c)"⟩, ⟨"punjab-land-revenue-act-1887", "98", "(j)"⟩, "clauses (i) and (j)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "117", "(2)(a)"⟩, ⟨"punjab-land-revenue-act-1887", "117", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"punjab-land-revenue-act-1887", "119", ""⟩, ⟨"punjab-land-revenue-act-1887", "119", "(2)"⟩, "clause (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.PunjabLandRevenueAct1887
