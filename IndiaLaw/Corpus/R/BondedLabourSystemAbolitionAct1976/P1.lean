import IndiaLaw.Corpus.R.BondedLabourSystemAbolitionAct1976

namespace IndiaLaw.Corpus.R.BondedLabourSystemAbolitionAct1976
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"bonded-labour-system-abolition-act-1976", "6", "(6)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "6", "(4)"⟩, "sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "6", "(6)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "6", "(5)"⟩, "sub-section (4) or sub-section (5)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "6", "(7)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "6", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "7", "(2)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "8", "(2)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "9", "(2)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "9", "(3)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "9", "(3)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "11", ""⟩, ⟨"bonded-labour-system-abolition-act-1976", "10", ""⟩, "section 10"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "12", ""⟩, ⟨"bonded-labour-system-abolition-act-1976", "10", ""⟩, "section 10"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "13", "(3)(f)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "10", ""⟩, "section 10"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "23", "(2)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "23", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "26", "(2)(a)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "6", "(4)"⟩, "sub-section (4), or sub-section (5), of section 6"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "26", "(2)(a)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "6", "(5)"⟩, "sub-section (4), or sub-section (5), of section 6"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "26", "(2)(a)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "6", "(6)"⟩, "sub-section (6) of that section"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "26", "(2)(b)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "6", "(6)"⟩, "sub-section (6) of section 6"⟩,
  ⟨⟨"bonded-labour-system-abolition-act-1976", "26", "(2)(c)"⟩, ⟨"bonded-labour-system-abolition-act-1976", "14", "(1)(a)"⟩, "clause (a) of sub-section (1) of section 14"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BondedLabourSystemAbolitionAct1976
