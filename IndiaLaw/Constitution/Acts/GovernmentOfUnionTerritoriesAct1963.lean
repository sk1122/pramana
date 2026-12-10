import IndiaLaw.Constitution.Index

/-! government-of-union-territories-act-1963: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.GovernmentOfUnionTerritoriesAct1963
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"government-of-union-territories-act-1963", "14A", ""⟩, ⟨"coi-sch", "10", ""⟩, "the Tenth Schedule"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "18", "(1)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "21", ""⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "22", "(b)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "25", "/proviso#2(d)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "25", "/proviso#3"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩,
  ⟨⟨"government-of-union-territories-act-1963", "54", ""⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.GovernmentOfUnionTerritoriesAct1963
