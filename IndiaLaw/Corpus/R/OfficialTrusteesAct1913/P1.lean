import IndiaLaw.Corpus.R.OfficialTrusteesAct1913

namespace IndiaLaw.Corpus.R.OfficialTrusteesAct1913
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"official-trustees-act-1913", "8", "(3)"⟩, ⟨"official-trustees-act-1913", "3", ""⟩, "section (3)"⟩,
  ⟨⟨"official-trustees-act-1913", "15", "(2)"⟩, ⟨"official-trustees-act-1913", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"official-trustees-act-1913", "30", "(2)(h)"⟩, ⟨"official-trustees-act-1913", "20", ""⟩, "section 20"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.OfficialTrusteesAct1913
