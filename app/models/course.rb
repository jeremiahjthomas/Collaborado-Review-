class Course < ApplicationRecord
  belongs_to :creator, class_name: "User", foreign_key: "created_by", optional: true

  has_many :course_enrollments, dependent: :destroy
  has_many :users, through: :course_enrollments

  has_many :channels, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :department, presence: true, inclusion: { in: :department_codes }
  validates :course_code, presence: true, format: { with: /\A\d+\z/, message: "must be a number" }

  after_create :ensure_default_channel

  # Department constants
  DEPARTMENTS = {
    "ACCT" => "Accounting",
    "AEGD" => "Adv Ed Gen Dentistry",
    "AERO" => "Aerospace Engineering",
    "AERS" => "Aerospace Studies",
    "AFST" => "Africana Studies",
    "AGCJ" => "Ag Comm & Journalism",
    "AGEC" => "Agricultural Economics",
    "AGLS" => "Ag & Life Sciences",
    "AGSC" => "Agricultural Science",
    "AGSM" => "Agricultrl Systems Mgmt",
    "ALEC" => "Ag Leadrshp, Ed & Comm",
    "ALED" => "Ag Leadership & Dev",
    "ANSC" => "Animal Science",
    "ANTH" => "Anthropology",
    "ARAB" => "Arabic",
    "ARCH" => "Architecture",
    "AREN" => "Architectural Engr",
    "ARSC" => "Arts & Sciences",
    "ARTS" => "Art",
    "ASCC" => "Academic Success Center",
    "ASIA" => "Asian Studies",
    "ASTR" => "Astronomy",
    "ATMO" => "Atmospheric Sciences",
    "ATTR" => "Athletic Training",
    "BAEN" => "Biological & Ag Engr",
    "BESC" => "Bioenvironmental Sci",
    "BICH" => "Biochemistry",
    "BIMS" => "Biomedical Science",
    "BIOL" => "Biology",
    "BIOT" => "Biotechnology",
    "BMEN" => "Biomedical Engineering",
    "BUAD" => "Business Administration",
    "BUSH" => "Geo. Bush School of Gov",
    "BUSN" => "Mays Business School",
    "CARC" => "College of Architecture",
    "CHEM" => "Chemistry",
    "CHEN" => "Chemical Engineering",
    "CHIN" => "Chinese",
    "CLAS" => "Classics",
    "CLAT" => "College of Arts & Sci",
    "CLBA" => "Mays Business School",
    "CLEN" => "College of Engineering",
    "COMM" => "Communication",
    "COSC" => "Construction Science",
    "CPSY" => "Counseling Psychology",
    "CSCE" => "Computer Sci & Engr",
    "CULN" => "Culinology",
    "CVEN" => "Civil Engineering",
    "CYBR" => "Cybersecurity",
    "DAEN" => "Data Engineering",
    "DASC" => "Dairy Science",
    "DCED" => "Dance Education",
    "DDHS" => "Dental Hygiene",
    "DPHS" => "Dental Public Health",
    "ECCB" => "Eco & Conservation Biol",
    "ECEN" => "Electrical & Comp Engr",
    "ECMT" => "Econometrics",
    "ECON" => "Economics",
    "EDAD" => "Educational Admin",
    "EDCI" => "Educ Curriculum & Dev",
    "EDHP" => "Ed Healthcare Prof",
    "EEBL" => "Ecology & Evol Biology",
    "EHRD" => "Ed Human Res Develop",
    "ENDO" => "Endodontics",
    "ENDS" => "Environmental Design",
    "ENGL" => "English",
    "ENGR" => "Engineering",
    "ENGY" => "Energy",
    "ENSS" => "Envion Systems Science",
    "ENTC" => "Engineering Technology",
    "ENTO" => "Entomology",
    "ENTR" => "Entrepreneurship",
    "EPSY" => "Educational Psychology",
    "ESET" => "Electronic Sys Eng Tech",
    "ESST" => "Envir & Sustain Studies",
    "EURO" => "European Studies",
    "EVEN" => "Environmental Engr",
    "FILM" => "Film Studies",
    "FINC" => "Finance",
    "FINP" => "Financial Planning",
    "FIVS" => "Forensic & Inv Science",
    "FORS" => "Forensic Healthcare",
    "FREN" => "French",
    "FSTC" => "Food Science & Tech",
    "FYEX" => "First Year Experience",
    "GENE" => "Genetics",
    "GEOG" => "Geography",
    "GEOL" => "Geology",
    "GEOP" => "Geophysics",
    "GEOS" => "Geosciences",
    "GERM" => "German",
    "GLST" => "Global Studies",
    "HBEH" => "Health Behavior",
    "HISP" => "Hispanic Studies",
    "HIST" => "History",
    "HLTH" => "Health",
    "HMGT" => "Hosp, Hotel Mgmt, Tour",
    "HONR" => "Honors",
    "HORT" => "Horticultural Sciences",
    "IBST" => "Institute Biosci & Tech",
    "IBUS" => "International Business",
    "IDIS" => "Industrial Distribution",
    "INST" => "Interdisciplinary Studies",
    "INTA" => "International Affairs",
    "ISEN" => "Indust & Systems Engr",
    "ISTM" => "Mgmt Info Systems",
    "ITAL" => "Italian",
    "ITDE" => "Interdisciplinary Engr",
    "ITSV" => "Info Tech Service Mgmt",
    "JAPN" => "Japanese",
    "JOUR" => "Journalism",
    "JWST" => "Jewish Studies",
    "KINE" => "Kinesiology",
    "LAND" => "Landscape Architecture",
    "LAW" => "Law",
    "LDEV" => "Land Development",
    "LDTC" => "Learning Design & Techn",
    "LING" => "Linguistics",
    "LMAS" => "Latino/Mex Amer Studies",
    "LTPS" => "Learn Tech & Perf Sys",
    "MASC" => "Integrated Math & Sci",
    "MATH" => "Mathematics",
    "MCMD" => "Molecular Cell Medicine",
    "MEEN" => "Mechanical Engineering",
    "MEMA" => "Mechanics and Materials",
    "MGMT" => "Management",
    "MKTG" => "Marketing",
    "MLSC" => "Military Science",
    "MMET" => "Mfg & Mech Engr Tech",
    "MODL" => "Modern Languages",
    "MPHY" => "Medical Physiology",
    "MPIM" => "Microbial Pathogen Imm",
    "MSCI" => "Medical Sciences",
    "MSEN" => "Materials Science & Engr",
    "MSTC" => "Music Technology",
    "MTDE" => "Multidisciplinary Engr",
    "MUSC" => "Music",
    "MUST" => "Museum Studies",
    "MXET" => "Multidiscip Engr Tech",
    "NEXT" => "Neuro Exper Therapeutic",
    "NRSC" => "Neuroscience",
    "NUEN" => "Nuclear Engineering",
    "NURS" => "Nursing",
    "NUTR" => "Nutrition",
    "NVSC" => "Naval Science",
    "OBIO" => "Oral Biology",
    "OCEN" => "Ocean Engineering",
    "OCNG" => "Oceanography",
    "OMFP" => "Oral & Maxillofac Path",
    "OMFR" => "Oral & Maxillofac Radio",
    "OMFS" => "Oral & Maxillofac Surg",
    "ORTH" => "Orthodontics",
    "PBSI" => "Psyc & Brain Sciences",
    "PERF" => "Performance Studies",
    "PERI" => "Peridontics",
    "PETE" => "Petroleum Engineering",
    "PHAR" => "Pharmacy",
    "PHEB" => "Public Hlth Epide Biost",
    "PHEO" => "Public Hlth Enviro Occu",
    "PHIL" => "Philosophy",
    "PHLT" => "Public Health",
    "PHPM" => "Public Hlth Pol & Mgmt",
    "PHSC" => "Pharmaceutical Sciences",
    "PHYS" => "Physics",
    "PLAN" => "Urban Planning",
    "PLPA" => "Plant Pathology",
    "POLS" => "Political Science",
    "POSC" => "Poultry Science",
    "PROS" => "Prosthodontics",
    "PSAA" => "Public Service & Admin",
    "PVFA" => "Perf Vis Fine Arts",
    "RDNG" => "Reading",
    "RELS" => "Religious Studies",
    "RPTS" => "Rec, Park & Tourism Sci",
    "RUSS" => "Russian",
    "RWFM" => "Rang Wild & Fish Mgmt",
    "SCMT" => "Supply Chain Mgmt",
    "SCSC" => "Soil and Crop Sciences",
    "SENG" => "Safety Engineering",
    "SOCI" => "Sociology",
    "SOMS" => "Schl of Military Sciences",
    "SOPH" => "School of Public Health",
    "SPAN" => "Spanish",
    "SPED" => "Special Education",
    "SPMT" => "Sport Management",
    "SPSY" => "School Psychology",
    "SSEN" => "Subsea Engineering",
    "STAT" => "Statistics",
    "TCMG" => "Technology Management",
    "TCMT" => "Technical Management",
    "TEED" => "Teacher Education",
    "THEA" => "Theatre",
    "UGST" => "Undergraduate Studies",
    "URPN" => "Urban & Reg Planning",
    "URSC" => "Urban Science",
    "VIBS" => "Vet Integrative Biosci",
    "VIST" => "Visual Studies",
    "VIZA" => "Visualization",
    "VLCS" => "Vet Large Animal Clin Sc",
    "VMID" => "Vet Medicine-Interdisc",
    "VPAT" => "Veterinary Pathology",
    "VSCS" => "Vet Small Animal Clin Sc",
    "VTMI" => "Veterinary Microbiology",
    "VTPB" => "Veterinary Pathobiology",
    "VTPP" => "Vet Physiology & Pharm",
    "WGST" => "Women's &Gender Studies",
    "WMHS" => "Water Mgmt & Hydrol Sci"
  }.freeze

  # Class methods
  def self.departments
    DEPARTMENTS.keys
  end

  def self.department_options
    DEPARTMENTS.map { |code, name| [ "#{code} - #{name}", code ] }
  end

  # Instance methods
  def full_code
    "#{department} #{course_code}"
  end

  def display_name
    "#{full_code} - #{name}"
  end

  def enrolled_by?(user)
    return false if user.nil?
    course_enrollments.exists?(user: user)
  end

  private

  def department_codes
    self.class.departments
  end

  def ensure_default_channel
    channels.create!(
      name: "#{name} - General Discussion",
      description: "Welcome to the general discussion channel for #{name}! This is a space for course-wide announcements, general questions, and open discussions about any topics related to the course."
    ) if channels.count.zero?
  end
end
