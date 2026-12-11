import IndiaLaw.CorpusKernel

namespace IndiaLaw.Gst.A.Compr
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(b)", "(1)(c)"])]

/-- Goods and Services Tax Compensation Cess Rules, 2017: every rule's subdivision paths, read from
    the portal's HTML (taxinformation.cbic.gov.in). Source: taxinformation.cbic.gov.in. -/
def index : ActIndex := {
  id := "compr", title := "Goods and Services Tax Compensation Cess Rules, 2017",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- An amendment footnote on the portal: the unit it sits in, what was done, by which instrument, and from when
    (yyyymmdd; 0 where the footnote gives no date). -/
structure Amendment where
  sec : String
  action : String
  by_ : String
  wef : Nat
  deriving Repr

def amendments : List Amendment := [
]

/-- Every amendment footnote sits in a unit of the index. -/
theorem amendments_placed : amendments.all (fun a => index.has a.sec) = true := by decide +kernel

end IndiaLaw.Gst.A.Compr
