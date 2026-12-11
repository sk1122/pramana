import IndiaLaw.CorpusKernel

namespace IndiaLaw.Gst.A.Igst
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("017", [""]),
    ("1", ["(1)", "(2)", "(3)", "(3)/proviso"]),
    ("2", ["", "(1)", "(2)", "(3)", "(3)/expl1", "(4)", "(5)", "(6)", "(6)(i)", "(6)(ii)", "(6)(iii)", "(6)(iv)", "(6)(v)", "(7)", "(8)", "(9)", "(10)", "(11)", "(11)(i)", "(11)(ii)", "(11)(iii)", "(12)", "(13)", "(14)", "(14)(a)", "(14)(b)", "(14)(c)", "(14)(d)", "(15)", "(15)(a)", "(15)(b)", "(15)(c)", "(15)(d)", "(16)", "(16)/expl1", "(17)", "(17)(i)", "(17)(ii)", "(17)(iii)", "(17)(iv)", "(17)(v)", "(17)(vi)", "(17)(vii)", "(18)", "(19)", "(20)", "(21)", "(22)", "(23)", "(24)", "(25)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)/proviso", "(2)", "(3)", "(4)", "(5)", "(5)/proviso", "(5)/proviso#2"]),
    ("6", ["(1)", "(2)", "(3)", "(3)/expl1"]),
    ("6A", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)"]),
    ("8", ["(1)", "(1)/proviso", "(1)/proviso(i)", "(1)/proviso(ii)", "(1)/proviso(iii)", "(2)", "(2)/proviso", "(2)/expl1", "(2)/expl1(i)", "(2)/expl1(ii)", "(2)/expl1(iii)", "(2)/expl2"]),
    ("9", ["", "(a)", "(b)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(ca)", "(1)/expl1", "(1)(d)", "(1)(e)", "(2)"]),
    ("11", ["", "(a)", "(b)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(ii)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)/proviso", "(3)/expl1", "(4)", "(5)", "(5)(a)", "(5)(b)", "(6)", "(7)", "(7)(a)", "(7)(b)", "(7)(b)(i)", "(7)(b)(ii)", "(7)/expl1", "(8)", "(9)", "(9)(a)", "(9)(b)", "(9)/proviso", "(9)/expl1", "(10)", "(11)", "(11)(a)", "(11)(b)", "(11)(c)", "(11)(c)(i)", "(11)(c)(ii)", "(11)(d)", "(11)/proviso", "(11)/proviso#2", "(11)/expl1", "(12)", "(12)/proviso", "(13)", "(13)(a)", "(13)(b)", "(14)"]),
    ("13", ["(1)", "(2)", "(2)/proviso", "(3)", "(3)(a)", "(3)/proviso", "(3)/proviso#2", "(3)(b)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(a)", "(8)(b)", "(8)(c)", "(8)/expl1", "(8)/expl1(a)", "(8)/expl1(b)", "(8)/expl1(c)", "(8)/expl1(d)", "(8)/expl1(d)(ii)", "(9)", "(10)", "(11)", "(12)", "(12)/expl1", "(12)/expl1(a)", "(12)/expl1(b)", "(12)/expl1(c)", "(12)/expl1(d)", "(12)/expl1(e)", "(12)/expl1(f)", "(12)/expl1(g)", "(13)"]),
    ("14", ["(1)", "(1)/proviso", "(1)/proviso(a)", "(1)/proviso(b)", "(1)/proviso(c)", "(1)/proviso(d)", "(2)", "(2)/proviso", "(2)/proviso#2"]),
    ("14A", ["(1)", "(2)", "(2)/proviso", "(2)/proviso#2", "(3)"]),
    ("15", ["", "/expl1"]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(3)/proviso", "(4)", "(4)(i)", "(4)(ii)", "(5)"]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(2)(a)", "(2)(b)", "(2)/proviso", "(2)/proviso(a)", "(2)/proviso(b)", "(2)/proviso#2", "(2A)", "(3)", "(4)", "(5)"]),
    ("17A", [""]),
    ("18", ["", "(a)", "(b)", "(c)", "/expl1"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)", "(xvi)", "(xvii)", "(xviii)", "(xix)", "(xx)", "(xxi)", "(xxii)", "(xxiii)", "(xxiv)", "(xxv)", "/proviso", "/proviso#2", "/proviso#3", "/proviso#4", "/proviso#5"]),
    ("21", ["", "/proviso", "/proviso#2", "/expl1"]),
    ("22", ["(1)", "(2)", "(3)", "(4)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(1)/proviso", "(2)"])]

/-- Integrated Goods And Services Tax Act, 2017: every section's subdivision paths, read from
    the portal's HTML (taxinformation.cbic.gov.in). Source: https://taxinformation.cbic.gov.in/content-page/explore-act/1000015. -/
def index : ActIndex := {
  id := "igst", title := "Integrated Goods And Services Tax Act, 2017",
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
    ⟨"1", "Omitted", "Integrated Goods and Services Tax (Extension to Jammu and Kashmir) Act, 2017", 20170708⟩,
    ⟨"2", "Inserted", "Integrated Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"2", "Substituted", "Finance (No. 8) Act, 2023", 20231001⟩,
    ⟨"2", "Omitted", "Finance (No. 8) Act, 2023", 20231001⟩,
    ⟨"2", "Substituted", "Integrated Goods and Services Tax (Amendment) Act, 2023", 0⟩,
    ⟨"5", "Substituted", "Integrated Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"5", "Inserted", "Integrated Goods and Services Tax (Amendment) Act, 2023", 0⟩,
    ⟨"5", "Inserted", "Finance Act (No. 2) Act, 2024", 0⟩,
    ⟨"6A", "Inserted", "Finance Act (No. 2) Act, 2024", 0⟩,
    ⟨"8", "Omitted", "Integrated Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"10", "Inserted", "Integrated Goods and Services Tax (Amendment) Act, 2023", 0⟩,
    ⟨"12", "Omitted", "Finance (No. 8) Act, 2023", 20231001⟩,
    ⟨"13", "Substituted", "Integrated Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"13", "Omitted", "Finance (No. 8) Act, 2023", 20231001⟩,
    ⟨"13", "Omitted", "Finance Act, 2026", 0⟩,
    ⟨"14A", "Inserted", "Integrated Goods and Services Tax (Amendment) Act, 2023", 0⟩,
    ⟨"16", "Inserted", "Finance Act, 2021", 20231001⟩,
    ⟨"16", "Substituted", "Finance Act, 2021", 20231001⟩,
    ⟨"16", "Inserted", "Finance Act (No. 2) Act, 2024", 0⟩,
    ⟨"17", "Inserted", "Integrated Goods and Services Tax (Amendment) Act, 2018", 20190201⟩,
    ⟨"17A", "Inserted", "Finance (No. 2) Act, 2019", 20200101⟩,
    ⟨"20", "Substituted", "Finance Act (No. 2) Act, 2024", 0⟩,
    ⟨"25", "Substituted", "Finance Act, 2020", 20200630⟩]

/-- Every amendment footnote sits in a unit of the index. -/
theorem amendments_placed : amendments.all (fun a => index.has a.sec) = true := by decide +kernel

end IndiaLaw.Gst.A.Igst
