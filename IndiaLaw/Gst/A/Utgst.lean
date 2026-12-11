import IndiaLaw.CorpusKernel

namespace IndiaLaw.Gst.A.Utgst
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)", "(3)/proviso"]),
    ("2", ["", "(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(ii)", "(8)(iii)", "(8)(iv)", "(8)(v)", "(8)(vi)", "(8)/expl1", "(9)", "(10)"]),
    ("3", ["", "/proviso"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)/proviso", "(5)/proviso#2"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(4)/expl1"]),
    ("8A", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)"]),
    ("9", ["", "(a)", "(b)", "/proviso", "(c)"]),
    ("9A", [""]),
    ("9B", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("15", ["(1)", "(1)/proviso", "(2)", "(2)(i)", "(2)(ii)", "(3)"]),
    ("16", ["(1)", "(1)/proviso", "(2)", "(2)(i)", "(2)(ii)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(1)/proviso", "(1)/proviso(i)", "(1)/proviso(ii)", "(1)/proviso(iii)", "(1)/proviso#2", "(1)/proviso#3", "(2)", "(2)/proviso", "(2)/expl1", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)", "(3)/proviso", "(4)", "(4)(a)", "(4)(b)", "(5)", "(5)/proviso", "(5)/proviso#2", "(6)", "(6)(i)", "(6)(ii)", "(6)(iii)", "(6)(iv)", "(6)(v)", "(7)"]),
    ("19", ["(1)", "(1)/proviso", "(1)/proviso#2", "(2)", "(2)/proviso", "(2)/proviso#2", "(2)/proviso#3", "(3)", "(3)/proviso", "(3)/proviso#2", "(3)/proviso#3", "(4)"]),
    ("20", ["(1)", "(1)/proviso", "(2)", "(2)(a)", "(2)(b)", "(2)/proviso", "(3)", "(3)/proviso", "(3)/proviso#2", "(4)", "(4)/proviso", "(4)/proviso#2", "(5)", "(5)(a)", "(5)/proviso", "(5)(b)", "(6)", "(6)(a)", "(6)(b)", "(7)", "(7)(a)", "(7)(b)", "(8)", "(8)(a)", "(8)(b)", "(9)", "(10)", "(10)(a)", "(10)(b)", "(10)(c)", "(11)", "(11)/proviso", "(11)/proviso#2", "(11)/proviso#3", "(12)", "(12)/expl1"]),
    ("21", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)", "(xvi)", "(xvii)", "(xviii)", "(xix)", "(xx)", "(xxi)", "(xxii)", "(xxiii)", "(xxiv)", "(xxv)", "(xxvi)", "(xxvii)", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(b)(v)", "(b)(vi)", "(b)(vii)"]),
    ("22", ["(1)", "(2)", "(3)", "(4)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(1)/proviso", "(2)"])]

/-- Union Territory Goods And Services Tax Act, 2017: every section's subdivision paths, read from
    the portal's HTML (taxinformation.cbic.gov.in). Source: https://taxinformation.cbic.gov.in/content-page/explore-act/1000016. -/
def index : ActIndex := {
  id := "utgst", title := "Union Territory Goods And Services Tax Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- An amendment footnote on the portal: the unit it sits in, what was done, by which instrument, and from when
    (yyyymmdd; 0 where the footnote gives no date). -/
structure Amendment where
  sec : String
  action : String
  by_ : String
  wef : Nat
  deriving Repr

def amendments : List Amendment := [
    ⟨"1", "Substituted", "e Act, 2020", 0⟩,
    ⟨"2", "Substituted", "e Act, 2020", 0⟩,
    ⟨"7", "Substituted", "Union Territory Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"7", "Substituted", "Finance Act (No. 2) Act, 2024", 0⟩,
    ⟨"8A", "Inserted", "Finance Act (No. 2) Act, 2024", 0⟩,
    ⟨"9", "Inserted", "Union Territory Goods and Services Tax(Amendment) Act, 2018", 20190201⟩,
    ⟨"9A", "Inserted", "Union Territory Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"9B", "Inserted", "Union Territory Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"26", "Substituted", "Finance Act, 2020", 0⟩]

/-- Every amendment footnote sits in a unit of the index. -/
theorem amendments_placed : amendments.all (fun a => index.has a.sec) = true := by decide +kernel

end IndiaLaw.Gst.A.Utgst
