import IndiaLaw.Corpus.R.AllIndiaServicesAct1951

namespace IndiaLaw.Corpus.R.AllIndiaServicesAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"all-india-services-act-1951", "2", ""⟩, ⟨"all-india-services-act-1951", "2A", ""⟩, "section 2A"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AllIndiaServicesAct1951
