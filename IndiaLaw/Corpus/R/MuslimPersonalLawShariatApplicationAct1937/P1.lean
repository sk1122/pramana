import IndiaLaw.Corpus.R.MuslimPersonalLawShariatApplicationAct1937

namespace IndiaLaw.Corpus.R.MuslimPersonalLawShariatApplicationAct1937
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"muslim-personal-law-shariat-application-act-1937", "2", ""⟩, ⟨"muslim-personal-law-shariat-application-act-1937", "2", ""⟩, "section 2"⟩,
  ⟨⟨"muslim-personal-law-shariat-application-act-1937", "3", "(1)(a)"⟩, ⟨"muslim-personal-law-shariat-application-act-1937", "2", ""⟩, "section 2"⟩,
  ⟨⟨"muslim-personal-law-shariat-application-act-1937", "3", "(2)"⟩, ⟨"muslim-personal-law-shariat-application-act-1937", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"muslim-personal-law-shariat-application-act-1937", "6", "(2)"⟩, ⟨"madras-civil-courts-act-1873", "16", ""⟩, "Section 16 of the Madras Civil Courts Act, 1873"⟩,
  ⟨⟨"muslim-personal-law-shariat-application-act-1937", "6", "(4)"⟩, ⟨"oudh-laws-act-1876", "3", ""⟩, "Section 3 of the Oudh Laws Act, 1876"⟩,
  ⟨⟨"muslim-personal-law-shariat-application-act-1937", "6", "(5)"⟩, ⟨"punjab-laws-act-1872", "5", ""⟩, "Section 5 of the Punjab Laws Act, 1872"⟩,
  ⟨⟨"muslim-personal-law-shariat-application-act-1937", "6", "(6)"⟩, ⟨"muslim-personal-law-shariat-application-act-1937", "4", ""⟩, "Section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MuslimPersonalLawShariatApplicationAct1937
