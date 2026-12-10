import IndiaLaw.Acts.Rules.HighCourtAtPatnaEstablishmentOfAPermanentBenchAtRanchiAct1976.RuleKinds

namespace IndiaLaw.Acts.Rules.HighCourtAtPatnaEstablishmentOfAPermanentBenchAtRanchiAct1976
open IndiaLaw.Txt

def R1_s1 : T := txt!"This Act may be called the High Court at Patna (Establishment of a Permanent Bench at Ranchi) Act, 1976."
def R1_s2 : T := txt!"There shall be established a permanent bench of the High Court at Patna at Ranchi, and such Judges of the High Court at Patna, being not less than three in number, as the Chief Justice of that High Court may, from time to time, nominate, shall sit at Ranchi in order to exercise the jurisdiction and power for the time being vested in that High Court in respect of cases arising in the districts of Hazaribagh, Giridih, Dhanbad, Ranchi, Palamau and Singhbhum: Provided that the Chief Justice of that High Court may, in his discretion, order that any case or class of cases arising in any such district shall be heard at Patna. STATEMENT OF OBJECTS AND REASONS A circuit bench of the Patna High Court was established at Ranchi with effect from 6th March, 1972, under clause 36 of the Letters Patent of that High Court. The bench was established to meet the needs of the adivasi population of the Chota Nagpur area in Bihar. The functioning of the circuit bench was causing considerable difficulties besides involving heavy expenditure. As the reasons for the establishment of a bench at Ranchi continue to exist, the Government of Bihar is very keen that the bench should be made permanent. It is, therefore, proposed to set up a permanent bench of the Patna High Court at Ranchi with its territorial jurisdiction extending over the North Chota Nagpur Division comprising of the districts of Hazaribagh, Giridih and Dhanbad and the South Chota Nagpur Division comprising of the districts of Ranchi, Palamau and Singhbhum. The Bill seeks to achieve this object. N EW D ELHI; V. A. SEYID MUHAMMAD. The 25th January, 1976."

def rulesR1 : List Rule := [
  ⟨R1_s1, 9, txt!"may", txt!"may", .power, .nobody, .highCourt, 1⟩,
  ⟨R1_s2, 0, txt!"There shall be", txt!"There shall be", .establishes, .nobody, .highCourt, 1⟩,
  ⟨R1_s2, 193, txt!"High Court may, from time to time, nominate, shall", txt!"shall", .duty, .highCourt, .nobody, 1⟩,
  ⟨R1_s2, 500, txt!"High Court may, in his discretion, order that any case or class of cases arising in any such district shall", txt!"shall", .duty, .highCourt, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.HighCourtAtPatnaEstablishmentOfAPermanentBenchAtRanchiAct1976
