import IndiaLaw.Corpus.R.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007

namespace IndiaLaw.Corpus.R.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-rural-employment-guarantee-extension-to-jammu-and-kashmir-act-2007", "2", "(2)"⟩, ⟨"national-rural-employment-guarantee-extension-to-jammu-and-kashmir-act-2007", "1", "(2)"⟩, "sub-section (2) of section 1"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalRuralEmploymentGuaranteeExtensionToJammuAndKashmirAct2007
