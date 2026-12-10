import IndiaLaw.Constitution.Index

/-! code-on-social-security-2020: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CodeOnSocialSecurity2020
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"code-on-social-security-2020", "2", "(80)(b)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CodeOnSocialSecurity2020
