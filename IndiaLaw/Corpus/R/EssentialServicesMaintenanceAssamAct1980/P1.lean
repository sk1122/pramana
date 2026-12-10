import IndiaLaw.Corpus.R.EssentialServicesMaintenanceAssamAct1980

namespace IndiaLaw.Corpus.R.EssentialServicesMaintenanceAssamAct1980
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"essential-services-maintenance-assam-act-1980", "2", "(2)"⟩, ⟨"essential-services-maintenance-assam-act-1980", "2", "(1)(b)(v)"⟩, "sub-clause (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"essential-services-maintenance-assam-act-1980", "3", "(2)"⟩, ⟨"essential-services-maintenance-assam-act-1980", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"essential-services-maintenance-assam-act-1980", "3", "(3)"⟩, ⟨"essential-services-maintenance-assam-act-1980", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"essential-services-maintenance-assam-act-1980", "3", "(4)"⟩, ⟨"essential-services-maintenance-assam-act-1980", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.EssentialServicesMaintenanceAssamAct1980
