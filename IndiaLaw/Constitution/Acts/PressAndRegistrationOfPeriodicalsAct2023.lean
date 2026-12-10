import IndiaLaw.Constitution.Index

/-! press-and-registration-of-periodicals-act-2023: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PressAndRegistrationOfPeriodicalsAct2023
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"press-and-registration-of-periodicals-act-2023", "2", "(a)"⟩, ⟨"coi-sch", "8", ""⟩, "the Eighth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PressAndRegistrationOfPeriodicalsAct2023
