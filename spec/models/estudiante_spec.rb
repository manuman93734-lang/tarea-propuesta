require "rails_helper"

RSpec.describe Estudiante, type: :model do
  subject {
    Estudiante.new(
      nombres: "Juan",
      apellidos: "Pérez",
      carrera: "Ingeniería",
      carnet: "ABC123"
    )
  }

  it { should validate_presence_of(:nombres) }
  it { should validate_presence_of(:apellidos) }
  it { should validate_presence_of(:carrera) }
  it { should validate_presence_of(:carnet) }
  it { should validate_uniqueness_of(:carnet).case_insensitive }
end
