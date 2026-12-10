import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InsecticidesAct1968

namespace IndiaLaw.Corpus.R.InsecticidesAct1968
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InsecticidesAct1968.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(3)(xiv)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(3)(xv)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(3)(xvi)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(3)(xvii)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(3)(xix)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "15", "(1)"⟩, ⟨"insecticides-act-1968", "13", "(4)"⟩, "sub-section (4)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(xviii)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(xx)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "4", "(4)"⟩, ⟨"insecticides-act-1968", "4", "(xxi)"⟩, "clauses (xiv) to (xxi)"⟩,
  ⟨⟨"insecticides-act-1968", "17", "(1)(d)"⟩, ⟨"insecticides-act-1968", "3", "(k)(vi)"⟩, "sub-clause (vi) or sub-clause (vii) or sub-clause (viii) of clause (k) of section 3"⟩,
  ⟨⟨"insecticides-act-1968", "17", "(1)(d)"⟩, ⟨"insecticides-act-1968", "3", "(k)(vii)"⟩, "sub-clause (vi) or sub-clause (vii) or sub-clause (viii) of clause (k) of section 3"⟩,
  ⟨⟨"insecticides-act-1968", "17", "(1)(d)"⟩, ⟨"insecticides-act-1968", "3", "(k)(viii)"⟩, "sub-clause (vi) or sub-clause (vii) or sub-clause (viii) of clause (k) of section 3"⟩,
  ⟨⟨"insecticides-act-1968", "29", "(1)(a)"⟩, ⟨"insecticides-act-1968", "3", "(k)(iii)"⟩, "sub-clause (i) or sub-clause (iii) or sub-clause (viii) of clause (k) of section 3"⟩,
  ⟨⟨"insecticides-act-1968", "29", "(1)(a)"⟩, ⟨"insecticides-act-1968", "3", "(k)(viii)"⟩, "sub-clause (i) or sub-clause (iii) or sub-clause (viii) of clause (k) of section 3"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InsecticidesAct1968
