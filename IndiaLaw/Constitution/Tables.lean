import IndiaLaw.Constitution.Index

/-! The First Schedule's tables (article 1: "The States and the territories thereof shall be as specified in the
    First Schedule") and the Fourth Schedule's allocation of seats in the Council of States (article 80(2)), read
    from the official text by tools/load_constitution.py. -/
namespace IndiaLaw.Constitution.Tables

/-- First Schedule, Part I: the States, by entry number. -/
def states : List (Nat × String) := [
  (1, "Andhra Pradesh"),
  (2, "Assam"),
  (3, "Bihar"),
  (4, "Gujarat"),
  (5, "Keralam"),
  (6, "Madhya Pradesh"),
  (7, "Tamil Nadu"),
  (8, "Maharashtra"),
  (9, "Karnataka"),
  (10, "Odisha"),
  (11, "Punjab"),
  (12, "Rajasthan"),
  (13, "Uttar Pradesh"),
  (14, "West Bengal"),
  (15, "Nagaland"),
  (16, "Haryana"),
  (17, "Himachal Pradesh"),
  (18, "Manipur"),
  (19, "Tripura"),
  (20, "Meghalaya"),
  (21, "Sikkim"),
  (22, "Mizoram"),
  (23, "Arunachal Pradesh"),
  (24, "Goa"),
  (25, "Chhattisgarh"),
  (26, "Uttarakhand"),
  (27, "Jharkhand"),
  (28, "Telangana")]

/-- First Schedule, Part II: the Union territories, by entry number (entries printed as omitted are left out). -/
def unionTerritories : List (Nat × String) := [
  (1, "Delhi"),
  (2, "The Andaman and Nicobar Islands"),
  (3, "Lakshadweep"),
  (4, "Dadra and Nagar Haveli and Daman and Diu"),
  (6, "Puducherry"),
  (7, "Chandigarh"),
  (8, "Jammu and Kashmir"),
  (9, "Ladakh")]

/-- Fourth Schedule: entry number, State or Union territory, seats. -/
def seats : List (Nat × String × Nat) := [
  (1, "Andhra Pradesh", 11),
  (2, "Telangana", 7),
  (3, "Assam", 7),
  (4, "Bihar", 16),
  (5, "Jharkhand", 6),
  (6, "Goa", 1),
  (7, "Gujarat", 11),
  (8, "Haryana", 5),
  (9, "Keralam", 9),
  (10, "Madhya Pradesh", 11),
  (11, "Chhattisgarh", 5),
  (12, "Tamil Nadu", 18),
  (13, "Maharashtra", 19),
  (14, "Karnataka", 12),
  (15, "Odisha", 10),
  (16, "Punjab", 7),
  (17, "Rajasthan", 10),
  (18, "Uttar Pradesh", 31),
  (19, "Uttarakhand", 3),
  (20, "West Bengal", 16),
  (21, "Nagaland", 1),
  (22, "Himachal Pradesh", 3),
  (23, "Manipur", 1),
  (24, "Tripura", 1),
  (25, "Meghalaya", 1),
  (26, "Sikkim", 1),
  (27, "Mizoram", 1),
  (28, "Arunachal Pradesh", 1),
  (29, "Delhi", 3),
  (30, "Puducherry", 1),
  (31, "Jammu and Kashmir", 4)]

/-- The total printed at the foot of the Fourth Schedule's table. -/
def printedTotal : Nat := 233

/-- Article 80(1)(b): "not more than two hundred and thirty-eight representatives of the States and of the Union territories." -/
def article80Limit : Nat := 238

/-- Article 80(1)(a): "twelve members to be nominated by the President in accordance with the provisions of clause (3); and" -/
def nominated : Nat := 12

def seatSum : Nat := seats.foldl (fun acc r => acc + r.2.2) 0

/-- The seats add up to the printed total. -/
theorem seats_add_up : seatSum = printedTotal := by decide

/-- Within article 80: at most 238 seats for the States and Union territories, and 250 in all with the twelve
    nominated members. -/
theorem within_article_80 : printedTotal ≤ article80Limit ∧ nominated + printedTotal ≤ 250 := by decide

/-- The States run 1 to 28 with no gap. -/
theorem states_numbered : states.map (·.1) = List.range' 1 28 := by decide

/-- The Union territories as numbered: Act 44 of 2019 put one entry 4 in place of entries 4 and 5 (w.e.f.
    19-12-2019); entry 5 is printed as omitted and the entries after it were not renumbered. -/
theorem union_territories_numbered : unionTerritories.map (·.1) = [1, 2, 3, 4, 6, 7, 8, 9] := by decide

theorem seat_rows_numbered : seats.map (·.1) = List.range' 1 31 := by decide

def isState (n : String) : Bool := states.any (·.2 == n)
def isUT (n : String) : Bool := unionTerritories.any (fun u => u.2 == n || u.2 == "The " ++ n)

/-- Every row of the Fourth Schedule names a State or Union territory of the First Schedule. -/
theorem seat_rows_listed : seats.all (fun r => isState r.2.1 || isUT r.2.1) = true := by decide

/-- Every State has seats. -/
theorem every_state_has_seats : states.all (fun s => seats.any (·.2.1 == s.2)) = true := by decide

/-- The Union territories with seats. -/
theorem union_territories_with_seats :
    (seats.filter (fun r => !isState r.2.1)).map (·.2.1) = ["Delhi", "Puducherry", "Jammu and Kashmir"] := by decide

/-- "the State of X" / "the Union territory of X" in the articles in force, with X in the First Schedule:
    (article, "S" or "U", name). -/
def namedInArticles : List (String × String × String) := [
  ("164", "S", "Chhattisgarh"),
  ("164", "S", "Jharkhand"),
  ("164", "S", "Madhya Pradesh"),
  ("164", "S", "Odisha"),
  ("168", "S", "Andhra Pradesh"),
  ("168", "S", "Bihar"),
  ("168", "S", "Karnataka"),
  ("168", "S", "Madhya Pradesh"),
  ("168", "S", "Maharashtra"),
  ("168", "S", "Tamil Nadu"),
  ("168", "S", "Telangana"),
  ("168", "S", "Uttar Pradesh"),
  ("210", "S", "Arunachal Pradesh"),
  ("210", "S", "Goa"),
  ("210", "S", "Himachal Pradesh"),
  ("210", "S", "Manipur"),
  ("210", "S", "Meghalaya"),
  ("210", "S", "Mizoram"),
  ("210", "S", "Tripura"),
  ("239A", "U", "Puducherry"),
  ("239AA", "U", "Delhi"),
  ("239AA", "U", "Puducherry"),
  ("239B", "U", "Puducherry"),
  ("240", "U", "Puducherry"),
  ("243M", "S", "Arunachal Pradesh"),
  ("243M", "S", "Manipur"),
  ("243M", "S", "Meghalaya"),
  ("243M", "S", "Mizoram"),
  ("243M", "S", "Nagaland"),
  ("243M", "S", "West Bengal"),
  ("243ZC", "S", "West Bengal"),
  ("244", "S", "Assam"),
  ("244A", "S", "Assam"),
  ("273", "S", "Assam"),
  ("273", "S", "Bihar"),
  ("273", "S", "Odisha"),
  ("273", "S", "West Bengal"),
  ("275", "S", "Assam"),
  ("279A", "S", "Arunachal Pradesh"),
  ("279A", "S", "Assam"),
  ("279A", "S", "Himachal Pradesh"),
  ("279A", "S", "Manipur"),
  ("279A", "S", "Meghalaya"),
  ("279A", "S", "Mizoram"),
  ("279A", "S", "Nagaland"),
  ("279A", "S", "Sikkim"),
  ("279A", "S", "Tripura"),
  ("279A", "S", "Uttarakhand"),
  ("290A", "S", "Keralam"),
  ("290A", "S", "Tamil Nadu"),
  ("31A", "S", "Keralam"),
  ("31A", "S", "Tamil Nadu"),
  ("332", "S", "Arunachal Pradesh"),
  ("332", "S", "Assam"),
  ("332", "S", "Meghalaya"),
  ("332", "S", "Mizoram"),
  ("332", "S", "Nagaland"),
  ("332", "S", "Tripura"),
  ("356", "S", "Punjab"),
  ("371", "S", "Gujarat"),
  ("371", "S", "Maharashtra"),
  ("371A", "S", "Nagaland"),
  ("371B", "S", "Assam"),
  ("371C", "S", "Manipur"),
  ("371D", "S", "Andhra Pradesh"),
  ("371D", "S", "Telangana"),
  ("371E", "S", "Andhra Pradesh"),
  ("371F", "S", "Sikkim"),
  ("371G", "S", "Mizoram"),
  ("371H", "S", "Arunachal Pradesh"),
  ("371I", "S", "Goa"),
  ("371J", "S", "Karnataka"),
  ("378A", "S", "Andhra Pradesh"),
  ("54", "U", "Puducherry")]

theorem named_in_first_schedule :
    namedInArticles.all (fun x => if x.2.1 == "S" then isState x.2.2 else isUT x.2.2) = true := by decide

/-- Names in the articles that are not a State or Union territory of that kind in the First Schedule; each has a
    reading in data/constitution/names-outside-first-schedule.tsv (superseded, inoperative or historical). -/
def namedOutside : List (String × String × String) := [
  ("152", "S", "Jammu and Kashmir"),
  ("279A", "S", "Jammu and Kashmir"),
  ("308", "S", "Jammu and Kashmir"),
  ("370", "S", "Jammu and Kashmir"),
  ("371G", "U", "Mizoram")]

theorem named_outside_are_outside :
    namedOutside.all (fun x => if x.2.1 == "S" then !isState x.2.2 else !isUT x.2.2) = true := by decide

/-- Jammu and Kashmir is a Union territory, not a State. -/
theorem jammu_and_kashmir_is_a_union_territory : (isState "Jammu and Kashmir", isUT "Jammu and Kashmir") = (false, true) := by
  decide

end IndiaLaw.Constitution.Tables
