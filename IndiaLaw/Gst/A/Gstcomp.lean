import IndiaLaw.CorpusKernel

namespace IndiaLaw.Gst.A.Gstcomp
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(g)(i)", "(1)(g)(ii)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(m)(i)", "(1)(m)(ii)", "(1)(n)", "(1)(o)", "(1)(p)", "(1)(q)", "(1)(r)", "(1)(s)", "(2)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)/proviso", "(1)/proviso(a)", "(1)/proviso(b)", "(1)/proviso(c)", "(1)/proviso(d)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(2)/proviso", "(3)", "(3)(a)", "(3)(b)", "(3)(b)(i)", "(3)(b)(ii)", "(3)(b)(iii)", "(3)(c)", "(4)", "(4)(a)", "(4)(b)", "(4)(b)(i)", "(4)(b)(ii)", "(4)(b)(iii)", "(4)(c)", "(5)", "(6)"]),
    ("8", ["(1)", "(1)/proviso", "(2)", "(2)/proviso", "(2)/proviso#2"]),
    ("8A", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)", "(3A)", "(3A)/proviso", "(4)", "(5)"]),
    ("11", ["(1)", "(2)", "(2)/proviso"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("13", [""]),
    ("14", ["(1)", "(1)/proviso", "(2)"])]

/-- Goods And Services Tax (Compensation To States) Act, 2017: every section's subdivision paths, read from
    the portal's HTML (taxinformation.cbic.gov.in). Source: https://taxinformation.cbic.gov.in/content-page/explore-act/1000013. -/
def index : ActIndex := {
  id := "gstcomp", title := "Goods And Services Tax (Compensation To States) Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- An amendment footnote on the portal: the unit it sits in, what was done, by which instrument, and from when
    (yyyymmdd; 0 where the footnote gives no date). -/
structure Amendment where
  sec : String
  action : String
  by_ : String
  wef : Nat
  deriving Repr

def amendments : List Amendment := [
    ⟨"7", "Substituted", "Goods and Services (Compensation to States) Amendment Act, 2018", 20190201⟩,
    ⟨"8A", "Inserted", "Finance Act (No. 2) Act, 2024", 0⟩,
    ⟨"10", "Inserted", "Goods and Services Tax (Compensation to States) Amendment Act, 2018", 20190201⟩,
    ⟨"14", "Substituted", "Finance Act, 2020", 20200327⟩]

/-- Every amendment footnote sits in a unit of the index. -/
theorem amendments_placed : amendments.all (fun a => index.has a.sec) = true := by decide +kernel

end IndiaLaw.Gst.A.Gstcomp
