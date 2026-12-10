import IndiaLaw.Constitution.Index

/-! scheduled-tribes-and-other-traditional-forest-dwellers-recognition-of-forest-rights-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ScheduledTribesAndOtherTraditionalForestDwellersRecognitionOfForestRightsAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"scheduled-tribes-and-other-traditional-forest-dwellers-recognition-of-forest-rights-act-2006", "2", "(4)(m)"⟩, ⟨"coi", "244", "(1)"⟩, "clause (1) of article 244"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ScheduledTribesAndOtherTraditionalForestDwellersRecognitionOfForestRightsAct2006
