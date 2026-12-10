import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelhiRentAct1995
import IndiaLaw.Corpus.A.DelhiRentControlAct1958

namespace IndiaLaw.Corpus.R.DelhiRentAct1995
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelhiRentAct1995.index, IndiaLaw.Corpus.A.DelhiRentControlAct1958.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"delhi-rent-act-1995", "2", "(1)"⟩, ⟨"delhi-rent-act-1995", "2", "(1)"⟩, "sub-section (I)"⟩,
  ⟨⟨"delhi-rent-act-1995", "2", "(5)"⟩, ⟨"delhi-rent-act-1995", "2", "(2)(r)"⟩, "clause (e) or clause (f) or clause (r)"⟩,
  ⟨⟨"delhi-rent-act-1995", "2", "(4)(a)"⟩, ⟨"delhi-rent-control-act-1958", "1", ""⟩, "section (1) of section 3"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"delhi-rent-act-1995", "2", "(2)"⟩, ⟨"delhi-rent-act-1995", "2", "(1)(h)"⟩, "clauses (e) to (i) of sub-section (1)"⟩,
  ⟨⟨"delhi-rent-act-1995", "2", "(2)"⟩, ⟨"delhi-rent-act-1995", "2", "(1)(i)"⟩, "clauses (e) to (i) of sub-section (1)"⟩,
  ⟨⟨"delhi-rent-act-1995", "2", "(1)"⟩, ⟨"delhi-rent-act-1995", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"delhi-rent-act-1995", "2", "(5)"⟩, ⟨"delhi-rent-act-1995", "2R", ""⟩, "section 24 or section 2R or section 26"⟩,
  ⟨⟨"delhi-rent-act-1995", "2", "(4)(a)"⟩, ⟨"delhi-rent-act-1995", "2", "(g)"⟩, "clauses (c) to (i)"⟩,
  ⟨⟨"delhi-rent-act-1995", "2", "(3)"⟩, ⟨"delhi-rent-act-1995", "2", "(8)(a)"⟩, "clause (a) of sub-section (8)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.DelhiRentAct1995
