import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AcademyOfScientificAndInnovativeResearchAct2011
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949

namespace IndiaLaw.Corpus.R.AcademyOfScientificAndInnovativeResearchAct2011
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AcademyOfScientificAndInnovativeResearchAct2011.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "16", "(3)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(b)(i)"⟩, "clauses (h), (i), (j) and (k) of sub-section (1) of section 11"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(a)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(b)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(b)(i)"⟩, "clauses (a) to (i) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "13", ""⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "13", "(h)"⟩, "clause (h)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "13", ""⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "13", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "13", ""⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(j)"⟩, "clause (j), of sub-section (1) of section 11"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "15", ""⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(l)"⟩, "clause (l) of sub-section (1) of section 11"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "16", "(3)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(h)"⟩, "clauses (h), (i), (j) and (k) of sub-section (1) of section 11"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "16", "(3)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "11", "(1)(j)"⟩, "clauses (h), (i), (j) and (k) of sub-section (1) of section 11"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(3)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(f)"⟩, "clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(3)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(g)"⟩, "clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(3)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(h)"⟩, "clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(c)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(d)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(e)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(f)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(g)"⟩, "clauses (a) to (i) of sub-section (1)"⟩,
  ⟨⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(6)"⟩, ⟨"academy-of-scientific-and-innovative-research-act-2011", "35", "(1)(h)"⟩, "clauses (a) to (i) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AcademyOfScientificAndInnovativeResearchAct2011
