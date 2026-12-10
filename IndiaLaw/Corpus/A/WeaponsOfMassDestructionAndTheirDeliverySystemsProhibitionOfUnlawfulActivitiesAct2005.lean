import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WeaponsOfMassDestructionAndTheirDeliverySystemsProhibitionOfUnlawfulActivitiesAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(5)"]),
    ("4", ["", "(a)", "(a)(i)", "(b)", "(c)", "(c)(i)", "(a)#2", "(b)#2", "(c)#2", "(c)(ii)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(j)(i)", "(k)", "(l)", "(l)(i)", "(l)(ii)", "(m)", "(n)", "(o)", "(p)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("12A", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)", "(3)"]),
    ("13", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(2)(a)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("27", ["(1)", "(2)"])]


/-- Weapons of Mass Destruction and Their Delivery Systems Prohibition of Unlawful Activities Act, 2005: every section's subdivision paths. Source: India Code the-weapons-of-mass-destruction-and-their-delivery-systems-prohibition-of-unlawful-activities-act-2005. -/
def index : ActIndex := {
  id := "weapons-of-mass-destruction-and-their-delivery-systems-prohibition-of-unlawful-activities-act-2005", title := "Weapons of Mass Destruction and Their Delivery Systems Prohibition of Unlawful Activities Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.WeaponsOfMassDestructionAndTheirDeliverySystemsProhibitionOfUnlawfulActivitiesAct2005
