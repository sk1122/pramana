import IndiaLaw.Constitution.Index

/-! prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "3", "(3)"⟩, ⟨"coi", "22", "(5)"⟩, "clause (5) of article 22"⟩,
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "9", ""⟩, ⟨"coi", "22", "(7)(c)"⟩, "sub-clause (c) of clause (7) of article 22"⟩,
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "9", "(a)"⟩, ⟨"coi", "22", "(4)(a)"⟩, "sub-clause (a) of clause (4) of article 22"⟩,
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "9", "(b)"⟩, ⟨"coi", "22", "(4)(a)"⟩, "sub-clause (a) of clause (4) of article 22"⟩,
  ⟨⟨"prevention-of-illicit-traffic-in-narcotic-drugs-and-psychotropic-substances-act-1988", "10", "(1)"⟩, ⟨"coi", "22", "(4)(a)"⟩, "sub-clause (a) of clause (4) of article 22"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.PreventionOfIllicitTrafficInNarcoticDrugsAndPsychotropicSubstancesAct1988
