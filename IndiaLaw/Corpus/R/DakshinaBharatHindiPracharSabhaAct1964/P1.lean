import IndiaLaw.Corpus.R.DakshinaBharatHindiPracharSabhaAct1964

namespace IndiaLaw.Corpus.R.DakshinaBharatHindiPracharSabhaAct1964
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(2)"⟩, ⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(3)"⟩, ⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(5)"⟩, ⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(6)"⟩, ⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(7)"⟩, ⟨"dakshina-bharat-hindi-prachar-sabha-act-1964", "7", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DakshinaBharatHindiPracharSabhaAct1964
