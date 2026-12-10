import IndiaLaw.Corpus.R.MangrolAndManavadarAdministrationOfPropertyAct1949

namespace IndiaLaw.Corpus.R.MangrolAndManavadarAdministrationOfPropertyAct1949
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"mangrol-and-manavadar-administration-of-property-act-1949", "4", ""⟩, ⟨"mangrol-and-manavadar-administration-of-property-act-1949", "3", ""⟩, "section 3"⟩,
  ⟨⟨"mangrol-and-manavadar-administration-of-property-act-1949", "6", "(2)"⟩, ⟨"mangrol-and-manavadar-administration-of-property-act-1949", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"mangrol-and-manavadar-administration-of-property-act-1949", "8", "(2)"⟩, ⟨"mangrol-and-manavadar-administration-of-property-act-1949", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"mangrol-and-manavadar-administration-of-property-act-1949", "12", "(2)"⟩, ⟨"mangrol-and-manavadar-administration-of-property-act-1949", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MangrolAndManavadarAdministrationOfPropertyAct1949
