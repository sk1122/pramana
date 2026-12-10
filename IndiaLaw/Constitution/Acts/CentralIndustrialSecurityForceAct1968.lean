import IndiaLaw.Constitution.Index

/-! central-industrial-security-force-act-1968: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CentralIndustrialSecurityForceAct1968
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"central-industrial-security-force-act-1968", "8", ""⟩, ⟨"coi", "311", ""⟩, "article 311"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CentralIndustrialSecurityForceAct1968
