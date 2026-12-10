import IndiaLaw.Corpus.R.HighCourtAtBombayExtensionOfJurisdictionToGoaDamanAndDiuAct1981

namespace IndiaLaw.Corpus.R.HighCourtAtBombayExtensionOfJurisdictionToGoaDamanAndDiuAct1981
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"high-court-at-bombay-extension-of-jurisdiction-to-goa-daman-and-diu-act-1981", "7", "(2)"⟩, ⟨"high-court-at-bombay-extension-of-jurisdiction-to-goa-daman-and-diu-act-1981", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"high-court-at-bombay-extension-of-jurisdiction-to-goa-daman-and-diu-act-1981", "8", ""⟩, ⟨"high-court-at-bombay-extension-of-jurisdiction-to-goa-daman-and-diu-act-1981", "7", ""⟩, "section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.HighCourtAtBombayExtensionOfJurisdictionToGoaDamanAndDiuAct1981
