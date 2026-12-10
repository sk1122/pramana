import IndiaLaw.Txt

/-! What a rule of the Constitution is, as read by tools/rules.py: the words it was read from, the modal phrase, the kind, who it is addressed to and whom it acts on. Generated. -/
namespace IndiaLaw.Constitution.Rules
open IndiaLaw.Txt

inductive Kind where
  | power
  | duty
  | prohibition
  | right
  | definition
  | establishes
  | saving
  deriving DecidableEq, Repr

inductive Actor where
  | nobody
  | administrator
  | advocateGeneral
  | attorneyGeneral
  | chairman
  | chiefElectionCommissioner
  | chiefJustice
  | chiefJusticeOfIndia
  | chiefMinister
  | commission
  | comptrollerAndAuditorGeneral
  | councilOfMinisters
  | councilOfStates
  | deputyChairman
  | deputySpeaker
  | districtCouncil
  | electionCommission
  | financeCommission
  | goodsAndServicesTaxCouncil
  | governmentOfIndia
  | governmentOfTheState
  | governor
  | gramSabha
  | highCourt
  | houseOfThePeople
  | interStateCouncil
  | judge
  | legislativeAssembly
  | legislativeCouncil
  | legislature
  | legislatureOfTheState
  | lieutenantGovernor
  | municipality
  | nationalCommissionForBackwardClasses
  | nationalCommissionForScheduledCastes
  | nationalCommissionForScheduledTribes
  | panchayat
  | parliament
  | president
  | primeMinister
  | publicServiceCommission
  | rajpramukh
  | regionalCouncil
  | speaker
  | state
  | statePublicServiceCommission
  | supremeCourt
  | union
  | unionPublicServiceCommission
  | unionTerritory
  | vicePresident
  | citizen
  | court
  | minorities
  | person
  deriving DecidableEq, Repr

structure Rule where
  unit : T
  pos : Nat
  quote : T
  modal : T
  kind : Kind
  actor : Actor
  target : Actor
  items : Nat

/-- The modal phrases each kind is read from (besides "No … shall" and "Nothing in … shall"). -/
def phrases : Kind → List T
  | .power => [txt!"shall have the power", txt!"shall have power", txt!"shall have powers", txt!"shall be empowered", txt!"is empowered", txt!"may by law", txt!"may by order", txt!"may by rules", txt!"may by regulations", txt!"may"]
  | .duty => [txt!"it shall be the duty of", txt!"shall be the duty of", txt!"shall"]
  | .prohibition => [txt!"shall not", txt!"may not"]
  | .right => [txt!"shall have the right", txt!"shall have a right", txt!"shall be entitled", txt!"shall be free", txt!"have the right", txt!"has the right", txt!"right to"]
  | .definition => [txt!"shall be deemed", txt!"shall be construed", txt!"shall include", txt!"shall mean", txt!"means", txt!"includes"]
  | .establishes => [txt!"There shall be", txt!"there shall be", txt!"shall consist of"]
  | .saving => []

/-- The rule's words stand in the text at its offset, the quote ends with the modal phrase, and the modal
    phrase is one its kind is read from. -/
def Rule.ok (r : Rule) : Bool :=
  r.unit.has r.pos r.quote && r.modal.len ≤ r.quote.len && r.quote.has (r.quote.len - r.modal.len) r.modal &&
  ((phrases r.kind).contains r.modal ||
    (r.kind == .prohibition && r.modal.has 0 txt!"No " && r.modal.has (r.modal.len - 5) txt!"shall") ||
    (r.kind == .saving && r.modal.has 0 txt!"Nothing in " && r.modal.has (r.modal.len - 5) txt!"shall"))

def count (rs : List Rule) (k : Kind) : Nat := (rs.filter (·.kind == k)).foldl (· + ·.items) 0

def powersOf (rs : List Rule) (a : Actor) : Nat := (rs.filter (fun r => r.kind == .power && r.actor == a)).foldl (· + ·.items) 0

end IndiaLaw.Constitution.Rules
