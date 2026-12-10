import IndiaLaw.Corpus.R.NagaHillsTuensangAreaAct1957

namespace IndiaLaw.Corpus.R.NagaHillsTuensangAreaAct1957
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"naga-hills-tuensang-area-act-1957", "6", ""⟩, ⟨"naga-hills-tuensang-area-act-1957", "4", ""⟩, "section 4"⟩,
  ⟨⟨"naga-hills-tuensang-area-act-1957", "7", ""⟩, ⟨"naga-hills-tuensang-area-act-1957", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NagaHillsTuensangAreaAct1957
