import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ChildAndAdolescentLabourProhibitionAndRegulationAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)#2", "(2)(c)"]),
    ("3A", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["", "(a)", "(b)", "(c)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(2)(s)", "(2)(t)", "(2)(u)", "(2)(v)", "(2)(w)"]),
    ("14", ["(1)", "(1A)", "(1B)", "(2)", "(2A)", "(3)", "(3)(ii)"]),
    ("14A", ["", "(1)", "(2)", "(3)", "(4)"]),
    ("14C", [""]),
    ("14D", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", [""]),
    ("17A", ["", "(ii)"]),
    ("17B", [""]),
    ("18", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(d)", "(2)(e)", "(2)(g)", "(2)(h)"]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(2)", "(2)#2", "(3)"])]


/-- Child and Adolescent Labour Prohibition and Regulation Act, 1986: every section's subdivision paths. Source: India Code the-child-and-adolescent-labour-prohibition-and-regulation-act-1986. -/
def index : ActIndex := {
  id := "child-and-adolescent-labour-prohibition-and-regulation-act-1986", title := "Child and Adolescent Labour Prohibition and Regulation Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ChildAndAdolescentLabourProhibitionAndRegulationAct1986
