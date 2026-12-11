import IndiaLaw.CorpusKernel

namespace IndiaLaw.Gst.A.Igstr
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(c)(i)", "(c)(ii)", "(d)", "(d)(i)", "(d)(ii)", "(e)", "(f)", "(f)(i)", "(f)(ii)", "(f)(iii)", "(f)(iv)", "(g)", "(h)", "(i)", "(ii)", "(iii)", "(iv)", "(iv)(i)", "(a)#2", "(b)#2", "(c)#2", "(d)#2"]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(d)(i)", "(d)(ii)", "(d)(iii)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)"]),
    ("7", ["", "(i)", "(ii)", "(iii)"]),
    ("8", [""]),
    ("9", [""])]

/-- Integrated Goods and Services Tax Rules, 2017: every rule's subdivision paths, read from
    the portal's HTML (taxinformation.cbic.gov.in). Source: taxinformation.cbic.gov.in. -/
def index : ActIndex := {
  id := "igstr", title := "Integrated Goods and Services Tax Rules, 2017",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- An amendment footnote on the portal: the unit it sits in, what was done, by which instrument, and from when
    (yyyymmdd; 0 where the footnote gives no date). -/
structure Amendment where
  sec : String
  action : String
  by_ : String
  wef : Nat
  deriving Repr

def amendments : List Amendment := [
    ⟨"3", "Inserted", "", 20170701⟩,
    ⟨"3", "Inserted", "", 20190101⟩,
    ⟨"4", "Inserted", "", 20190101⟩,
    ⟨"5", "Inserted", "", 20190101⟩,
    ⟨"6", "Inserted", "", 20190101⟩,
    ⟨"7", "Inserted", "", 20190101⟩,
    ⟨"8", "Inserted", "", 20190101⟩,
    ⟨"9", "Inserted", "", 20190101⟩]

/-- Every amendment footnote sits in a unit of the index. -/
theorem amendments_placed : amendments.all (fun a => index.has a.sec) = true := by decide +kernel

end IndiaLaw.Gst.A.Igstr
