import IndiaLaw.Acts.Rules.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949.RuleKinds

namespace IndiaLaw.Acts.Rules.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949
open IndiaLaw.Txt

def R1_s1 : T := txt!"(1) This Act may be called the West Godavari District (Assimilation of Laws on Federal Subjects) Act, 1949. (2) It shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint."
def R1_s2 : T := txt!"In this Act— (a) “appointed day” means the date appointed under sub-section (2) of section 1 for the coming into force of this Act; (b) “Eluru Taluk” means the taluk of that name in the West Godavari district of the State of Madras; (c) “law” means any Act, Ordinance, Regulation, rule, order or bye-law, relating to any of the matters enumerated in List I in the Seventh Schedule to the Government of India Act, 1935 (25 and 26 Geo. 5, c. 2); and (d) “Scheduled area” means the area comprised in the villages which are specified in the Schedule to this Act"
def R1_s3 : T := txt!"(1) All laws which immediately before the appointed day extend to, or are in force in, the Eluru Taluk, but not in the scheduled area, shall, as from that day, extend to, or as the case may be, come into force in, the scheduled area. (2) All laws which immediately before the appointed day are in force in the scheduled area, but not in the Eluru Taluk, shall on that day cease to be in force in the scheduled area, except as respects things done or omitted to be done before that day."
def R1_s4 : T := txt!"If any difficulty arises in relation to the transition from the laws mentioned in sub-section (2) of section 3 to the laws mentioned in sub-section (1) thereof, the Central Government may, by order notified in the Official Gazette, make such provision as it considers necessary for the removal of such difficulty. THE SCHEDULE See section 2(d) A. Villages in Polavaram Firka— 1. Gangole. 2. Dondapudi. 3. Sagipadu. 4. Karakapadu. 5. Mangiparthi Devipeta. 6. Kannapuram. 7. Mahadevapuram. 8. Dippakayalapadu. 9. Venkatayipalem. 10. Cherukumilli. 11. Ballipadu. 12 Pattisam. 13. Gutala. 14. Tadipudi. (Gutala part). 15. Tadipudi (Pattisam part). 16. Ragolapalli (Gutala part). 17. Ragolapalli (Pattisam part). 18. Pochavaram. 19. Tupakulagudem. 20. Bayyavaram. 21. Venkatapuram. 22. Suggonda. B. Villages in Zangareddigudem Firka— 1. Saripalli (Zamindari). 2. Zangareddigudem (Zamindari). 3. Vedantapuram (Inam). 4. Ramanujapuram (Inam). 5. Parimpudi 6. Bayyangudem (Zamindari). 7. Akkampeta."

def rulesR1 : List Rule := [
  ⟨R1_s1, 13, txt!"may", txt!"may", .power, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s1, 115, txt!"shall", txt!"shall", .duty, .nobody, .centralGovernment, 1⟩,
  ⟨R1_s2, 39, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s2, 160, txt!"means", txt!"means", .definition, .nobody, .state, 1⟩,
  ⟨R1_s2, 257, txt!"means", txt!"means", .definition, .nobody, .governmentOfIndia, 1⟩,
  ⟨R1_s2, 487, txt!"means", txt!"means", .definition, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 135, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s3, 354, txt!"shall", txt!"shall", .duty, .nobody, .nobody, 1⟩,
  ⟨R1_s4, 161, txt!"the Central Government may", txt!"may", .power, .centralGovernment, .nobody, 1⟩]

theorem rulesR1_ok : rulesR1.all Rule.ok = true := by decide +kernel

end IndiaLaw.Acts.Rules.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949
