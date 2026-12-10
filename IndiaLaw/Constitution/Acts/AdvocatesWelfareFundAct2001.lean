import IndiaLaw.Constitution.Index

/-! advocates-welfare-fund-act-2001: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.AdvocatesWelfareFundAct2001
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"advocates-welfare-fund-act-2001", "2", "(o)"⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.AdvocatesWelfareFundAct2001
