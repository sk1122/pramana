import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AndhraStateAct1953
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.StatesReorganisationAct1956

namespace IndiaLaw.Corpus.R.StatesReorganisationAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AndhraStateAct1953.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.StatesReorganisationAct1956.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"representation-of-the-people-act-1950", "7", ""⟩, "section 5, section 6 or section 7"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(1)"⟩, ⟨"representation-of-the-people-act-1950", "7", ""⟩, "section 7"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(6)"⟩, ⟨"representation-of-the-people-act-1951", "6", "(1)"⟩, "sub-section (1) of section 6"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"states-reorganisation-act-1956", "3", "(2)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)(b)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"states-reorganisation-act-1956", "3", "(2)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)(c)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"states-reorganisation-act-1956", "3", "(2)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)(d)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"states-reorganisation-act-1956", "3", "(2)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)(e)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"states-reorganisation-act-1956", "3", "(2)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)(f)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (1)"⟩,
  ⟨⟨"states-reorganisation-act-1956", "4", "(1)(c)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 3"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "3", "(1)"⟩, "sub-section (1) of section 3 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "5", ""⟩, "sub-section (1) of section 5 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "1", ""⟩, "section (1) of section 5"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "6", ""⟩, "section 6"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "7", ""⟩, "clause (d) of sub-section (1) of section 7 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "11", ""⟩, "section 11 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "10", ""⟩, "section 10 of the States Reorganisation Act, 1956"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(b)"⟩, ⟨"states-reorganisation-act-1956", "8", "(e)"⟩, "sub-clause (e)"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(2)(a)"⟩, ⟨"states-reorganisation-act-1956", "8", "(1)(e)"⟩, "clauses (b), (c), (d) and (e) of sub-section (1) of section 8"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(1)(b)"⟩, ⟨"states-reorganisation-act-1956", "8", "(e)"⟩, "sub-clause (e)"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(1)"⟩, ⟨"states-reorganisation-act-1956", "8", "(2)(e)"⟩, "clauses (a) to (e) of sub-section (2) of section 8"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(6)"⟩, ⟨"representation-of-the-people-act-1951", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"states-reorganisation-act-1956", "8", "(6)"⟩, ⟨"representation-of-the-people-act-1951", "5", "(c)"⟩, "clause (c) of section 5"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 6 := by decide +kernel

end IndiaLaw.Corpus.R.StatesReorganisationAct1956
