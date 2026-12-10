import IndiaLaw.Constitution.Index

/-! income-tax-act-2025: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.IncomeTaxAct2025
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"income-tax-act-2025", "2", "(52)"⟩, ⟨"coi", "1", ""⟩, "article 1"⟩,
  ⟨⟨"income-tax-act-2025", "19", "(1)"⟩, ⟨"coi", "276", "(2)"⟩, "article 276(2)"⟩,
  ⟨⟨"income-tax-act-2025", "375", "(1)(b)(v)"⟩, ⟨"coi", "136", ""⟩, "article 136"⟩,
  ⟨⟨"income-tax-act-2025", "375", "(7)(c)"⟩, ⟨"coi", "136", ""⟩, "article 136"⟩,
  ⟨⟨"income-tax-act-2025", "376", "(1)(b)"⟩, ⟨"coi", "136", ""⟩, "article 136"⟩,
  ⟨⟨"income-tax-act-2025", "417", ""⟩, ⟨"coi", "258", "(1)"⟩, "article 258(1)"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.IncomeTaxAct2025
