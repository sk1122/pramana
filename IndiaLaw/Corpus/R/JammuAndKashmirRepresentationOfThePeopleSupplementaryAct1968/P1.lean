import IndiaLaw.Corpus.R.JammuAndKashmirRepresentationOfThePeopleSupplementaryAct1968

namespace IndiaLaw.Corpus.R.JammuAndKashmirRepresentationOfThePeopleSupplementaryAct1968
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"jammu-and-kashmir-representation-of-the-people-supplementary-act-1968", "2", ""⟩, ⟨"representation-of-the-people-act-1951", "116A", ""⟩, "sections 116A, 116B and 116C of the Representation of the People Act, 1951"⟩,
  ⟨⟨"jammu-and-kashmir-representation-of-the-people-supplementary-act-1968", "2", ""⟩, ⟨"representation-of-the-people-act-1951", "116B", ""⟩, "sections 116A, 116B and 116C of the Representation of the People Act, 1951"⟩,
  ⟨⟨"jammu-and-kashmir-representation-of-the-people-supplementary-act-1968", "2", ""⟩, ⟨"representation-of-the-people-act-1951", "116C", ""⟩, "sections 116A, 116B and 116C of the Representation of the People Act, 1951"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.JammuAndKashmirRepresentationOfThePeopleSupplementaryAct1968
