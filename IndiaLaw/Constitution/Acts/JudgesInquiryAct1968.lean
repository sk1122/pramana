import IndiaLaw.Constitution.Index

/-! judges-inquiry-act-1968: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.JudgesInquiryAct1968
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"judges-inquiry-act-1968", "6", "(3)"⟩, ⟨"coi", "218", ""⟩, "article 218"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.JudgesInquiryAct1968
