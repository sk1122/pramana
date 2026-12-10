import IndiaLaw.Corpus.R.HimachalPradeshAndBilaspurNewStateAct1954

namespace IndiaLaw.Corpus.R.HimachalPradeshAndBilaspurNewStateAct1954
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"himachal-pradesh-and-bilaspur-new-state-act-1954", "7", ""⟩, ⟨"representation-of-the-people-act-1950", "27A", ""⟩, "section 27A of the Representation of the People Act, 1950"⟩,
  ⟨⟨"himachal-pradesh-and-bilaspur-new-state-act-1954", "17", ""⟩, ⟨"representation-of-the-people-act-1950", "13", ""⟩, "section 13 of the Representation of the People Act, 1950"⟩,
  ⟨⟨"himachal-pradesh-and-bilaspur-new-state-act-1954", "32", ""⟩, ⟨"himachal-pradesh-and-bilaspur-new-state-act-1954", "10", ""⟩, "section 10"⟩,
  ⟨⟨"himachal-pradesh-and-bilaspur-new-state-act-1954", "32", ""⟩, ⟨"himachal-pradesh-and-bilaspur-new-state-act-1954", "19", ""⟩, "section 19"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.HimachalPradeshAndBilaspurNewStateAct1954
