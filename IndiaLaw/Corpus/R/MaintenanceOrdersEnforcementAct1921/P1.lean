import IndiaLaw.Corpus.R.MaintenanceOrdersEnforcementAct1921

namespace IndiaLaw.Corpus.R.MaintenanceOrdersEnforcementAct1921
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"maintenance-orders-enforcement-act-1921", "2", ""⟩, ⟨"maintenance-orders-enforcement-act-1921", "3", ""⟩, "section 3"⟩,
  ⟨⟨"maintenance-orders-enforcement-act-1921", "6", "(5)"⟩, ⟨"maintenance-orders-enforcement-act-1921", "3", ""⟩, "section 3"⟩,
  ⟨⟨"maintenance-orders-enforcement-act-1921", "7", "(2)"⟩, ⟨"maintenance-orders-enforcement-act-1921", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"maintenance-orders-enforcement-act-1921", "12", "(2)"⟩, ⟨"maintenance-orders-enforcement-act-1921", "12", ""⟩, "Section12"⟩,
  ⟨⟨"maintenance-orders-enforcement-act-1921", "12", "(2)"⟩, ⟨"maintenance-orders-enforcement-act-1921", "12", "(1)"⟩, "sub-section (1) thereof"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MaintenanceOrdersEnforcementAct1921
