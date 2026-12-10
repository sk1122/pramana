import IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentAct1948

namespace IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentAct1948
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "2", "(a)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "5A", ""⟩, "section 5A"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(1)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "3", "(3)"⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(2)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(5)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(6)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(6)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "4", "(2)"⟩, ⟨"general-clauses-act-1897", "23", ""⟩, "section 23 of the General Clauses Act, 1897"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "4", "(2)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "5", "(1)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "4", ""⟩, "section 4"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(1)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "6A", ""⟩, "section 6A"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(2)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(3)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "6B", "(3)(a)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "5", ""⟩, "section 5"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "8", "(2)(g)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(1)"⟩, "sub-section (1) of section 3A"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "8", "(2)(gb)"⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "3A", "(2)"⟩, "sub-section (2) of section 3A"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "9", ""⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "4", ""⟩, "section 4"⟩,
  ⟨⟨"dock-workers-regulation-of-employment-act-1948", "9", ""⟩, ⟨"dock-workers-regulation-of-employment-act-1948", "5A", ""⟩, "section 5A"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DockWorkersRegulationOfEmploymentAct1948
