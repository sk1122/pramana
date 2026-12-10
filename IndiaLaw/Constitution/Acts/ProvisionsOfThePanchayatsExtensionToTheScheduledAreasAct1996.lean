import IndiaLaw.Constitution.Index

/-! provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ProvisionsOfThePanchayatsExtensionToTheScheduledAreasAct1996
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996", "2", ""⟩, ⟨"coi", "244", "(1)"⟩, "clause (1) of article 244"⟩,
  ⟨⟨"provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996", "4", "(o)"⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ProvisionsOfThePanchayatsExtensionToTheScheduledAreasAct1996
