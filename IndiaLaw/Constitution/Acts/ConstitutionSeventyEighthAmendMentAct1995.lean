import IndiaLaw.Constitution.Index

/-! constitution-seventy-eighth-amend-ment-act-1995: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ConstitutionSeventyEighthAmendMentAct1995
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"constitution-seventy-eighth-amend-ment-act-1995", "2", ""⟩, ⟨"coi-sch", "9", ""⟩, "the Ninth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ConstitutionSeventyEighthAmendMentAct1995
