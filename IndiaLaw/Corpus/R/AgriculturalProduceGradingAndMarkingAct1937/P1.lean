import IndiaLaw.Corpus.R.AgriculturalProduceGradingAndMarkingAct1937

namespace IndiaLaw.Corpus.R.AgriculturalProduceGradingAndMarkingAct1937
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"agricultural-produce-grading-and-marking-act-1937", "3", "(2)(e)"⟩, ⟨"agricultural-produce-grading-and-marking-act-1937", "3", "(2)(d)"⟩, "clause (d)"⟩,
  ⟨⟨"agricultural-produce-grading-and-marking-act-1937", "4", "(2)"⟩, ⟨"agricultural-produce-grading-and-marking-act-1937", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"agricultural-produce-grading-and-marking-act-1937", "5", ""⟩, ⟨"agricultural-produce-grading-and-marking-act-1937", "3", ""⟩, "section 3"⟩,
  ⟨⟨"agricultural-produce-grading-and-marking-act-1937", "6", "(2)"⟩, ⟨"agricultural-produce-grading-and-marking-act-1937", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"agricultural-produce-grading-and-marking-act-1937", "6", "(3)"⟩, ⟨"agricultural-produce-grading-and-marking-act-1937", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"agricultural-produce-grading-and-marking-act-1937", "7", ""⟩, ⟨"agricultural-produce-grading-and-marking-act-1937", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AgriculturalProduceGradingAndMarkingAct1937
