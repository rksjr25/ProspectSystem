class Prospect
  attr_accessor :id,
                :first_name,
                :last_name,
                :school,
                :position,
                :description,
                :strengths,
                :weaknesses,
                :grade,
                :height,
                :weight,
                :red_star

  def initialize(
    id:,
    first_name:,
    last_name:,
    school:,
    position:,
    description:,
    strengths:,
    weaknesses:,
    grade:,
    height:,
    weight:,
    red_star: false
  )
    @id = id
    @first_name = first_name
    @last_name = last_name
    @school = school
    @position = position
    @description = description
    @strengths = strengths
    @weaknesses = weaknesses
    @grade = normalize_grade(grade)
    @height = height
    @weight = weight
    @red_star = normalize_boolean(red_star)
  end

  def full_name
    "#{first_name} #{last_name}"
  end

  def as_json(*)
    {
      id: id,
      first_name: first_name,
      last_name: last_name,
      full_name: full_name,
      school: school,
      position: position,
      description: description,
      strengths: strengths,
      weaknesses: weaknesses,
      grade: grade,
      height: height,
      weight: weight,
      red_star: red_star
    }
  end

  private

  def normalize_grade(value)
    number = value.to_f.clamp(0.0, 100.0)
    number.round(1)
  end

  def normalize_boolean(value)
    ActiveModel::Type::Boolean.new.cast(value)
  end
end
