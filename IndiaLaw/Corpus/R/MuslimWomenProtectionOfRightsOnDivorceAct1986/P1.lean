import IndiaLaw.Corpus.R.MuslimWomenProtectionOfRightsOnDivorceAct1986

namespace IndiaLaw.Corpus.R.MuslimWomenProtectionOfRightsOnDivorceAct1986
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "3", "(3)"⟩, ⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "3", "(4)"⟩, ⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "3", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "4", "(2)"⟩, ⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "5", ""⟩, ⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "6", "(2)(a)"⟩, ⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "5", ""⟩, "section 5"⟩,
  ⟨⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "7", ""⟩, ⟨"muslim-women-protection-of-rights-on-divorce-act-1986", "5", ""⟩, "section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MuslimWomenProtectionOfRightsOnDivorceAct1986
