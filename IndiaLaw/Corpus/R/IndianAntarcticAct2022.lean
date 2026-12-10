import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianAntarcticAct2022

namespace IndiaLaw.Corpus.R.IndianAntarcticAct2022
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianAntarcticAct2022.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-antarctic-act-2022", "55", "(2)(b)"⟩, ⟨"indian-antarctic-act-2022", "14", "(1)(ii)(d)"⟩, "clause (d) of sub-section (1) of section 14"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-antarctic-act-2022", "3", "(1)(r)"⟩, ⟨"indian-antarctic-act-2022", "2", "(b)"⟩, "clauses (a), (b) and (c) of section 2"⟩,
  ⟨⟨"indian-antarctic-act-2022", "3", "(1)(r)"⟩, ⟨"indian-antarctic-act-2022", "2", "(c)"⟩, "clauses (a), (b) and (c) of section 2"⟩,
  ⟨⟨"indian-antarctic-act-2022", "55", "(2)(e)"⟩, ⟨"indian-antarctic-act-2022", "55", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"indian-antarctic-act-2022", "55", "(2)(i)"⟩, ⟨"indian-antarctic-act-2022", "27", "(4)(g)"⟩, "clause (g) of sub-section (4) of section 27"⟩,
  ⟨⟨"indian-antarctic-act-2022", "55", "(2)(m)"⟩, ⟨"indian-antarctic-act-2022", "30", "(2)(g)"⟩, "clause (g) of sub-section (2) of section 30"⟩,
  ⟨⟨"indian-antarctic-act-2022", "55", "(2)(p)"⟩, ⟨"indian-antarctic-act-2022", "55", "(1)(n)"⟩, "clause (n) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianAntarcticAct2022
