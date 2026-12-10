import IndiaLaw.Corpus.R.PensionsAct1871

namespace IndiaLaw.Corpus.R.PensionsAct1871
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"pensions-act-1871", "1", ""⟩, ⟨"pensions-act-1871", "1", ""⟩, "section 1"⟩,
  ⟨⟨"pensions-act-1871", "5", ""⟩, ⟨"pensions-act-1871", "5", ""⟩, "section 5"⟩,
  ⟨⟨"pensions-act-1871", "7", ""⟩, ⟨"pensions-act-1871", "4", ""⟩, "sections 4 and 6"⟩,
  ⟨⟨"pensions-act-1871", "7", ""⟩, ⟨"pensions-act-1871", "6", ""⟩, "sections 4 and 6"⟩,
  ⟨⟨"pensions-act-1871", "8", ""⟩, ⟨"pensions-act-1871", "8", ""⟩, "section 8"⟩,
  ⟨⟨"pensions-act-1871", "9", ""⟩, ⟨"pensions-act-1871", "4", ""⟩, "sections 4 and 8"⟩,
  ⟨⟨"pensions-act-1871", "9", ""⟩, ⟨"pensions-act-1871", "8", ""⟩, "sections 4 and 8"⟩,
  ⟨⟨"pensions-act-1871", "12", ""⟩, ⟨"pensions-act-1871", "11", ""⟩, "section 11"⟩,
  ⟨⟨"pensions-act-1871", "12A", ""⟩, ⟨"pensions-act-1871", "12", ""⟩, "section 12"⟩,
  ⟨⟨"pensions-act-1871", "12A", "(a)"⟩, ⟨"pensions-act-1871", "11", ""⟩, "section 11"⟩,
  ⟨⟨"pensions-act-1871", "14", ""⟩, ⟨"pensions-act-1871", "6", ""⟩, "section 6"⟩,
  ⟨⟨"pensions-act-1871", "14", ""⟩, ⟨"pensions-act-1871", "14", ""⟩, "section 14"⟩,
  ⟨⟨"pensions-act-1871", "15", "(a)"⟩, ⟨"pensions-act-1871", "12A", ""⟩, "section 12A"⟩,
  ⟨⟨"pensions-act-1871", "15", "(b)"⟩, ⟨"pensions-act-1871", "12A", ""⟩, "section 12A"⟩,
  ⟨⟨"pensions-act-1871", "16", ""⟩, ⟨"pensions-act-1871", "14", ""⟩, "section 14"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PensionsAct1871
