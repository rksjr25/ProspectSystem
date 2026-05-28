require "csv"

class ProspectStore
  @prospects = [
    Prospect.new(
      id: 1,
      first_name: "Fernando",
      last_name: "Mendoza",
      school: "Indiana",
      position: "QB",
      description: "By far the best QB in the class. Will need to grow into the position, but poised beyond his years. Born in an HR Department.",
      strengths: "- Beautiful back shoulder balls \n - Heisman winner, leader, well respected \n - Keeps ball out of harm's way.",
      weaknesses: "- Could work on anticipation throws between the hashes",
      grade: 98,
      height: 76.5,
      weight: 236.0,
      red_star: true
    ),
    Prospect.new(
      id: 2,
      first_name: "David",
      last_name: "Bailey",
      school: "Texas Tech",
      position: "DE",
      description: "The overall best edge in the class. Constantly applying pressure and closing the pocket. Produced constantly at Texas Tech",
      strengths: "- Lightning fast first step \n - Converts speed to power",
      weaknesses: " - Relies on his speed most plays. Needs to develop more moves",
      grade: 97.2,
      height: 75.6,
      weight: 251.0,
      red_star: false
    ),
    Prospect.new(
      id: 3,
      first_name: "Jeremiyah",
      last_name: "Love",
      school: "Notre Dame",
      position: "RB",
      description: "The all-around back. A monster at every level that could develop into a McCaffrey-esque back in the league",
      strengths: "- Fast, fluid, and has amazing balance \n - Weapon in the passing game",
      weaknesses: "- Sometimes bounces outside when he has an open lane",
      grade: 97.1,
      height: 72.0,
      weight: 212.0,
      red_star: true
    ),
    Prospect.new(
      id: 4,
      first_name: "Carnell",
      last_name: "Tate",
      school: "Ohio State",
      position: "WR",
      description: "Polished receiver prospect with excellent size and route running.",
      strengths: "Hands, route running, body control, catch radius.",
      weaknesses: "Lacks high end speed, but makes up for it with his route running",
      grade: 96.2,
      height: 74.3,
      weight: 203.0,
      red_star: false
    ),
    Prospect.new(
      id: 5,
      first_name: "Jordan",
      last_name: "Tyson",
      school: "Arizona State",
      position: "WR",
      description: "Without the injuries, possibly the top WR in the class. Could work as an X or a Y.",
      strengths: "- Quick in his get off and moves \n - Can make separation in a phone booth",
      weaknesses: "- Medical concerns: ACL, Collarbone, and Hamstring injuries",
      grade: 94.5,
      height: 74.1,
      weight: 203.0,
      red_star: false
    ),
    Prospect.new(
      id: 6,
      first_name: "Caleb",
      last_name: "Downs",
      school: "Ohio State",
      position: "S",
      description: "Everything you can want in a safety. Would help fill any hole in a secondary",
      strengths: "- Quick, Fast, and Decisive. \n - Always near the ball \n - Leader and Team Captain",
      weaknesses: "- May lack some size",
      grade: 96.2,
      height: 71.6,
      weight: 206.0,
      red_star: true
    ),
    Prospect.new(
      id: 7,
      first_name: "Olaivavega",
      last_name: " Ioane",
      school: "Penn State",
      position: "G",
      description: "The best IOL prospect since Quenton Nelson.",
      strengths: "- Mauler in the run game, especially on pulling plays. \n Anchors incredibly well in pass pro.",
      weaknesses: "- Can sometimes shoot too early, but often recovers when off balance \n - Needs to work on keeping his head up",
      grade: 96.1,
      height: 76.3,
      weight: 320.0,
      red_star: true
    ),
    Prospect.new(
      id: 8,
      first_name: "Jadarian",
      last_name: "Price",
      school: "Notre Dame",
      position: "RB",
      description: "Second back from ND, though would start at any other program. Quicker than fast and can find lanes well",
      strengths: "- Great vision to find his hole \n - Limited wear and tear",
      weaknesses: "- Has trouble making more than one cut on occasion",
      grade: 83,
      height: 70.6,
      weight: 203.0,
      red_star: false
    ),
    Prospect.new(
      id: 9,
      first_name: "Zion",
      last_name: "Young",
      school: "Missouri",
      position: "DE",
      description: "Huge and strong DE who can play all three downs. Power rusher primarily",
      strengths: "- Killer power and speed rush \n - Great at setting the edge",
      weaknesses: "- Needs to work on his pass-rush moves and change of direction",
      grade: 81.2,
      height: 78.0,
      weight: 262.0,
      red_star: true
    ),
    Prospect.new(
      id: 10,
      first_name: "D'Angelo",
      last_name: "Ponds",
      school: "Indiana",
      position: "DB",
      description: "Lots of power in a small package. Plays bigger than his stature",
      strengths: "- Absolute dog. Hits like he's 6'5 240lbs.",
      weaknesses: "- Lacks the height to be a traditional outside corner",
      grade: 75,
      height: 68.6,
      weight: 182.0,
      red_star: false
    ),
    Prospect.new(
      id: 11,
      first_name: "CJ",
      last_name: "Allen",
      school: "Georgia",
      position: "LB",
      description: "Gifted Mike who can be an every down back if he can work on his coverage skills",
      strengths: "- Great at stuffing the run \n - Has the speed to work sideline to sideline",
      weaknesses: "- Lacks coverage skills",
      grade: 70,
      height: 73.0,
      weight: 230.0,
      red_star: false
    ),
    Prospect.new(
      id: 12,
      first_name: "Ja'Kobi",
      last_name: "Lane",
      school: "USC",
      position: "WR",
      description: "Tall, Long WR who is both quick and fast. Need to turn 50/50 balls into 70/30, but has great hands",
      strengths: "- Freaky athletic \n - Great Hands",
      weaknesses: "- Needs to work on beating people on the jump ball",
      grade: 69.4,
      height: 76.0,
      weight: 200.0,
      red_star: true
    ),
    Prospect.new(
      id: 13,
      first_name: "Matthew",
      last_name: "Hibner",
      school: "SMU",
      position: "TE",
      description: "Fluid TE with blocking capabilities",
      strengths: "- Great run blocker \n - Can stretch the field vertically",
      weaknesses: "- Needs work on route breaks",
      grade: 67.1,
      height: 76.0,
      weight: 251.0,
      red_star: true
    ),
    Prospect.new(
      id: 14,
      first_name: "Sam",
      last_name: "Hecht",
      school: "Ohio State",
      position: "C",
      description: "Needs development, but has good fundamentals",
      strengths: "- Great Zone Blocker",
      weaknesses: "- Light frame, lacks strength in his bottom half",
      grade: 37,
      height: 76.0,
      weight: 303.0,
      red_star: false
    ),
    Prospect.new(
      id: 15,
      first_name: "Enrique",
      last_name: "Cruz Jr.",
      school: "Kansas",
      position: "T",
      description: "Great tester, doesn't show as much on the field. Could be a guard",
      strengths: "Athletic, Run game mauler",
      weaknesses: "Bad hand placement, lacks an anchor",
      grade: 33.9,
      height: 77.5,
      weight: 313.0,
      red_star: false
    ),
    Prospect.new(
      id: 16,
      first_name: "Ryan",
      last_name: "Eckley",
      school: "Michigan State",
      position: "P",
      description: "Strong punter that can launch it. Needs work on technique",
      strengths: "- Rocket for a leg",
      weaknesses: "- Needs to work on coffin corner kicks",
      grade: 30.8,
      height: 73.0,
      weight: 200.0,
      red_star: true
    ),
    Prospect.new(
      id: 17,
      first_name: "Trey",
      last_name: "Smack",
      school: "Florida",
      position: "K",
      description: "Clutch kicker when under pressure. Can be molded into a starter in the league",
      strengths: "- Consistent in short to medium distance",
      weaknesses: "- Can struggle at distance. \n - Drifts kicks left",
      grade: 25.6,
      height: 73.0,
      weight: 188.0,
      red_star: false
    ),
    Prospect.new(
      id: 18,
      first_name: "Rayshaun",
      last_name: "Benny",
      school: "Michigan",
      position: "IDL",
      description: "Run stuffing IDL that can provide interior pressure",
      strengths: "- Stout in the run game. \n - Can find his way through blocks to get to the QB",
      weaknesses: "- Need to work on weight. \n - Sometimes overplays his gap",
      grade: 15.4,
      height: 75.0,
      weight: 298.0,
      red_star: true
    )
  ]

  class << self
    def all
      @prospects
    end

    def ranked
      @prospects.sort_by { |prospect| -prospect.grade }
    end

    def find(id)
      @prospects.find { |prospect| prospect.id == id.to_i }
    end

    def add(attributes)
      prospect = Prospect.new(
        id: next_id,
        first_name: attributes[:first_name],
        last_name: attributes[:last_name],
        school: attributes[:school],
        position: attributes[:position],
        description: attributes[:description],
        strengths: attributes[:strengths],
        weaknesses: attributes[:weaknesses],
        grade: attributes[:grade],
        height: attributes[:height],
        weight: attributes[:weight],
        red_star: attributes[:red_star]
      )

      @prospects << prospect
      prospect
    end

    def update(id, attributes)
      prospect = find(id)

      return unless prospect

      prospect.first_name = attributes[:first_name]
      prospect.last_name = attributes[:last_name]
      prospect.school = attributes[:school]
      prospect.position = attributes[:position]
      prospect.description = attributes[:description]
      prospect.strengths = attributes[:strengths]
      prospect.weaknesses = attributes[:weaknesses]
      prospect.grade = normalize_grade(attributes[:grade])
      prospect.height = attributes[:height]
      prospect.weight = attributes[:weight]
      prospect.red_star = normalize_boolean(attributes[:red_star])

      prospect
    end

    def delete(id)
      prospect = find(id)

      return unless prospect

      @prospects.delete(prospect)
    end

    def to_csv(prospects)
      headers = [
        "Big Board Rank",
        "First Name",
        "Last Name",
        "Full Name",
        "School",
        "Position",
        "Height",
        "Weight",
        "Description",
        "Strengths",
        "Weaknesses",
        "Grade",
        "Red Star"
      ]

      CSV.generate(headers: true) do |csv|
        csv << headers

        prospects.each do |prospect|
          csv << [
            prospect.id,
            prospect.first_name,
            prospect.last_name,
            prospect.full_name,
            prospect.school,
            prospect.position,
            prospect.height,
            prospect.weight,
            prospect.description,
            prospect.strengths,
            prospect.weaknesses,
            prospect.grade,
            prospect.red_star
          ]
        end
      end
    end

    private

    def next_id
      return 1 if @prospects.empty?

      @prospects.map(&:id).max + 1
    end

    def normalize_grade(value)
      value.to_f.clamp(0.0, 100.0).round(1)
    end

    def normalize_boolean(value)
      ActiveModel::Type::Boolean.new.cast(value)
    end
  end
end
