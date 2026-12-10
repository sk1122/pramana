import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DelimitationAct2002
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950

namespace IndiaLaw.Corpus.R.RepresentationOfThePeopleAct1950
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DelimitationAct2002.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"representation-of-the-people-act-1950", "8A", "(4)"⟩, ⟨"delimitation-act-2002", "9", "(1)(d)"⟩, "clauses (c) and (d) of sub-section (1) of section 9 of the Delimitation Act, 2002"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "13", "(3)"⟩, ⟨"representation-of-the-people-act-1950", "11", ""⟩, "section 11 or section 12"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "13", "(3)"⟩, ⟨"representation-of-the-people-act-1950", "12", ""⟩, "section 11 or section 12"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "16", "(2)"⟩, ⟨"representation-of-the-people-act-1950", "16", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "22", "(a)"⟩, ⟨"representation-of-the-people-act-1950", "22", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "22", "(a)"⟩, ⟨"representation-of-the-people-act-1950", "22", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "27", "(1)"⟩, ⟨"representation-of-the-people-act-1950", "27", "(a)"⟩, "sub-clause (a), sub-clause (b) and sub-clause (c)"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "27", "(1)"⟩, ⟨"representation-of-the-people-act-1950", "27", "(b)"⟩, "sub-clause (a), sub-clause (b) and sub-clause (c)"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "27", "(1)"⟩, ⟨"representation-of-the-people-act-1950", "27", "(c)"⟩, "sub-clause (a), sub-clause (b) and sub-clause (c)"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "27", "(5)"⟩, ⟨"representation-of-the-people-act-1950", "27", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"representation-of-the-people-act-1950", "32", "(3)"⟩, ⟨"representation-of-the-people-act-1950", "10", ""⟩, "section 10"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 3 := by decide +kernel

end IndiaLaw.Corpus.R.RepresentationOfThePeopleAct1950
