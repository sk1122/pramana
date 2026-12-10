import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AgriculturalProduceGradingAndMarkingAct1937
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(j)(i)", "(j)(ii)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("4", ["(1)", "(2)", "(1)#2", "(2)#2"]),
    ("5", [""]),
    ("6", ["", "(1)", "(2)", "(3)", "(4)", "(4)(a)"]),
    ("7", [""])]


/-- Agricultural Produce Grading and Marking Act, 1937: every section's subdivision paths. Source: India Code the-agricultural-produce-grading-and-marking-act-1937. -/
def index : ActIndex := {
  id := "agricultural-produce-grading-and-marking-act-1937", title := "Agricultural Produce Grading and Marking Act, 1937",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AgriculturalProduceGradingAndMarkingAct1937
