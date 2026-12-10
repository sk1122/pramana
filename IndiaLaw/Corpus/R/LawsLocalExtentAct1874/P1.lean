import IndiaLaw.Corpus.R.LawsLocalExtentAct1874

namespace IndiaLaw.Corpus.R.LawsLocalExtentAct1874
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "3", ""⟩, "section 3"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "4", ""⟩, "section 4"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "11", ""⟩, "section 11"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "9", "(1)"⟩, "clause 1"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "9", "(2)"⟩, "clause 2"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "5", ""⟩, "section 5"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "9", ""⟩, "Section 9"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "1", ""⟩, "Section 1"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "2", ""⟩, "Section 2"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "9", "(3)"⟩, "clauses 1, 2, 3"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "6", ""⟩, "Sections 1, 5 and 6"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "9", "(4)"⟩, "clause 4"⟩,
  ⟨⟨"laws-local-extent-act-1874", "9", ""⟩, ⟨"laws-local-extent-act-1874", "7", ""⟩, "section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LawsLocalExtentAct1874
