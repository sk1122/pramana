import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndoTibetanBorderPoliceForceAct1992

namespace IndiaLaw.Corpus.R.IndoTibetanBorderPoliceForceAct1992
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndoTibetanBorderPoliceForceAct1992.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "114", "(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "111", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "114", "(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "111", "(5)"⟩, "sub-section (5)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "13", "(1)(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "13", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "22", "(a)(i)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "22", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "24", "(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "24", "(d)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "24", "(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "24", "(e)"⟩, "clauses (d) and (e)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "33", "(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "33", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "33", "(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "33", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "62", ""⟩, ⟨"indo-tibetan-border-police-force-act-1992", "62", "(1)(b)"⟩, "clause (b) of sub-sections (1)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "67", "(1)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "67", "(1)(h)"⟩, "clause (h) of sub-section (1)"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "105", "(e)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "33", "(b)"⟩, "clauses (a), (b), (c) and (d) of section 33"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "105", "(e)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "33", "(c)"⟩, "clauses (a), (b), (c) and (d) of section 33"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "105", "(e)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "33", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 33"⟩,
  ⟨⟨"indo-tibetan-border-police-force-act-1992", "114", "(a)"⟩, ⟨"indo-tibetan-border-police-force-act-1992", "112", "(b)"⟩, "clause (b) of section 112"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndoTibetanBorderPoliceForceAct1992
