import IndiaLaw.Corpus.R.VanSanrakshanEvamSamvardhanAdhiniyam1980

namespace IndiaLaw.Corpus.R.VanSanrakshanEvamSamvardhanAdhiniyam1980
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(1)(b)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(2)(b)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(1)(a)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(2)(b)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(3)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "1A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "2A", ""⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "2", ""⟩, "section 2"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "2A", ""⟩, ⟨"national-green-tribunal-act-2010", "3", ""⟩, "section 3 of the National Green Tribunal Act, 2010"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "2A", "(i)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "2", ""⟩, "section 2"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "3A", ""⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "2", ""⟩, "section 2"⟩,
  ⟨⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "3B", "(2)"⟩, ⟨"van-sanrakshan-evam-samvardhan-adhiniyam-1980", "3B", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.VanSanrakshanEvamSamvardhanAdhiniyam1980
