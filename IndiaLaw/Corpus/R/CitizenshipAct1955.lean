import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CitizenshipAct1955
import IndiaLaw.Corpus.A.RegistrationOfBirthsAndDeathsAct1969
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951

namespace IndiaLaw.Corpus.R.CitizenshipAct1955
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CitizenshipAct1955.index, IndiaLaw.Corpus.A.RegistrationOfBirthsAndDeathsAct1969.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"citizenship-act-1955", "6B", "(4)"⟩, ⟨"representation-of-the-people-act-1951", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(4)"⟩, ⟨"representation-of-the-people-act-1951", "2", "(1)(e)"⟩, "clause (e) thereof"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(5)"⟩, ⟨"citizenship-act-1955", "6B", "(2)(e)"⟩, "clause (e) thereof"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(6)"⟩, ⟨"representation-of-the-people-act-1951", "5", ""⟩, "sections 5, 6 and 7A"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(6)"⟩, ⟨"representation-of-the-people-act-1951", "6", ""⟩, "sections 5, 6 and 7A"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(1)"⟩, ⟨"representation-of-the-people-act-1951", "5", ""⟩, "sections 5, 6 and 7A"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(1)"⟩, ⟨"representation-of-the-people-act-1951", "6", ""⟩, "sections 5, 6 and 7A"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(aa)"⟩, ⟨"registration-of-births-and-deaths-act-1969", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(ia)"⟩, ⟨"registration-of-births-and-deaths-act-1969", "5", ""⟩, "section (5) of section 14A"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(4)"⟩, ⟨"registration-of-births-and-deaths-act-1969", "5", ""⟩, "sections 5"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(4)"⟩, ⟨"registration-of-births-and-deaths-act-1969", "6", ""⟩, "section 6"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(4)(f)(ii)"⟩, ⟨"citizenship-act-1955", "6B", "(2)(d)"⟩, "clause (d)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"citizenship-act-1955", "6B", "(1)"⟩, ⟨"citizenship-act-1955", "2", ""⟩, "clause (b) of sub-section (1) of section 2"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)"⟩, ⟨"citizenship-act-1955", "5", ""⟩, "section 5"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(1)"⟩, ⟨"citizenship-act-1955", "5", ""⟩, "clause (a) of sub-section (1) of section 5"⟩,
  ⟨⟨"citizenship-act-1955", "6B", "(2)(ee)"⟩, ⟨"citizenship-act-1955", "6A", ""⟩, "clauses (a) and (b) of sub-section (6) of section 6A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.CitizenshipAct1955
