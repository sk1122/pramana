import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TextilesCommitteeAct1963

namespace IndiaLaw.Corpus.R.TextilesCommitteeAct1963
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TextilesCommitteeAct1963.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"textiles-committee-act-1963", "17A", "(1)"⟩, ⟨"textiles-committee-act-1963", "17", "(2)(a)(i)"⟩, "clauses (i) and (ii) of sub-section (2) of section 17"⟩,
  ⟨⟨"textiles-committee-act-1963", "17A", "(1)"⟩, ⟨"textiles-committee-act-1963", "17", "(2)(a)(ii)"⟩, "clauses (i) and (ii) of sub-section (2) of section 17"⟩,
  ⟨⟨"textiles-committee-act-1963", "18", "(1)"⟩, ⟨"textiles-committee-act-1963", "17", "(2)(a)(i)"⟩, "clauses (i) and (ii) of sub-section (2) of section 17"⟩,
  ⟨⟨"textiles-committee-act-1963", "18", "(1)"⟩, ⟨"textiles-committee-act-1963", "17", "(2)(a)(ii)"⟩, "clauses (i) and (ii) of sub-section (2) of section 17"⟩,
  ⟨⟨"textiles-committee-act-1963", "18", "(2)"⟩, ⟨"textiles-committee-act-1963", "17", "(2)(a)(i)"⟩, "clauses (i) and (ii) of sub-section (2) of section 17"⟩,
  ⟨⟨"textiles-committee-act-1963", "18", "(2)"⟩, ⟨"textiles-committee-act-1963", "17", "(2)(a)(ii)"⟩, "clauses (i) and (ii) of sub-section (2) of section 17"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"textiles-committee-act-1963", "2", "(db)"⟩, ⟨"textiles-committee-act-1963", "5A", "(5)(a)"⟩, "clause (a) of sub-section (5) of section 5A"⟩,
  ⟨⟨"textiles-committee-act-1963", "5C", "(1)"⟩, ⟨"textiles-committee-act-1963", "5A", "(7)"⟩, "sub-section (7) of section 5A"⟩,
  ⟨⟨"textiles-committee-act-1963", "17", "(3)"⟩, ⟨"textiles-committee-act-1963", "17", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TextilesCommitteeAct1963
