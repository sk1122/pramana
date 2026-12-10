import IndiaLaw.Corpus.R.JamiaMilliaIslamiaAct1988

namespace IndiaLaw.Corpus.R.JamiaMilliaIslamiaAct1988
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"jamia-millia-islamia-act-1988", "2", "(o)"⟩, ⟨"university-grants-commission-act-1956", "3", ""⟩, "section 3 of the University Grants Commission Act, 1956"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "5", "(4)"⟩, ⟨"jamia-millia-islamia-act-1988", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "24", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "24", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "24", "(5)"⟩, ⟨"jamia-millia-islamia-act-1988", "24", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "29", "(3)"⟩, ⟨"jamia-millia-islamia-act-1988", "29", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "29", "(4)"⟩, ⟨"jamia-millia-islamia-act-1988", "29", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "30", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "29", "(2)"⟩, "sub-sections (2), (3) and (4) of section 29"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "30", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "29", "(3)"⟩, "sub-sections (2), (3) and (4) of section 29"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "30", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "29", "(4)"⟩, "sub-sections (2), (3) and (4) of section 29"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(3)"⟩, ⟨"jamia-millia-islamia-act-1988", "24", ""⟩, "section 24"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(4)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(3)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(3)(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(3)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(4)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(3)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(1)(iii)"⟩, "sub-clause (iii) or sub-clause (iv) of clause (1)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(3)"⟩, ⟨"jamia-millia-islamia-act-1988", "41", "(1)(iv)"⟩, "sub-clause (iii) or sub-clause (iv) of clause (1)"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "25", ""⟩, "section 25"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "41", "(2)"⟩, ⟨"jamia-millia-islamia-act-1988", "25", "(1)(p)"⟩, "clause (p) of sub-section (1) thereof"⟩,
  ⟨⟨"jamia-millia-islamia-act-1988", "44", "(i)"⟩, ⟨"university-grants-commission-act-1956", "3", ""⟩, "section 3 of the University Grants Commission Act, 1956"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.JamiaMilliaIslamiaAct1988
