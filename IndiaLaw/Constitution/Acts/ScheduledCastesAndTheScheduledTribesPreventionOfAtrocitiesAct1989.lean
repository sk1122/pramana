import IndiaLaw.Constitution.Index

/-! scheduled-castes-and-the-scheduled-tribes-prevention-of-atrocities-act-1989: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ScheduledCastesAndTheScheduledTribesPreventionOfAtrocitiesAct1989
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"scheduled-castes-and-the-scheduled-tribes-prevention-of-atrocities-act-1989", "2", "(1)(c)"⟩, ⟨"coi", "366", "(24)"⟩, "clause (24) and clause (25) of article 366"⟩,
  ⟨⟨"scheduled-castes-and-the-scheduled-tribes-prevention-of-atrocities-act-1989", "2", "(1)(c)"⟩, ⟨"coi", "366", "(25)"⟩, "clause (24) and clause (25) of article 366"⟩,
  ⟨⟨"scheduled-castes-and-the-scheduled-tribes-prevention-of-atrocities-act-1989", "10", "(1)"⟩, ⟨"coi", "244", ""⟩, "article 244"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ScheduledCastesAndTheScheduledTribesPreventionOfAtrocitiesAct1989
