import IndiaLaw.Corpus.R.BhopalGasLeakDisasterProcessingOfClaimsAct1985

namespace IndiaLaw.Corpus.R.BhopalGasLeakDisasterProcessingOfClaimsAct1985
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "2", "(d)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "6", ""⟩, "section 6"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "2", "(f)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", ""⟩, "section 9"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "2", "(f)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "2", "(b)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "2", "(f)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "2", "(c)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "3", "(2)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "3", "(3)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "4", ""⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "3", ""⟩, "section 3"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "5", "(2)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "5", "(1)(f)"⟩, "clause (f) of sub-section (1)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "6", "(3)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "5", ""⟩, "section 5"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "7", ""⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", ""⟩, "section 9"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "8", "(2)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(e)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(d)"⟩, "clause (d)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(h)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(e)"⟩, "clauses(e) and (f)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(h)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(f)"⟩, "clauses(e) and (f)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(i)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "3", ""⟩, "section (3)"⟩,
  ⟨⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(2)(i)"⟩, ⟨"bhopal-gas-leak-disaster-processing-of-claims-act-1985", "9", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BhopalGasLeakDisasterProcessingOfClaimsAct1985
