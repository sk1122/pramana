import IndiaLaw.Constitution.Index

/-! commissions-of-inquiry-act-1952: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CommissionsOfInquiryAct1952
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"commissions-of-inquiry-act-1952", "2", "(a)(i)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"commissions-of-inquiry-act-1952", "2", "(a)(ii)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CommissionsOfInquiryAct1952
