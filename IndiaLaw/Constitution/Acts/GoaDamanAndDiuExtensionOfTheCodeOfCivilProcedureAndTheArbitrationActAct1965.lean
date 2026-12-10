import IndiaLaw.Constitution.Index

/-! goa-daman-and-diu-extension-of-the-code-of-civil-procedure-and-the-arbitration-act-act-1965: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.GoaDamanAndDiuExtensionOfTheCodeOfCivilProcedureAndTheArbitrationActAct1965
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"goa-daman-and-diu-extension-of-the-code-of-civil-procedure-and-the-arbitration-act-act-1965", "2", "(b)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.GoaDamanAndDiuExtensionOfTheCodeOfCivilProcedureAndTheArbitrationActAct1965
