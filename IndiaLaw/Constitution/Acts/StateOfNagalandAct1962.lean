import IndiaLaw.Constitution.Index

/-! state-of-nagaland-act-1962: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.StateOfNagalandAct1962
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"state-of-nagaland-act-1962", "2", "(e)"⟩, ⟨"coi-sch", "6", "20"⟩, "paragraph 20 of the Sixth Schedule to the Constitution"⟩,
  ⟨⟨"state-of-nagaland-act-1962", "4", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"state-of-nagaland-act-1962", "5", ""⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩,
  ⟨⟨"state-of-nagaland-act-1962", "6", "(b)"⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩,
  ⟨⟨"state-of-nagaland-act-1962", "25", ""⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"state-of-nagaland-act-1962", "26", "(2)/expl1"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.StateOfNagalandAct1962
