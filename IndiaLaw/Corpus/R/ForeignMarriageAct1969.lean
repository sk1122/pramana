import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ForeignMarriageAct1969
import IndiaLaw.Corpus.A.SpecialMarriageAct1954

namespace IndiaLaw.Corpus.R.ForeignMarriageAct1969
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ForeignMarriageAct1969.index, IndiaLaw.Corpus.A.SpecialMarriageAct1954.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"foreign-marriage-act-1969", "18", "(1)(i)"⟩, ⟨"foreign-marriage-act-1969", "18", "(3)(b)"⟩, "clauses (a), (b), (c) and (d)"⟩,
  ⟨⟨"foreign-marriage-act-1969", "18", "(1)(i)"⟩, ⟨"foreign-marriage-act-1969", "18", "(3)(c)"⟩, "clauses (a), (b), (c) and (d)"⟩,
  ⟨⟨"foreign-marriage-act-1969", "18", "(1)(i)"⟩, ⟨"foreign-marriage-act-1969", "18", "(3)(d)"⟩, "clauses (a), (b), (c) and (d)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"foreign-marriage-act-1969", "8", "(1)"⟩, ⟨"foreign-marriage-act-1969", "7", "(b)"⟩, "clause (b) of that section"⟩,
  ⟨⟨"foreign-marriage-act-1969", "18", "(1)"⟩, ⟨"special-marriage-act-1954", "24", ""⟩, "section 24 of the Special Marriage Act, 1954"⟩,
  ⟨⟨"foreign-marriage-act-1969", "18", "(1)(i)"⟩, ⟨"special-marriage-act-1954", "4", ""⟩, "clauses (a), (b), (c) and (d) of section 4 of that Act"⟩,
  ⟨⟨"foreign-marriage-act-1969", "18", "(1)(i)(a)"⟩, ⟨"foreign-marriage-act-1969", "18", "(b)"⟩, "sub-clause (b)"⟩,
  ⟨⟨"foreign-marriage-act-1969", "20", ""⟩, ⟨"foreign-marriage-act-1969", "4", "(c)"⟩, "clause (c) or clause (d) of section 4"⟩,
  ⟨⟨"foreign-marriage-act-1969", "20", ""⟩, ⟨"foreign-marriage-act-1969", "4", "(d)"⟩, "clause (c) or clause (d) of section 4"⟩,
  ⟨⟨"foreign-marriage-act-1969", "20", "(a)"⟩, ⟨"foreign-marriage-act-1969", "4", "(c)"⟩, "clause (c) of section 4"⟩,
  ⟨⟨"foreign-marriage-act-1969", "20", "(a)"⟩, ⟨"foreign-marriage-act-1969", "4", "(d)"⟩, "clause (d) of section 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.ForeignMarriageAct1969
