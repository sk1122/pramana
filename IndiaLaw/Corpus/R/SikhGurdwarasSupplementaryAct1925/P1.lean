import IndiaLaw.Corpus.R.SikhGurdwarasSupplementaryAct1925

namespace IndiaLaw.Corpus.R.SikhGurdwarasSupplementaryAct1925
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sikh-gurdwaras-supplementary-act-1925", "3", ""⟩, ⟨"sikh-gurdwaras-supplementary-act-1925", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SikhGurdwarasSupplementaryAct1925
