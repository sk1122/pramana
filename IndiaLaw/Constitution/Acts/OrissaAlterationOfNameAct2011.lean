import IndiaLaw.Constitution.Index

/-! orissa-alteration-of-name-act-2011: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.OrissaAlterationOfNameAct2011
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"orissa-alteration-of-name-act-2011", "2", "(b)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"orissa-alteration-of-name-act-2011", "4", ""⟩, ⟨"coi", "164", ""⟩, "article 164"⟩,
  ⟨⟨"orissa-alteration-of-name-act-2011", "6", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"orissa-alteration-of-name-act-2011", "7", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.OrissaAlterationOfNameAct2011
