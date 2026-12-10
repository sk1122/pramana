import IndiaLaw.Corpus.R.ReligiousEndowmentsAct1863

namespace IndiaLaw.Corpus.R.ReligiousEndowmentsAct1863
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"religious-endowments-act-1863", "2", ""⟩, ⟨"religious-endowments-act-1863", "22", ""⟩, "Section 22"⟩,
  ⟨⟨"religious-endowments-act-1863", "2", ""⟩, ⟨"religious-endowments-act-1863", "10", ""⟩, "section 10"⟩,
  ⟨⟨"religious-endowments-act-1863", "6", ""⟩, ⟨"religious-endowments-act-1863", "4", ""⟩, "section 4"⟩,
  ⟨⟨"religious-endowments-act-1863", "7", ""⟩, ⟨"religious-endowments-act-1863", "3", ""⟩, "section 3"⟩,
  ⟨⟨"religious-endowments-act-1863", "7", ""⟩, ⟨"religious-endowments-act-1863", "21", ""⟩, "section 21"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ReligiousEndowmentsAct1863
