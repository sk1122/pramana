import IndiaLaw.Corpus.R.ProtectionOfInterestsInAircraftObjectsAct2025

namespace IndiaLaw.Corpus.R.ProtectionOfInterestsInAircraftObjectsAct2025
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "2", "(1)(m)"⟩, ⟨"bharatiya-vayuyan-adhiniyam-2024", "3", ""⟩, "section 3 of the Bharatiya Vayuyan Adhiniyam, 2024"⟩,
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "4", ""⟩, ⟨"protection-of-interests-in-aircraft-objects-act-2025", "3", ""⟩, "section 3"⟩,
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "10", "(2)(a)"⟩, ⟨"protection-of-interests-in-aircraft-objects-act-2025", "4", ""⟩, "section 4"⟩,
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "10", "(2)(b)"⟩, ⟨"protection-of-interests-in-aircraft-objects-act-2025", "5", "(1)"⟩, "sub-sections (1) and (2) of section 5"⟩,
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "10", "(2)(b)"⟩, ⟨"protection-of-interests-in-aircraft-objects-act-2025", "5", "(2)"⟩, "sub-sections (1) and (2) of section 5"⟩,
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "12", "(2)"⟩, ⟨"protection-of-interests-in-aircraft-objects-act-2025", "2", "(1)(e)"⟩, "clause (e) of sub-section (1) of section 2"⟩,
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "12", "(2)(c)"⟩, ⟨"protection-of-interests-in-aircraft-objects-act-2025", "2", "(1)(i)"⟩, "clause (i) of sub-section (1) of section 2"⟩,
  ⟨⟨"protection-of-interests-in-aircraft-objects-act-2025", "12", "(2)(a)"⟩, ⟨"protection-of-interests-in-aircraft-objects-act-2025", "2", "(1)(m)"⟩, "clause (m) of sub-section (1) of section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ProtectionOfInterestsInAircraftObjectsAct2025
