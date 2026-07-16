// ─── UPGRADED DATA MODELS FOR MULTI-TIER NAV ───

class Foul {
  final String id;
  final String name;
  final int signal;
  final String penalty;
  final String severity; // 'personal' or 'technical'
  final String description;
  final String parentNote;
  final String whyNotCalled;

  // Discipline & age filtering flags
  final bool applicableToBoys;
  final bool applicableToGirls;
  final bool isYouth;
  final bool isHighSchool;
  final bool isCollege;

  Foul({
    required this.id,
    required this.name,
    required this.signal,
    required this.penalty,
    required this.severity,
    required this.description,
    required this.parentNote,
    required this.whyNotCalled,
    required this.applicableToBoys,
    required this.applicableToGirls,
    required this.isYouth,
    required this.isHighSchool,
    required this.isCollege,
  });
}

class LacrosseVariance {
  final String category; // e.g., "Body Checking", "Equipment"
  final String youthRule;
  final String highSchoolRule;
  final String collegeRule;

  const LacrosseVariance({
    required this.category,
    required this.youthRule,
    required this.highSchoolRule,
    required this.collegeRule,
  });
}

class GlossaryTerm {
  final String term;
  final String def;

  GlossaryTerm({required this.term, required this.def});
}

class RuleSection {
  final String title;
  final List<RuleItem> items;

  RuleSection({required this.title, required this.items});
}

class RuleItem {
  final String title;
  final String body;

  RuleItem({required this.title, required this.body});
}

class RefereeSignal {
  final int number;
  final String title;
  final String description;
  final String visualIcon;
  final String stanceType;

  RefereeSignal({
    required this.number,
    required this.title,
    required this.description,
    required this.visualIcon,
    required this.stanceType,
  });
}


// ─── 1. INDIVIDUALIZED PERSONAL FOULS DATASET ───
final List<Foul> personalFouls = [
  Foul(
    id: "p1",
    name: "Illegal Body Check",
    signal: 20,
    penalty: "1 to 3 Min NR (Youth) / Releasable (HS/College)",
    severity: "personal",
    description: "Contact delivered to an opponent who does not have possession, hitting from the rear, or making contact below the waist or above the shoulders.",
    parentNote: "The ref will tap the back of their shoulder. Body checks are only allowed on a player within 3 yards of a loose ball at the youth level[cite: 1], but up to 5 yards at the high school and college levels[cite: 5, 6].",
    whyNotCalled: "If a defender lines up a legal hit from the front, but the ball carrier ducks or slips at the microsecond of contact, the official may wave it off as a legal collision.",
    applicableToBoys: true,
    applicableToGirls: false,
    isYouth: true, 
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "p2",
    name: "Slashing",
    signal: 21,
    penalty: "1 to 3 Minute Penalty (Non-Releasable for Youth)",
    severity: "personal",
    description: "An illegal swinging of the stick at an opponent's body. Under youth rules, any degree of contact made to an opponent's head while actively executing a stick check is an automatic slashing penalty[cite: 1].",
    parentNote: "The ref mimics a chopping motion against their forearm. Striking the opponent's stick or gloved hands while they are holding the handle is 100% legal! It only becomes a slash if it misses entirely or hits the head[cite: 1].",
    whyNotCalled: "If the stick makes contact with the body solely because the offensive runner executed a sudden spin roll directly into the path of an otherwise legal poke check, a slash will not be called.",
    applicableToBoys: true,
    applicableToGirls: true, 
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "p3",
    name: "Cross-Checking",
    signal: 22,
    penalty: "1 to 3 Minute Penalty (Non-Releasable for Youth)",
    severity: "personal",
    description: "Checking an opponent using the exposed middle metal or composite handle section of the stick shaft that rests directly between the player's hands.",
    parentNote: "The official extends both fists out in a punching motion. Watch the hands: if their hands are spread wide apart on the shaft and they push with the bare metal handle, it's a cross-check. If their hands are closed tightly together, it's a legal push.",
    whyNotCalled: "If a defender uses their gloved hands to push an opponent but the stick shaft itself remains tucked entirely flat against their own chest rather than being thrust out like a bar, it is perfectly legal.",
    applicableToBoys: true,
    applicableToGirls: false,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "p4",
    name: "Tripping",
    signal: 23,
    penalty: "1 Minute Penalty (Non-Releasable for Youth)",
    severity: "personal",
    description: "Obstructing an opponent at or below the waist level using the crosse, hands, arms, feet, or legs, causing them to stumble.",
    parentNote: "The ref repeatedly taps the back of their lower leg. A trip is only called if it's an illegal, active, or deliberate leg sweep. Falling down because feet accidentally tangled up while sprinting full speed is considered a routine 'no-call'.",
    whyNotCalled: "If a defender delivers a legal body check or stick lift that naturally causes the carrier to lose balance or trip over the defender's firmly anchored feet, play continues without restriction.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "p5",
    name: "Unnecessary Roughness",
    signal: 24,
    penalty: "1 to 3 Minute Penalty (Non-Releasable for Youth)",
    severity: "personal",
    description: "Any excessively violent infraction, including late hits after a whistle, target checking a defenseless player, or avoidable heavy body collisions.",
    parentNote: "The referee places a closed fist directly against the side of their head. This is a total judgment call. It is typically thrown when a defender drops their shoulder to blast a player who passed or shot the ball several seconds ago.",
    whyNotCalled: "Lacrosse is a heavy collision sport. If a hit looks incredibly jarring and loud but was delivered completely from the front, above the waist, below the neck, and while the player actively had possession, it is entirely legal.",
    applicableToBoys: true,
    applicableToGirls: false,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "p6",
    name: "Unsportsmanlike Conduct",
    signal: 25,
    penalty: "1 to 3 Minute Mandatory Non-Releasable Penalty",
    severity: "personal",
    description: "Arguing aggressively with officials, using profane language, baiting or taunting opponents, or deliberately resetting equipment to manipulate game play.",
    parentNote: "The ref places both hands flat on their hips. This penalty is non-releasable, meaning the penalized player sits in the box for the entire duration even if the opposing team scores a goal[cite: 1].",
    whyNotCalled: "Officials ignore minor grumbling or heat-of-the-moment personal frustrations, but they will instantly pull the flag if the language crosses a line, becomes personal, or targets individuals.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "p7",
    name: "Targeting",
    signal: 29,
    penalty: "3 Minute Mandatory Non-Releasable Penalty + Automatic Ejection",
    severity: "personal",
    description: "Intentionally checking an opponent in the head or neck area, or delivering a body check to a defenseless player with the crown of the helmet.",
    parentNote: "The referee cross-sweeps both thumbs outwards over their shoulders for ejection. This is the most severe safety penalty in the game. It means the hit directly targeted the head, risking an immediate concussion[cite: 1].",
    whyNotCalled: "If the defender targeted the lower chest, but the offensive player ducked down at the exact last millisecond to scoop a ball, the penalty may be downgraded to a standard illegal body check instead of targeting.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "p8",
    name: "Take-Out Check",
    signal: 24, 
    penalty: "1 to 3 Minute Mandatory Non-Releasable / Fouling Out Threat",
    severity: "personal",
    description: "An excessive, violent body check delivered by a player lowering their head or shoulder with the deliberate force and intent to drop the opponent to the ground.",
    parentNote: "Per USA Lacrosse 2026 Youth guidelines, take-out body checks are completely illegal across all youth divisions[cite: 1, 4]. Contact is strictly intended for legal displacement, never to level an opponent[cite: 1].",
    whyNotCalled: "The hit was a standard legal youth body contact where both players remained completely upright, and the contact occurred between the waist and shoulders[cite: 1].",
    applicableToBoys: true,
    applicableToGirls: false,
    isYouth: true,
    isHighSchool: false, 
    isCollege: false,
  ),
  Foul(
    id: "p9",
    name: "3-Seconds Closely Guarded",
    signal: 13, 
    penalty: "Minor Foul / Turnover of Possession",
    severity: "technical", 
    description: "The player with the ball holds possession for more than three seconds while being closely guarded by an opponent within a stick's length who has both hands on their crosse[cite: 2].",
    parentNote: "This rule applies directly to the attacker carrying the ball to encourage cradling adjustments and fast passing[cite: 2]. It applies to Youth Girls (12U and below)[cite: 2], but is not applicable at the 14U or High School levels[cite: 2].",
    whyNotCalled: "The defender dropped beyond a stick's length away, or was trailing with only one hand gripping the shaft handle[cite: 2].",
    applicableToBoys: false,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: false,
    isCollege: false,
  ),
  Foul(
    id: "p10",
    name: "Forcing Through",
    signal: 35, 
    penalty: "Major Foul / Free Position Awarded to Defense",
    severity: "personal", 
    description: "An attacking player in possession of the ball attempts to charge, wedge, or force their crosse explicitly through the legally established crosse position of one or more defensive players[cite: 2].",
    parentNote: "This is an offensive major foul[cite: 2]. If a defender has safely established their legal position with their stick up, the attacking player cannot plow straight through their stick to gain ground[cite: 2].",
    whyNotCalled: "The defender was moving illegally during the contact, or initiated the collision by reaching or swinging out into the path of the stick lane.",
    applicableToBoys: false,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
];


// ─── 2. INDIVIDUALIZED TECHNICAL FOULS DATASET ───
final List<Foul> technicalFouls = [
  Foul(
    id: "t1",
    name: "Interference",
    signal: 31,
    penalty: "30-Second Penalty (if opponent has ball) or Loss of Possession",
    severity: "technical",
    description: "Impeding the free movement of an opponent who does not have possession of the ball or is not within 3 yards (Youth) / 5 yards (HS) of a loose ball[cite: 1].",
    parentNote: "The ref crosses both forearms across their chest to form an 'X'. Defenders must give runners complete freedom unless they are chasing a loose ball or checking a ball-carrier.",
    whyNotCalled: "If an offensive player runs directly into a stationary defender who has established their lawful field position, it is an offensive pick or screen, not interference.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t2",
    name: "Illegal Offensive Screening",
    signal: 32,
    penalty: "Loss of Possession (Turnover)",
    severity: "technical",
    description: "An offensive player moves or shifts their body position to block a defender from tracking their teammate, acting like an illegal moving screen in basketball[cite: 1].",
    parentNote: "The ref places both open hands flat on the front of their hips. To set a legal screen or 'pick' in lacrosse, the offensive player must stand completely still and stationary before the collision occurs[cite: 1].",
    whyNotCalled: "If the offensive player is perfectly set and stationary, and the defender simply crashes into them because they weren't looking, the screen is legal and play continues.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t3",
    name: "Holding",
    signal: 33,
    penalty: "30-Second Penalty or Loss of Possession",
    severity: "technical",
    description: "Impeding the free movement of an opponent or their stick using the body, hands, or crosse[cite: 1].",
    parentNote: "The ref grabs their left wrist with their right hand. A defender can legally push an opponent from the front or side with a closed hand, but they *cannot* pin an opponent's arms against their ribs or wrap their stick around the waist like a lasso[cite: 1].",
    whyNotCalled: "If a player is driving toward the goal and a defender places an open hand on their hip to maintain positioning without actually restricting their stride or redirection, play continues.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t4",
    name: "Warding Off",
    signal: 34,
    penalty: "Loss of Possession (Turnover)",
    severity: "technical",
    description: "An offensive ball carrier uses their free arm, hand, or body to push, block, or actively steer a defender's stick away while driving[cite: 1].",
    parentNote: "A ball carrier can hold their free arm out to protect their space, but that arm must remain completely stationary[cite: 1]. If they swat or shove the defender's stick away, it's a turnover[cite: 1]. This is a boys-only rule; girls use distinct boundary minor fouls.",
    whyNotCalled: "If the offensive player keeps their free arm completely frozen as a shield, and the defender runs directly into that rigid arm, it is a legal shield, not a ward.",
    applicableToBoys: true,
    applicableToGirls: false, 
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t5",
    name: "Pushing",
    signal: 35,
    penalty: "30-Second Penalty or Loss of Possession",
    severity: "technical",
    description: "Thrusting or shoving an opponent from the rear numbers[cite: 1].",
    parentNote: "The official makes a two-handed pushing motion straight out. Shoving an opponent is **100% legal** as long as it is done entirely from the front or side[cite: 1]. It is only a foul if the defender plants their hands directly into the player's numbers on their back[cite: 1].",
    whyNotCalled: "If a defender starts a push from the side, and the ball carrier suddenly twirls or spins their back into the defender mid-shove, the referee will not penalize the defender.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t6",
    name: "Withholding Ball from Play",
    signal: 36,
    penalty: "30-Second Penalty or Loss of Possession",
    severity: "technical",
    description: "Lying on a loose ball, trapping it under the stick mesh longer than a standard scoop step, or pinching the ball inside the plastic walls of the head[cite: 1].",
    parentNote: "The ref clamps both hands down low. This prevents players from holding the ball captive on the ground to run the game clock down[cite: 1]. The ball must always remain free to be contested[cite: 1].",
    whyNotCalled: "If two players crash down on a loose ball simultaneously and it takes a split second to scramble free without anyone intentionally clamping or pinning it, play continues.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t7",
    name: "Offside",
    signal: 38,
    penalty: "Loss of Possession or 30-Second Penalty (Full Strength at 10U)",
    severity: "technical",
    description: "Failure to maintain the required player counts. For 10v10 play: max 6 on offense, 7 on defense[cite: 1]. For 7v7 youth play: max 4 on offense, 5 on defense[cite: 1].",
    parentNote: "The ref places a hand on their hip[cite: 1]. Under youth 10U small-sided modifications, players who cause an offside or technical violation are briefly substituted out, but teams remain at full strength[cite: 1].",
    whyNotCalled: "If a player steps on the midline but turns back immediately without making a play or influencing open field space, a verbal warning is given.",
    applicableToBoys: true,
    applicableToGirls: true, 
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t8",
    name: "Crease Violation",
    signal: 39,
    penalty: "Loss of Possession (Turnover) or Goalie Ball Award",
    severity: "technical",
    description: "An offensive player steps onto or inside the painted 9-foot radius circle surrounding the opponent's goal cage[cite: 1].",
    parentNote: "The ref points down at the ground circle[cite: 1]. No offensive player's feet or stick are allowed to touch this line[cite: 1]. If they score a goal but their toe grazes the paint or turf inside the line, the goal is immediately canceled[cite: 1].",
    whyNotCalled: "If a defender deliberately shoves or blocks an offensive player directly into the crease line, the official will penalize the defender instead of calling a crease turnover.",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t9",
    name: "Conduct Foul",
    signal: 40,
    penalty: "30-Second Penalty or Loss of Possession",
    severity: "technical",
    description: "Objects thrown onto the field, general minor unsportsmanlike behavior from players, or excessive argument from coaches or parent bleachers[cite: 1].",
    parentNote: "The ref places both hands flat on the back of their head[cite: 1]. Yes, parents and coaches can cause their team to lose possession or get a 30-second penalty if they yell profanities or aggressively heckle the crew[cite: 1]!",
    whyNotCalled: "Officials ignore minor grumbling or heat-of-the-moment frustrations. They only call it if the language crosses a line, is personal, or directly disrupts the flow of the game[cite: 1].",
    applicableToBoys: true,
    applicableToGirls: true,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
  Foul(
    id: "t10",
    name: "Loss of Helmet",
    signal: 41, 
    penalty: "Technical Foul (Immediate Whistle Stoppage)",
    severity: "technical",
    description: "The loss of a helmet during live action is designated as an illegal procedure technical foul, requiring an immediate whistle blow for safety[cite: 1].",
    parentNote: "If a player's helmet drops off during live action, the play is killed instantly[cite: 1]. The team loses possession to the opponent unless the helmet was knocked off due to a direct illegal blow to the head[cite: 1].",
    whyNotCalled: "The helmet came off purely because an opponent delivered a personal foul (such as targeting or an illegal slash) directly to the head structure, penalizing the defense instead[cite: 1].",
    applicableToBoys: true,
    applicableToGirls: false,
    isYouth: true,
    isHighSchool: true,
    isCollege: true,
  ),
];


// ─── 3. RULES COMPARISON VARIANCE DATABASE (TAB 4) ───
final List<LacrosseVariance> lacrosseVariancesDatabase = [
  LacrosseVariance(
    category: "Game Timing Structure",
    youthRule: "4 Quarters of 10-Minute Running Time (12U/14U)[cite: 1]. 6U/8U play two 12-minute halves[cite: 1].",
    highSchoolRule: "4 Quarters of 12-Minute Stop Time (Varsity standard)[cite: 6]. Clock stops on whistles[cite: 6].",
    collegeRule: "4 Quarters of 15-Minute Stop Time[cite: 6]. Features a strict 80-second shot clock structure[cite: 5, 6].",
  ),
  LacrosseVariance(
    category: "Fouling Out Thresholds",
    youthRule: "Disqualified upon accumulating 3 personal fouls or 5 aggregate minutes of personal penalty time[cite: 1].",
    highSchoolRule: "Disqualified upon accumulating 5 personal fouls or 5 minutes of personal penalty time[cite: 6].",
    collegeRule: "Disqualified upon reaching 5 personal fouls[cite: 6]. No automatic ejection for a second Unsportsmanlike Conduct foul[cite: 6].",
  ),
  LacrosseVariance(
    category: "Crease Privileges & Diving",
    youthRule: "Strictly no entering the crease by attackers[cite: 1, 2]. Goalie circle features a clean 4-second protection count[cite: 1].",
    highSchoolRule: "No crease diving[cite: 5, 6]. Shooters must remain entirely grounded before, during, and after a shot[cite: 6].",
    collegeRule: "Diving permitted[cite: 5]. Attackers can fly through the air and land in the goalmouth as long as the ball crosses the goal plane first[cite: 5, 6].",
  ),
];


// ─── 4. REFEREE SIGNALS DATASET (1 to 43) ───
final List<RefereeSignal> officialSignals = [
  RefereeSignal(number: 1, title: "Timeout", description: "Official blows whistle, shapes both hands into a capital 'T' overhead. Used for team or discretionary timeouts[cite: 1].", visualIcon: "⏰", stanceType: "T_SHAPE"),
  RefereeSignal(number: 2, title: "Score", description: "Lead official stands with both arms extended straight overhead, palms facing inward. Confirms a valid goal[cite: 1].", visualIcon: "🙌", stanceType: "ARMS_UP"),
  RefereeSignal(number: 3, title: "No Score", description: "Official crosses both arms horizontally in front of the waist in a sweeping 'safe' motion[cite: 1].", visualIcon: "🙅", stanceType: "SWEEP_LOW"),
  RefereeSignal(number: 4, title: "Face-Off", description: "Official holds both hands out at waist level with palms facing down, moving them in a quick downward pumping motion[cite: 1].", visualIcon: "🤼", stanceType: "WAIST_PUMP"),
  RefereeSignal(number: 5, title: "Alternate Possession", description: "Official extends both arms flat at chest level with palms down, rotating them outwards, then points distinctly[cite: 1].", visualIcon: "🔄", stanceType: "POINT_DIR"),
  RefereeSignal(number: 6, title: "Ball in Possession / Start Clock", description: "Official points out to the field to signal a clean possession call or winds their arm in a large circle[cite: 1].", visualIcon: "⏱️", stanceType: "WIND_CLOCK"),
  RefereeSignal(number: 7, title: "Ball Entered Attack Area", description: "Official raises a single arm straight up to show a team has successfully advanced the ball[cite: 1].", visualIcon: "🎯", stanceType: "ONE_ARM_UP"),
  RefereeSignal(number: 8, title: "Out of Bounds / Direction", description: "Official points with an open index finger pointing in the direction of the goal that the team awarded the ball will attack[cite: 1].", visualIcon: "👉", stanceType: "POINT_DIR"),
  RefereeSignal(number: 9, title: "Failure to Advance", description: "Official extends one arm straight out from the shoulder horizontally, bending the forearm upwards at a 90-degree angle[cite: 1].", visualIcon: "⏳", stanceType: "ARM_90"),
  RefereeSignal(number: 10, title: "Loose Ball", description: "Official extends both arms straight down at a 45-degree angle in front of their body[cite: 1].", visualIcon: "🟢", stanceType: "ARMS_DOWN"),
  RefereeSignal(number: 11, title: "Simultaneous Fouls", description: "Official brings two closed fists together, overlapping forearms directly in front of their chest[cite: 1].", visualIcon: "⚔️", stanceType: "CROSS_FISTS"),
  RefereeSignal(number: 12, title: "Non-Releasable Penalty", description: "Official extends one open hand flat above their shoulder horizontally to signal that full penalty time must be served[cite: 1].", visualIcon: "🔒", stanceType: "HAND_SHOULDER"),
  RefereeSignal(number: 13, title: "Counts", description: "Official maps a sweeping arm arc across their chest to visually count out 4-second goalie crease requirements[cite: 1].", visualIcon: "🔢", stanceType: "ARC_COUNT"),
  RefereeSignal(number: 14, title: "Stalling Warning", description: "Official holds both forearms up vertically at a 90-degree angle with fists loosely clenched[cite: 1].", visualIcon: "⚠️", stanceType: "FOREARMS_UP"),
  RefereeSignal(number: 15, title: "Re-entry of the Crease", description: "Official uses a chopping finger motion pointing directly at the painted 9-foot ring circle boundary lines[cite: 1].", visualIcon: "⭕", stanceType: "POINT_DOWN"),
  RefereeSignal(number: 16, title: "Play-On", description: "Official holds a single arm straight up in the air over their head, keeping the palm flat[cite: 1].", visualIcon: "🏃", stanceType: "ONE_ARM_UP"),
  RefereeSignal(number: 17, title: "Inadvertent Whistle", description: "Official raises an open hand directly over their mouth or nose to signal an accidental whistle stoppage[cite: 1].", visualIcon: "💨", stanceType: "HAND_MOUTH"),
  RefereeSignal(number: 18, title: "Disregard Flag", description: "Official sweeps both arms wide horizontally out to their sides to cancel out a previously thrown flag[cite: 1].", visualIcon: "🏳️", stanceType: "SWEEP_LOW"),
  RefereeSignal(number: 19, title: "Personal Foul (General)", description: "Official raises a single closed fist straight up above their head to open the penalty reporting sequence[cite: 1].", visualIcon: "🔨", stanceType: "RAISED_FIST"),
  RefereeSignal(number: 20, title: "Illegal Body Check", description: "Official places a single flat, open hand directly against the back of their opposite shoulder blade area[cite: 1].", visualIcon: "🛡️", stanceType: "HAND_SHOULDER"),
  RefereeSignal(number: 21, title: "Slashing", description: "Official makes a sharp, repeated hacking or chopping strike motion down against their own stationary left forearm[cite: 1].", visualIcon: "🪓", stanceType: "ARM_CHOP"),
  RefereeSignal(number: 22, title: "Cross-Checking", description: "Official holds both clenched fists out in front of their ribcage and executes a short, horizontal punching motion forward[cite: 1].", visualIcon: "🥊", stanceType: "PUNCH_OUT"),
  RefereeSignal(number: 23, title: "Tripping", description: "Official bends at the waist and repeatedly taps the side of their lower calf or ankle region using an open hand flat[cite: 1].", visualIcon: "🦶", stanceType: "POINT_DOWN"),
  RefereeSignal(number: 24, title: "Unnecessary Roughness", description: "Official forms a tight, closed fist and presses it flat against the side of their own temple/ear[cite: 1].", visualIcon: "💥", stanceType: "FIST_HEAD"),
  RefereeSignal(number: 25, title: "Unsportsmanlike Conduct", description: "Official stands straight and plants both hands firmly against their waist hips with elbows pointed outwards[cite: 1].", visualIcon: "🤬", stanceType: "HANDS_HIPS"),
  RefereeSignal(number: 26, title: "Illegal Equipment (Crosse)", description: "Official points directly down toward a player's stick or taps the mesh frame area to show a structural failure[cite: 1].", visualIcon: "🥍", stanceType: "POINT_DOWN"),
  RefereeSignal(number: 27, title: "Deep Pockets", description: "Official holds a single lacrosse head stick frame vertically and simulates pushing their hand deep down[cite: 1].", visualIcon: "🕳️", stanceType: "WAIST_PUMP"),
  RefereeSignal(number: 28, title: "Illegal Gloves / Equipment", description: "Official points an open hand finger distinctly toward a player's protective gloves, pads, or missing uniform components[cite: 1].", visualIcon: "🧤", stanceType: "POINT_DIR"),
  RefereeSignal(number: 29, title: "Expulsion / Ejection Foul", description: "Official cross-sweeps both thumbs outwards over their shoulders. Signals immediate disqualification[cite: 1].", visualIcon: "🟥", stanceType: "THUMBS_OUT"),
  RefereeSignal(number: 30, title: "Technical Foul (General)", description: "Official extends a single arm horizontally out to their side with an open palm flat to initiate a 30-second penalty review[cite: 1].", visualIcon: "📋", stanceType: "ARM_SIDE"),
  RefereeSignal(number: 31, title: "Interference", description: "Official crosses both forearms tightly across their chest area to form an 'X' shape configuration[cite: 1].", visualIcon: "🙅", stanceType: "CROSS_ARMS"),
  RefereeSignal(number: 32, title: "Illegal Offensive Screening", description: "Official places both open hands flat on the front of their hips, holding them stationary[cite: 1].", visualIcon: "🚧", stanceType: "HANDS_HIPS"),
  RefereeSignal(number: 33, title: "Holding", description: "Official raises their left forearm up and tightly grasps their left wrist using their right hand[cite: 1].", visualIcon: "✊", stanceType: "GRAB_WRIST"),
  RefereeSignal(number: 34, title: "Warding Off", description: "Official holds one forearm parallel to their chest and makes a rolling, steering motion[cite: 1].", visualIcon: "🔄", stanceType: "ARC_COUNT"),
  RefereeSignal(number: 35, title: "Pushing", description: "Official thrusts both arms straight out away from their shoulders simultaneously with open palms[cite: 1].", visualIcon: "✋", stanceType: "PUNCH_OUT"),
  RefereeSignal(number: 36, title: "Withholding Ball from Play", description: "Official places both hands together down over their waist area, clamping them together to simulate pinning a loose ball[cite: 1].", visualIcon: "🔒", stanceType: "WAIST_PUMP"),
  RefereeSignal(number: 37, title: "Stalling", description: "Official taps the top crown of their own shoulder using an open hand repeatedly[cite: 1].", visualIcon: "⏸️", stanceType: "HAND_SHOULDER"),
  RefereeSignal(number: 38, title: "Offside", description: "Official places a single open palm flat onto their waist hip area and keeps the opposite arm extended straight out sideways[cite: 1].", visualIcon: "🗺️", stanceType: "ARM_SIDE"),
  RefereeSignal(number: 39, title: "Crease Violation", description: "Official points an index finger down at the 9-foot ring circle while blowing a sharp whistle stoppage sequence[cite: 1].", visualIcon: "🚫", stanceType: "POINT_DOWN"),
  RefereeSignal(number: 40, title: "Conduct Foul", description: "Official places both hands flat against the back of their head with elbows pointed straight out[cite: 1].", visualIcon: "🙆", stanceType: "HANDS_HEAD"),
  RefereeSignal(number: 41, title: "Illegal Procedure", description: "Official rolls their forearms over each other in a small circular motion in front of their stomach area[cite: 1].", visualIcon: "⚙️", stanceType: "ARC_COUNT"),
  RefereeSignal(number: 42, title: "Substitution Infraction", description: "Official crosses both hands flat over each other repeatedly above their head to signal an illegal box entry[cite: 1].", visualIcon: "🔄", stanceType: "T_SHAPE"),
  RefereeSignal(number: 43, title: "Illegal Touching of the Ball", description: "Official taps their open fingertips flat against the palm of their opposite hand[cite: 1].", visualIcon: "🖐️", stanceType: "CROSS_FISTS"),
];


// ─── 5. GLOSSARY TERMS DATASET ───
final List<GlossaryTerm> glossaryTerms = [
  GlossaryTerm(term: "The Crosse", def: "The official name for the complete lacrosse stick, including the plastic head, pocket mesh, and metal/composite shaft."),
  GlossaryTerm(term: "Clear", def: "The strategic transition when a defending team successfully moves the ball away from their defensive zone up past the midfield line into the offensive zone."),
  GlossaryTerm(term: "Ride", def: "The defensive pressure applied by the attacking team to prevent the opponent from clearing the ball out of their own backfield."),
  GlossaryTerm(term: "The Crease", def: "The painted 9-foot radius circular turf ring surrounding the goalie's cage. No offensive player's feet or stick are allowed to step on or inside this line."),
  GlossaryTerm(term: "X", def: "The specialized field coordinate location directly behind the back of the goal cage. Much of a team's offense is coordinated by an attackman standing back at X."),
  GlossaryTerm(term: "Man-Up / EMO", def: "Extra Man Opportunity. The lacrosse equivalent of a power play, occurring when a team has a temporary player advantage due to an opponent serving a penalty."),
  GlossaryTerm(term: "GLE (Goal Line Extended)", def: "An imaginary line running straight out from the goal posts to the sidelines. It is a critical tactical line for mapping positioning and shooting angles."),
  GlossaryTerm(term: "The Box", def: "The designated substitution area on the sideline where players must exit and enter during on-the-fly lines changes."),
  GlossaryTerm(term: "Ground Ball (GB)", def: "A loose ball on the ground. Winning the 'GB battle' is often considered the most important factor in deciding who wins a lacrosse game."),
  GlossaryTerm(term: "FOGO", def: "An acronym for 'Face-Off, Get-Off'. A highly specialized midfielder whose sole job is to win the face-off and immediately sub out for an offensive or defensive player."),
  GlossaryTerm(term: "Feed", def: "A strategic pass sent from an offensive player (often from behind the net at X) to a cutting teammate positioned directly in front of the goal."),
  GlossaryTerm(term: "Fast Break", def: "A rapid transition attack where the offensive team advances the ball quickly, creating a numbers advantage (like a 4-on-3) against the retreating defense."),
];


// ─── 6. KEY NFHS GAME RULES DATASET ───
final List<RuleSection> lacrosseRules = [
  RuleSection(
    title: "Game Timing & Structures",
    items: [
      RuleItem(title: "Duration", body: "High school varsity games are played in four 12-minute quarters[cite: 6]. If a tie exists at the end of regulation, a 4-minute sudden-victory overtime period is played immediately[cite: 1]."),
      RuleItem(title: "The Shot Clock", body: "Under NFHS regulations, teams have a total of 60 seconds to advance the ball into the offensive box and register a valid shot on goal once possession is fully established."),
    ],
  ),
  RuleSection(
    title: "The Crease Rules",
    items: [
      RuleItem(title: "Offensive Boundary", body: "An offensive player cannot step on or cross the crease line with any part of their body or equipment. If they score a goal but step on the line, the goal is immediately canceled[cite: 1]."),
      RuleItem(title: "Goalie Protection", body: "While inside their crease circle, the goalie cannot be body checked or stick checked by any opponent[cite: 1]. Their stick is completely hands-off until the ball leaves the circle[cite: 1]."),
    ],
  ),
  RuleSection(
    title: "Substitution Rules",
    items: [
      RuleItem(title: "On-The-Fly", body: "Players may substitute freely while the game is moving active[cite: 1]. The player on the field must step completely across the sideline boundary into the substitution box before the new player can leap onto the field."),
    ],
  ),
];