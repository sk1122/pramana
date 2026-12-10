import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianTelegraphAct1885
import IndiaLaw.Corpus.A.PassportsAct1967
import IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997

namespace IndiaLaw.Corpus.R.IndianTelegraphAct1885
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianTelegraphAct1885.index, IndiaLaw.Corpus.A.PassportsAct1967.index, IndiaLaw.Corpus.A.TelecomRegulatoryAuthorityOfIndiaAct1997.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-telegraph-act-1885", "15", "(1)"⟩, ⟨"indian-telegraph-act-1885", "10", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "34", "(1)"⟩, ⟨"indian-telegraph-act-1885", "17", "(2)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "34", "(1)"⟩, ⟨"indian-telegraph-act-1885", "19A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "34", "(1)"⟩, ⟨"indian-telegraph-act-1885", "18", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "34", "(1)"⟩, ⟨"indian-telegraph-act-1885", "16", "(4)"⟩, "sub-sections (3), (4) and (5)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "34", "(1)"⟩, ⟨"indian-telegraph-act-1885", "16", "(5)"⟩, "sub-sections (3), (4) and (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-telegraph-act-1885", "4", "(4)"⟩, ⟨"indian-telegraph-act-1885", "4", "(3)(b)"⟩, "clauses (b) to (d) of sub-section (3)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "4", "(4)"⟩, ⟨"indian-telegraph-act-1885", "4", "(3)(c)"⟩, "clauses (b) to (d) of sub-section (3)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "4", "(4)"⟩, ⟨"indian-telegraph-act-1885", "4", "(3)(d)"⟩, "clauses (b) to (d) of sub-section (3)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "16", "(1)"⟩, ⟨"indian-telegraph-act-1885", "10", "(d)"⟩, "clause (d) of that section"⟩,
  ⟨⟨"indian-telegraph-act-1885", "16", "(3)"⟩, ⟨"indian-telegraph-act-1885", "16", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"indian-telegraph-act-1885", "17", "(1)"⟩, ⟨"indian-telegraph-act-1885", "17", "(d)"⟩, "clause (d)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianTelegraphAct1885
