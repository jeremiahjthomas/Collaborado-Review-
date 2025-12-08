# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Create specific users for the project group
users_data = [
  { email: 'bvsnithin412@tamu.edu', netid: 'bvsnithin412', first: 'Nithin', last: 'BVS' },
  { email: 'htumu@tamu.edu', netid: 'htumu', first: 'Hasitha', last: 'Tumu' },
  { email: 'katelyn.brown@tamu.edu', netid: 'katelyn.brown', first: 'Katelyn', last: 'Brown' },
  { email: 'mihirsanjay@tamu.edu', netid: 'mihirsanjay', first: 'Mihir', last: 'Sanjay' }
]

users_data.each do |u|
  User.find_or_create_by!(email: u[:email]) do |user|
    user.netid = u[:netid]
    user.first_name = u[:first]
    user.last_name = u[:last]
    user.role = 'admin'
  end
end

# Update existing users to admin role if they already exist
User.where(email: users_data.map { |u| u[:email] }).update_all(role: 'admin')

creator = User.find_by!(email: 'bvsnithin412@tamu.edu')

courses = [
  # --- CSCE Graduate Courses ---
  {
    name: "Programming with C and Java",
    crn: "CSCE601",
    description: "Survey of the C and Java programming languages, including principles of procedural and object-oriented languages.",
    created_by: creator.id
  },
  {
    name: "Object-Oriented Programming",
    crn: "CSCE602",
    description: "Teaches Object-Oriented Programming in C++; software engineering techniques presented to teach how to build high quality software.",
    created_by: creator.id
  },
  {
    name: "Database Systems and Applications",
    crn: "CSCE603",
    description: "Introduction to the concepts and design methodologies of database systems for non-computer science majors.",
    created_by: creator.id
  },
  {
    name: "Programming Languages",
    crn: "CSCE604",
    description: "Study in the design space of programming languages, covering language processing, formalisms to describe semantics.",
    created_by: creator.id
  },
  {
    name: "Compiler Design",
    crn: "CSCE605",
    description: "Advanced topics in compiler writing; parser generators and compiler-compilers; dynamic storage and scope resolution.",
    created_by: creator.id
  },
  {
    name: "Software Engineering",
    crn: "CSCE606",
    description: "Development of advanced concepts in software engineering; software development environments as a mechanism for enhancing productivity.",
    created_by: creator.id
  },
  {
    name: "Database Systems",
    crn: "CSCE608",
    description: "Database modeling techniques; expressiveness in query languages including knowledge representation.",
    created_by: creator.id
  },
  {
    name: "Operating Systems",
    crn: "CSCE611",
    description: "Review of computer architecture hardware/software evolution leading to contemporary operating systems.",
    created_by: creator.id
  },
  {
    name: "Applied Networks and Distributed Processing",
    crn: "CSCE612",
    description: "Fundamentals, including network design and protocol analysis, in the context of computer communications.",
    created_by: creator.id
  },
  {
    name: "Advanced Operating Systems",
    crn: "CSCE613",
    description: "Analysis of algorithms in computer operating systems; sequencing and control algorithms supporting concurrent processes.",
    created_by: creator.id
  },
  {
    name: "Computer Architecture",
    crn: "CSCE614",
    description: "Reviews of von Neumann architecture and its limitations; parallel computer structures and concurrent computation.",
    created_by: creator.id
  },
  {
    name: "Artificial Intelligence",
    crn: "CSCE625",
    description: "Fundamental concepts and modern methods of artificial intelligence; search, game playing, knowledge representation.",
    created_by: creator.id
  },
  {
    name: "Analysis of Algorithms",
    crn: "CSCE629",
    description: "Concrete algorithm design and analysis; abstract models to analyze the complexity of problems; NP-Completeness.",
    created_by: creator.id
  },
  {
    name: "Machine Learning",
    crn: "CSCE633",
    description: "Machine learning techniques, which include induction from examples, conceptual clustering, explanation-based learning.",
    created_by: creator.id
  },
  {
    name: "Deep Learning",
    crn: "CSCE636",
    description: "Basic concepts in neural computing; functional equivalence and convergence properties of neural network models.",
    created_by: creator.id
  },

  # --- ECEN Graduate Courses ---
  {
    name: "Mathematical Methods in Signal Processing",
    crn: "ECEN601",
    description: "Representations and algorithms for signal processing; linear algebra, vector spaces, normed and inner product spaces.",
    created_by: creator.id
  },
  {
    name: "Computer Communication and Networking",
    crn: "ECEN602",
    description: "Computer communication and computer networks; use of the International Standards Organization (ISO) seven-layer Open Systems Interconnection model.",
    created_by: creator.id
  },
  {
    name: "Linear Multivariable Systems",
    crn: "ECEN605",
    description: "Single input single output systems, multivariable systems, linear servomechanism problem and linear quadratic optimal control.",
    created_by: creator.id
  },
  {
    name: "Power System State Estimation",
    crn: "ECEN614",
    description: "The large electric power system state estimation problem; issues of network observability; bad measurements detection.",
    created_by: creator.id
  },
  {
    name: "Network Theory",
    crn: "ECEN620",
    description: "Development and application of advanced topics in circuit analysis and synthesis in both the continuous and discrete time.",
    created_by: creator.id
  },
  {
    name: "Mobile Wireless Networks",
    crn: "ECEN621",
    description: "Foundations of advanced mobile wireless networks, how they are designed, and how well they perform.",
    created_by: creator.id
  },
  {
    name: "Antennas and Propagation",
    crn: "ECEN638",
    description: "Application of Maxwell's equations to determine electromagnetic fields of antennas; radiation, directional arrays.",
    created_by: creator.id
  },
  {
    name: "Digital Image Processing and Computer Vision",
    crn: "ECEN642",
    description: "Digital Image Processing and computer vision techniques; stresses filtering, intensity transformations, compression.",
    created_by: creator.id
  },
  {
    name: "Probability and Random Processes",
    crn: "ECEN646",
    description: "Concepts of probability and random processes necessary for advanced study of information science, digital communications.",
    created_by: creator.id
  },
  {
    name: "Pattern Recognition",
    crn: "ECEN649",
    description: "Optimal classification; parametric and nonparametric classification; support vector machines; neural networks.",
    created_by: creator.id
  },
  {
    name: "VLSI Systems Design",
    crn: "ECEN654",
    description: "Design and fabrication of microelectronic circuits such as registers, selectors, PLAs, sequential and micoprogrammed machines.",
    created_by: creator.id
  },
  {
    name: "Power System Stability",
    crn: "ECEN667",
    description: "Steady-state, dynamic and transient stability of power systems; solution techniques; effect of generator control systems.",
    created_by: creator.id
  },
  {
    name: "Introduction to Quantum Computing",
    crn: "ECEN674",
    description: "Introduces the quantum mechanics, quantum gates, quantum circuits and quantum hardware of potential quantum computers.",
    created_by: creator.id
  },
  {
    name: "Wireless Communication Systems",
    crn: "ECEN683",
    description: "Wireless applications, modulation formats, wireless channel models and simulation techniques.",
    created_by: creator.id
  },
  {
    name: "Data Science Capstone",
    crn: "ECEN725",
    description: "Application of data science methods including machine learning to research problems; team project-based training.",
    created_by: creator.id
  },

  # --- MEEN Graduate Courses ---
  {
    name: "Advanced Product Design",
    crn: "MEEN601",
    description: "Design methodology, functional design, innovation, parameter analysis, design for reliability, manufacturability and strength.",
    created_by: creator.id
  },
  {
    name: "Modeling and Analysis of Mechanical Systems",
    crn: "MEEN602",
    description: "State spaces and vector algebra with applications to static, dynamic and controls systems.",
    created_by: creator.id
  },
  {
    name: "Theory of Elasticity",
    crn: "MEEN603",
    description: "Analysis of stress and strain in two and three dimensions, equilibrium and compatibility equations.",
    created_by: creator.id
  },
  {
    name: "Gas Dynamics",
    crn: "MEEN605",
    description: "Overview of gas flows at Mach numbers wherein the fluid can no longer be assumed incompressible.",
    created_by: creator.id
  },
  {
    name: "Continuum Mechanics",
    crn: "MEEN608",
    description: "Development of field equations for analysis of continua (solids as well as fluids); conservation laws.",
    created_by: creator.id
  },
  {
    name: "Mechanics of Robot Manipulators",
    crn: "MEEN612",
    description: "Forward and inverse kinematics and differential kinematics of robot manipulators, path planning, motion planning.",
    created_by: creator.id
  },
  {
    name: "Engineering Dynamics",
    crn: "MEEN613",
    description: "Three dimensional study of dynamics of particles and rigid bodies and application to engineering problems.",
    created_by: creator.id
  },
  {
    name: "Advanced Engineering Thermodynamics",
    crn: "MEEN615",
    description: "Theories of thermodynamics and their application to more involved problems in engineering practice and design.",
    created_by: creator.id
  },
  {
    name: "Mechanical Vibrations",
    crn: "MEEN617",
    description: "Theory of linear vibrations of finite and infinite number of degree of freedom systems via Lagrange, Newtonian and Energy approaches.",
    created_by: creator.id
  },
  {
    name: "Fluid Mechanics",
    crn: "MEEN621",
    description: "Dynamics of two-dimensional incompressible and compressible fluids; viscous flow in laminar and turbulent layers.",
    created_by: creator.id
  },
  {
    name: "Intermediate Heat Transfer",
    crn: "MEEN630",
    description: "Application of basic laws to the analysis of heat and mass transfer; exact and approximate solutions.",
    created_by: creator.id
  },
  {
    name: "Combustion Science and Engineering",
    crn: "MEEN633",
    description: "Fuels and combustion, mass transfer, transport properties, conservation laws, droplet, particle and slurry combustion.",
    created_by: creator.id
  },
  {
    name: "Experimental Methods in Heat Transfer",
    crn: "MEEN643",
    description: "Experimental methods including experiment planning and design, mechanics of measurements, error and uncertainty analysis.",
    created_by: creator.id
  },
  {
    name: "Control System Design",
    crn: "MEEN651",
    description: "Frequency domain design of SISO systems for performance and sensitivity reduction; applications of Kalman filter.",
    created_by: creator.id
  },
  {
    name: "Mechatronics",
    crn: "MEEN667",
    description: "Mechatronics; logic circuits in mechanical systems; electrical-mechanical interfacing; analysis and applications.",
    created_by: creator.id
  },

  # --- AERO Graduate Courses ---
  {
    name: "Advanced Aerodynamics",
    crn: "AERO601",
    description: "Theoretical and approximate solutions for steady and unsteady incompressible flows and steady transonic flows; applications to airfoil, wing and whole-vehicle aerodynamics.",
    created_by: creator.id
  },
  {
    name: "The Theory of Fluid Mechanics",
    crn: "AERO602",
    description: "Entry-level theory of fluid mechanics with emphasis on viscous subsonic flows; governing principles and equations, exact solutions to simple problems.",
    created_by: creator.id
  },
  {
    name: "Continuum Mechanics",
    crn: "AERO603",
    description: "Development of field equations for analysis of continua (solids as well as fluids); conservation laws; kinematics, constitutive behavior of solids and fluids.",
    created_by: creator.id
  },
  {
    name: "Aerospace Structural Design",
    crn: "AERO604",
    description: "Overall structural integrity of complete aerospace systems; structures subjected to critical loads; design considerations in aerospace structures.",
    created_by: creator.id
  },
  {
    name: "Theory of Elasticity",
    crn: "AERO605",
    description: "Analysis of stress and strain in two and three dimensions, equilibrium and compatibility equations, strain energy methods.",
    created_by: creator.id
  },
  {
    name: "Multifunctional Materials",
    crn: "AERO606",
    description: "In-depth analysis of multifunctional materials and composites, and their novel applications.",
    created_by: creator.id
  },
  {
    name: "Aerospace Human Systems Integration - Bioastronautics",
    crn: "AERO607",
    description: "Fundamental interdisciplinary topics related to research, engineering, and manufacturing of systems to support humans in spaceflight.",
    created_by: creator.id
  },
  {
    name: "Nanomechanics",
    crn: "AERO608",
    description: "Application of mechanics concepts to nano-scale behavior of materials; review of continuum mechanics; extensions to generalized continua.",
    created_by: creator.id
  },
  {
    name: "Space Domain Awareness",
    crn: "AERO610",
    description: "Astronautical and astrodynamical topics pertinent to Space Domain Awareness; Resident Space Objects in Earth orbit and in the Earth-moon system.",
    created_by: creator.id
  },
  {
    name: "Human Performance in Aerospace Environments",
    crn: "AERO614",
    description: "Introduction to current physiological and psychological aspects affecting human performance during space missions using a quantitative approach.",
    created_by: creator.id
  },
  {
    name: "Computational Fluid Dynamics for Aerospace Applications",
    crn: "AERO615",
    description: "Methods for solving internal and external flow problems; viscous and inviscid compressible flow, Euler, Navier-Stokes and Large Eddy Simulation solvers.",
    created_by: creator.id
  },
  {
    name: "Spacecraft Dynamics and Control",
    crn: "AERO622",
    description: "Elements of analytical dynamics; modeling different types of spacecraft and control systems, sensors, and actuators; stability.",
    created_by: creator.id
  },
  {
    name: "Optimal Spacecraft Attitude and Orbital Maneuvers",
    crn: "AERO623",
    description: "Application of optimization and optimal control techniques to spacecraft maneuver problems; computation of open loop and feedback controls.",
    created_by: creator.id
  },
  {
    name: "Celestial Mechanics",
    crn: "AERO624",
    description: "Analytical and numerical methods for computing spacecraft orbits under the influence of gravitational, aerodynamic, thrust and other forces.",
    created_by: creator.id
  },
  {
    name: "Modern Control of Aerospace Systems",
    crn: "AERO625",
    description: "Linear and nonlinear controllers for aircraft and spacecraft; state and output feedback of sampled-data control systems.",
    created_by: creator.id
  },

  # --- CVEN Graduate Courses ---
  {
    name: "Environmental Engineering Processes III",
    crn: "CVEN601",
    description: "Biological processes that describe behavior of materials in natural and engineered environmental systems including fundamental theory of kinetics.",
    created_by: creator.id
  },
  {
    name: "Remote Sensing in Hydrology",
    crn: "CVEN602",
    description: "Precipitation; evaporation; soil moisture; snow and ice; terrestrial water storage variations; land surface properties; water quality.",
    created_by: creator.id
  },
  {
    name: "Engineering Analysis of Treatment Systems",
    crn: "CVEN604",
    description: "Theory of processes used to treat water and wastewater; applications of theory to design and operation of treatment systems.",
    created_by: creator.id
  },
  {
    name: "Engineering Aspects of Air Quality",
    crn: "CVEN607",
    description: "Characterization of air contaminants; health effects and legal aspects; dispersion of pollutants in the atmosphere.",
    created_by: creator.id
  },
  {
    name: "Environmental Risk Assessment",
    crn: "CVEN610",
    description: "Risk assessment of the environment and human exposure in a statistically-based approach to determine allowable levels of exposure.",
    created_by: creator.id
  },
  {
    name: "Tools for Highway Materials and Pavement Design",
    crn: "CVEN612",
    description: "Theory and practice in pavement design; pavement performance; structural design of pavement layers; types of materials used in pavement layers.",
    created_by: creator.id
  },
  {
    name: "Micromechanics of Civil Engineering Materials",
    crn: "CVEN613",
    description: "Discrete-particle and continuum micromechanics energy principles; finite-element and discrete-element formulations for constitutive modeling.",
    created_by: creator.id
  },
  {
    name: "Structural Design of Pavements",
    crn: "CVEN615",
    description: "Characteristics of pavement loads, stress analysis in pavements, design practices, construction, rehabilitation and maintenance.",
    created_by: creator.id
  },
  {
    name: "Systems Design of Pavements",
    crn: "CVEN616",
    description: "Optimization of the design of rigid and flexible pavement systems; empirical and mechanistic stochastic structural subsystems.",
    created_by: creator.id
  },
  {
    name: "Traffic Engineering: Characteristics",
    crn: "CVEN617",
    description: "Human, vehicular and traffic characteristics as they relate to driver-vehicle-roadway operational systems; traffic studies and methods of analysis.",
    created_by: creator.id
  },
  {
    name: "Traffic Engineering: Operations",
    crn: "CVEN618",
    description: "Advanced theory and application of traffic control; signalization and freeway operations.",
    created_by: creator.id
  },
  {
    name: "Environmental Engineering Processes I",
    crn: "CVEN619",
    description: "Physical processes that describe behavior of materials in natural and engineered environmental systems including transport phenomenon.",
    created_by: creator.id
  },
  {
    name: "Environmental Engineering Processes II",
    crn: "CVEN620",
    description: "Chemical processes that describe behavior of materials in natural and engineered environmental systems including neutralization, precipitation.",
    created_by: creator.id
  },
  {
    name: "Advanced Reinforced Concrete Design",
    crn: "CVEN621",
    description: "Reinforced concrete principles; analysis of rigid building frames, design of building frames, slabs, biaxially loaded columns.",
    created_by: creator.id
  },
  {
    name: "Properties of Concrete",
    crn: "CVEN622",
    description: "Materials, properties and behavior of concrete; cement, cement types, aggregate characteristics; properties of fresh concrete.",
    created_by: creator.id
  },

  # --- ISEN Graduate Courses ---
  {
    name: "Applications of Random Processes",
    crn: "ISEN602",
    description: "Introduction to probability and random processes as a basis for studying topics in industrial engineering and operations research.",
    created_by: creator.id
  },
  {
    name: "Industrial Case Analysis",
    crn: "ISEN608",
    description: "Practice in applications of principles to the solution of actual case problems involving broad management decisions.",
    created_by: creator.id
  },
  {
    name: "Probability for Engineering Decisions",
    crn: "ISEN609",
    description: "Introduction to probability and stochastic processes for characterization of uncertainty in engineering decisions.",
    created_by: creator.id
  },
  {
    name: "Engineering Data Analysis",
    crn: "ISEN613",
    description: "Selected topics in probability and data analysis for quality in engineering problems; measurement principles, data collection and data analysis.",
    created_by: creator.id
  },
  {
    name: "Advanced Quality Control",
    crn: "ISEN614",
    description: "Advanced methods applied to quality control and anomaly detection; classical treatments and recent developments in statistical process control.",
    created_by: creator.id
  },
  {
    name: "Production and Inventory Control",
    crn: "ISEN615",
    description: "Model development for inventory management and for production planning; production control models for line balancing, lot sizing.",
    created_by: creator.id
  },
  {
    name: "Design and Analysis of Industrial Experiments",
    crn: "ISEN616",
    description: "Fundamental theory, concepts and procedures required for industrial experimental design, statistical data analysis, and model building.",
    created_by: creator.id
  },
  {
    name: "Quantitative Models for Supply Chain Coordination",
    crn: "ISEN617",
    description: "Concepts, complexities, and models pertaining to supply chain management and relation of those to recent practical initiatives.",
    created_by: creator.id
  },
  {
    name: "Analysis and Prediction",
    crn: "ISEN619",
    description: "Data-mining methods and data-driven models; statistical model building and parameter estimation for Markov processes.",
    created_by: creator.id
  },
  {
    name: "Survey of Optimization",
    crn: "ISEN620",
    description: "Theory and numerical methods for deterministic linear and nonlinear optimization; topics include linear programming, unconstrained-nonlinear optimization.",
    created_by: creator.id
  },
  {
    name: "Heuristic Optimization",
    crn: "ISEN621",
    description: "Focus on heuristic optimization methods that search beyond local optima; includes neighborhood search methods and advanced search strategies.",
    created_by: creator.id
  },
  {
    name: "Linear Programming",
    crn: "ISEN622",
    description: "Development of the mathematics and algorithms associated with linear programming; convex sets and cones, polyhedral sets, duality theory.",
    created_by: creator.id
  },
  {
    name: "Nonlinear and Dynamic Programming",
    crn: "ISEN623",
    description: "Understanding of algorithms for nonlinear optimatization; development of optimality conditions and different types of algorithms.",
    created_by: creator.id
  },
  {
    name: "Simulation Methods and Applications",
    crn: "ISEN625",
    description: "Fundamental methodologies of simulation modeling; random number and variate generation, statistical analysis of model output.",
    created_by: creator.id
  },
  {
    name: "Engineering Analysis for Decision Making",
    crn: "ISEN627",
    description: "Principles and application of techniques in analysis of decision processes involving engineering systems under uncertainty.",
    created_by: creator.id
  },

  # --- Undergraduate Courses ---
  {
    name: "Programming I",
    crn: "CSCE110",
    description: "Basic concepts in using computation to enhance problem solving abilities; understanding how people communicate with computers, and how computing affects society.",
    created_by: creator.id
  },
  {
    name: "Introduction to Program Design and Concepts",
    crn: "CSCE121",
    description: "Computation to enhance problem solving abilities; computational thinking; understanding how people communicate with computers, how computing affects society; design and implementation of algorithms.",
    created_by: creator.id
  },
  {
    name: "Data Structures and Algorithms",
    crn: "CSCE221",
    description: "Specification and implementation of basic abstract data types and their associated algorithms including stacks, queues, lists, sorting and selection, searching, graphs, and hashing.",
    created_by: creator.id
  },
  {
    name: "Introduction to Computer Systems",
    crn: "CSCE313",
    description: "Introduction to system support for application programs, both on single node and over network including OS application interface, inter-process communication.",
    created_by: creator.id
  },
  {
    name: "Programming Studio",
    crn: "CSCE315",
    description: "Intensive programming experience that integrates core concepts in Computer Science and familiarizes with a variety of programming/development tools and techniques.",
    created_by: creator.id
  },
  {
    name: "Operating Systems",
    crn: "CSCE410",
    description: "Hardware/software evolution leading to contemporary operating systems; basic operating systems concepts; methods of operating systems design and construction.",
    created_by: creator.id
  },
  {
    name: "Artificial Intelligence",
    crn: "CSCE420",
    description: "Fundamental concepts and techniques of intelligent systems; representation and interpretation of knowledge on a computer; search strategies and control.",
    created_by: creator.id
  },
  {
    name: "Electrical Circuit Theory",
    crn: "ECEN214",
    description: "Resistive circuits including circuit laws, network reduction, nodal analysis, mesh analysis; introduction to operational amplifiers; circuit analysis with inductors and capacitors.",
    created_by: creator.id
  },
  {
    name: "Introduction to Digital Systems Design",
    crn: "ECEN248",
    description: "Combinational and sequential digital system design techniques; design of practical digital systems.",
    created_by: creator.id
  },
  {
    name: "Signals and Systems",
    crn: "ECEN314",
    description: "Introduction to the continuous-time and discrete-time signals and systems; time domain characterization of linear time-invariant systems; Fourier analysis.",
    created_by: creator.id
  },
  {
    name: "Electronics",
    crn: "ECEN325",
    description: "Electronic systems; linear circuits; operational amplifiers and applications; diodes, field effect transistors, bipolar transistors; amplifiers and nonlinear circuits.",
    created_by: creator.id
  },
  {
    name: "Computer Architecture and Design",
    crn: "ECEN350",
    description: "Computer architecture and design; use of register transfer languages and simulation tools to describe and simulate computer operation.",
    created_by: creator.id
  },
  {
    name: "Electrical Design Laboratory I",
    crn: "ECEN403",
    description: "Application of design process and project engineering as practiced in industry; team approach to the design process; development of a project proposal.",
    created_by: creator.id
  },
  # MEEN Undergraduate Courses
  {
    name: "Statics and Particle Dynamics",
    crn: "MEEN221",
    description: "Application of the fundamental principles of Newtonian mechanics to the statics and dynamics of particles; equilibrium of trusses, frames, beams and other rigid bodies.",
    created_by: creator.id
  },
  {
    name: "Principles of Thermodynamics",
    crn: "MEEN315",
    description: "Theory and application of energy methods in engineering; conservation of mass and energy; energy transfer by heat, work and mass; thermodynamic properties.",
    created_by: creator.id
  },
  {
    name: "Fluid Mechanics",
    crn: "MEEN344",
    description: "Application of laws of statics, buoyancy, stability, energy and momentum to behavior of ideal and real fluids; dimensional analysis and similitude.",
    created_by: creator.id
  },
  {
    name: "Dynamics and Vibrations",
    crn: "MEEN363",
    description: "Application of Newtonian and energy methods to model dynamic systems (particles and rigid bodies) with ordinary differential equations.",
    created_by: creator.id
  },
  {
    name: "Introduction to Mechanical Engineering Design",
    crn: "MEEN401",
    description: "The design innovation process; need definition, functional analysis, performance requirements and evaluation criteria, conceptual design evaluation.",
    created_by: creator.id
  },

  # --- Additional Departments ---
  {
    name: "Survey of Accounting Principles",
    crn: "ACCT209",
    description: "Introduction to the fundamental concepts of financial accounting, including the recording of business transactions and the preparation of financial statements.",
    created_by: creator.id
  },
  {
    name: "Financial Reporting",
    crn: "ACCT327",
    description: "In-depth study of financial reporting standards and practices, focusing on asset valuation, liability recognition, and equity measurement.",
    created_by: creator.id
  },
  {
    name: "Accounting Concepts and Procedures",
    crn: "ACCT640",
    description: "Advanced analysis of accounting frameworks, emphasizing the interpretation of financial data for managerial decision-making.",
    created_by: creator.id
  },
  {
    name: "Introduction to Africana Studies",
    crn: "AFST201",
    description: "An interdisciplinary overview of the history, culture, and contributions of people of African descent globally.",
    created_by: creator.id
  },
  {
    name: "Social and Political History of Black People",
    crn: "AFST302",
    description: "Examination of the social movements and political struggles that have shaped the Black experience in the Americas.",
    created_by: creator.id
  },
  {
    name: "Research in Africana Studies",
    crn: "AFST401",
    description: "Capstone seminar focusing on methodologies and critical analysis in the field of Africana Studies.",
    created_by: creator.id
  },
  {
    name: "Introduction to Agricultural Economics",
    crn: "AGEC105",
    description: "Fundamental economic principles applied to agricultural production, marketing, and consumption.",
    created_by: creator.id
  },
  {
    name: "Marketing Agricultural Products",
    crn: "AGEC314",
    description: "Strategies and systems for marketing agricultural commodities and food products in domestic and international markets.",
    created_by: creator.id
  },
  {
    name: "Agricultural Policy",
    crn: "AGEC429",
    description: "Analysis of government policies affecting agriculture, including farm subsidies, trade agreements, and environmental regulations.",
    created_by: creator.id
  },
  {
    name: "General Animal Science",
    crn: "ANSC107",
    description: "Overview of the livestock industry, covering breeding, feeding, management, and marketing of farm animals.",
    created_by: creator.id
  },
  {
    name: "Principles of Animal Nutrition",
    crn: "ANSC303",
    description: "Study of nutrients, digestion, and metabolism in animals, with application to ration formulation.",
    created_by: creator.id
  },
  {
    name: "Reproduction in Farm Animals",
    crn: "ANSC433",
    description: "Physiological mechanisms of reproduction in livestock and application of reproductive technologies.",
    created_by: creator.id
  },
  {
    name: "Introduction to Archaeology",
    crn: "ANTH202",
    description: "Survey of archaeological methods and theories used to reconstruct past human societies from material remains.",
    created_by: creator.id
  },
  {
    name: "Anthropology of the Human Life Course",
    crn: "ANTH301",
    description: "Cross-cultural examination of human development from birth to death, exploring biological and social transitions.",
    created_by: creator.id
  },
  {
    name: "Biological Anthropology",
    crn: "ANTH601",
    description: "Advanced study of human evolution, primatology, and human biological variation.",
    created_by: creator.id
  },
  {
    name: "Architecture Design I",
    crn: "ARCH205",
    description: "Fundamental design studio introducing spatial organization, form, and the design process in architecture.",
    created_by: creator.id
  },
  {
    name: "History and Theory of Modern Architecture",
    crn: "ARCH350",
    description: "Critical survey of architectural movements, theories, and key figures from the 19th century to the present.",
    created_by: creator.id
  },
  {
    name: "Advanced Architectural Design",
    crn: "ARCH605",
    description: "Graduate-level design studio focusing on complex architectural problems and innovative solutions.",
    created_by: creator.id
  },
  {
    name: "Design I",
    crn: "ARTS103",
    description: "Introduction to two-dimensional design principles, color theory, and visual composition.",
    created_by: creator.id
  },
  {
    name: "Painting I",
    crn: "ARTS305",
    description: "Exploration of painting techniques, materials, and color mixing, emphasizing individual expression.",
    created_by: creator.id
  },
  {
    name: "Printmaking",
    crn: "ARTS311",
    description: "Introduction to traditional and contemporary printmaking processes, including relief, intaglio, and screen printing.",
    created_by: creator.id
  },
  {
    name: "Basic Astronomy",
    crn: "ASTR101",
    description: "Descriptive survey of the solar system, stars, galaxies, and the universe for non-science majors.",
    created_by: creator.id
  },
  {
    name: "Survey of Astronomy",
    crn: "ASTR314",
    description: "Comprehensive overview of modern astronomy, covering stellar evolution, galactic structure, and cosmology.",
    created_by: creator.id
  },
  {
    name: "Stars and Galaxies",
    crn: "ASTR401",
    description: "Detailed physical study of the structure and evolution of stars and the dynamics of galaxies.",
    created_by: creator.id
  },
  {
    name: "Weather and Climate",
    crn: "ATMO201",
    description: "Introduction to the physical processes governing the atmosphere, weather patterns, and climate systems.",
    created_by: creator.id
  },
  {
    name: "Instruments and Observations",
    crn: "ATMO335",
    description: "Theory and practice of meteorological instrumentation and the analysis of atmospheric data.",
    created_by: creator.id
  },
  {
    name: "Synoptic-Dynamic Meteorology",
    crn: "ATMO435",
    description: "Analysis of large-scale atmospheric motions and weather systems using dynamic principles.",
    created_by: creator.id
  },
  {
    name: "Horizons in Biological Chemistry",
    crn: "BICH107",
    description: "Introduction to the scope and impact of biochemistry in medicine, agriculture, and industry.",
    created_by: creator.id
  },
  {
    name: "Comprehensive Biochemistry I",
    crn: "BICH410",
    description: "Detailed study of the structure and function of biomolecules, including proteins, carbohydrates, and lipids.",
    created_by: creator.id
  },
  {
    name: "Principles of Biochemistry and Biophysics",
    crn: "BICH603",
    description: "Graduate-level integration of biochemical and biophysical concepts to understand cellular processes.",
    created_by: creator.id
  },
  {
    name: "Introduction to Biomedical Sciences",
    crn: "BIMS101",
    description: "Orientation to the field of biomedical sciences, career paths, and current research trends.",
    created_by: creator.id
  },
  {
    name: "Biomedical Genetics",
    crn: "BIMS320",
    description: "Study of genetic principles as they apply to human health, disease, and medical research.",
    created_by: creator.id
  },
  {
    name: "Seminar in Biomedical Sciences",
    crn: "BIMS481",
    description: "Critical review and discussion of current literature and research topics in biomedical sciences.",
    created_by: creator.id
  },
  {
    name: "Introductory Biology I",
    crn: "BIOL111",
    description: "Foundational course covering cellular biology, genetics, and evolution.",
    created_by: creator.id
  },
  {
    name: "Fundamentals of Microbiology",
    crn: "BIOL351",
    description: "Introduction to the biology of microorganisms, including bacteria, viruses, and fungi.",
    created_by: creator.id
  },
  {
    name: "Cell Biology",
    crn: "BIOL413",
    description: "Advanced study of cellular structure, function, signaling, and regulation.",
    created_by: creator.id
  },
  {
    name: "Introduction to Biomedical Engineering",
    crn: "BMEN101",
    description: "Overview of the application of engineering principles to solve problems in biology and medicine.",
    created_by: creator.id
  },
  {
    name: "Biomolecular Engineering",
    crn: "BMEN331",
    description: "Engineering analysis of biological systems at the molecular level, including thermodynamics and kinetics.",
    created_by: creator.id
  },
  {
    name: "Medical Imaging",
    crn: "BMEN420",
    description: "Principles and applications of medical imaging modalities such as X-ray, CT, MRI, and ultrasound.",
    created_by: creator.id
  },
  {
    name: "Fundamentals of Chemistry I",
    crn: "CHEM101",
    description: "Introduction to atomic structure, chemical bonding, stoichiometry, and states of matter.",
    created_by: creator.id
  },
  {
    name: "Organic Chemistry I",
    crn: "CHEM227",
    description: "Study of the structure, properties, and reactions of organic compounds, focusing on hydrocarbons.",
    created_by: creator.id
  },
  {
    name: "Quantitative Analysis",
    crn: "CHEM315",
    description: "Theory and practice of analytical chemistry, including volumetric, gravimetric, and instrumental methods.",
    created_by: creator.id
  },
  {
    name: "Elementary Chemical Engineering",
    crn: "CHEN204",
    description: "Introduction to mass and energy balances in chemical processes.",
    created_by: creator.id
  },
  {
    name: "Chemical Engineering Fluid Operations",
    crn: "CHEN304",
    description: "Fluid mechanics principles applied to chemical engineering problems, including flow in pipes and pumps.",
    created_by: creator.id
  },
  {
    name: "Process Dynamics and Control",
    crn: "CHEN425",
    description: "Analysis and design of control systems for chemical processes to ensure stability and efficiency.",
    created_by: creator.id
  },
  {
    name: "Public Speaking",
    crn: "COMM203",
    description: "Development of skills in preparing and delivering effective public speeches for various audiences.",
    created_by: creator.id
  },
  {
    name: "Theories of Communication",
    crn: "COMM305",
    description: "Survey of major theoretical perspectives in the field of communication studies.",
    created_by: creator.id
  },
  {
    name: "Communication and Conflict",
    crn: "COMM443",
    description: "Examination of the role of communication in managing and resolving interpersonal and organizational conflict.",
    created_by: creator.id
  },
  {
    name: "Introduction to the Construction Industry",
    crn: "COSC153",
    description: "Overview of the construction industry, including materials, methods, and project participants.",
    created_by: creator.id
  },
  {
    name: "Structural Systems I",
    crn: "COSC321",
    description: "Analysis of structural elements and systems used in building construction.",
    created_by: creator.id
  },
  {
    name: "Construction Project Management",
    crn: "COSC475",
    description: "Principles of managing construction projects, including scheduling, cost control, and safety.",
    created_by: creator.id
  },
  {
    name: "Principles of Economics",
    crn: "ECON202",
    description: "Introduction to microeconomic and macroeconomic concepts, markets, and government policy.",
    created_by: creator.id
  },
  {
    name: "Microeconomic Theory",
    crn: "ECON323",
    description: "Intermediate analysis of consumer behavior, firm production, and market structures.",
    created_by: creator.id
  },
  {
    name: "Macroeconomic Theory",
    crn: "ECON410",
    description: "Intermediate analysis of national income, employment, inflation, and economic growth.",
    created_by: creator.id
  },
  {
    name: "Composition and Rhetoric",
    crn: "ENGL104",
    description: "Instruction in academic writing, critical reading, and research techniques.",
    created_by: creator.id
  },
  {
    name: "Approaches to English Studies",
    crn: "ENGL303",
    description: "Introduction to the discipline of English studies, including literary theory and critical methods.",
    created_by: creator.id
  },
  {
    name: "Shakespeare",
    crn: "ENGL412",
    description: "Study of selected plays and poems by William Shakespeare in their historical and literary context.",
    created_by: creator.id
  },
  {
    name: "Engineering Lab I - Computation",
    crn: "ENGR102",
    description: "Introduction to algorithmic thinking and programming for engineering applications.",
    created_by: creator.id
  },
  {
    name: "Experimental Physics and Engineering Lab II",
    crn: "ENGR216",
    description: "Laboratory course integrating physics principles with engineering design and data analysis.",
    created_by: creator.id
  },
  {
    name: "Ethics and Engineering",
    crn: "ENGR482",
    description: "Examination of ethical issues and professional responsibilities in engineering practice.",
    created_by: creator.id
  },
  {
    name: "Manufacturing and Assembly Processes I",
    crn: "ENTC181",
    description: "Introduction to modern manufacturing materials and processes, including casting, forming, and machining.",
    created_by: creator.id
  },
  {
    name: "Solid State Electronic Devices",
    crn: "ENTC350",
    description: "Study of the physics and operation of semiconductor devices used in electronics.",
    created_by: creator.id
  },
  {
    name: "Manufacturing Automation and Robotics",
    crn: "ENTC410",
    description: "Application of automation technologies and robotics in manufacturing systems.",
    created_by: creator.id
  },
  {
    name: "Child Development for Educators",
    crn: "EPSY320",
    description: "Study of physical, cognitive, and social-emotional development of children and adolescents in educational settings.",
    created_by: creator.id
  },
  {
    name: "Educational Statistics",
    crn: "EPSY435",
    description: "Introduction to statistical methods used in educational research and assessment.",
    created_by: creator.id
  },
  {
    name: "Educational Psychology",
    crn: "EPSY602",
    description: "Advanced study of psychological principles applied to teaching, learning, and motivation.",
    created_by: creator.id
  },
  {
    name: "Business Finance",
    crn: "FINC341",
    description: "Introduction to financial management, including time value of money, risk and return, and capital budgeting.",
    created_by: creator.id
  },
  {
    name: "Survey of Finance Principles",
    crn: "FINC409",
    description: "Overview of financial markets, investments, and corporate finance for non-finance majors.",
    created_by: creator.id
  },
  {
    name: "Financial Management",
    crn: "FINC635",
    description: "Graduate-level analysis of corporate financial decision-making and strategy.",
    created_by: creator.id
  },
  {
    name: "Beginning French I",
    crn: "FREN101",
    description: "Introduction to the French language and culture, focusing on basic communication skills.",
    created_by: creator.id
  },
  {
    name: "French Culture and Civilization",
    crn: "FREN301",
    description: "Survey of French history, society, and cultural achievements from the Middle Ages to the present.",
    created_by: creator.id
  },
  {
    name: "Seminar in French Literature",
    crn: "FREN418",
    description: "Advanced study of specific periods, authors, or themes in French literature.",
    created_by: creator.id
  },
  {
    name: "Comprehensive Genetics",
    crn: "GENE301",
    description: "Broad overview of genetic principles, including transmission, molecular, and population genetics.",
    created_by: creator.id
  },
  {
    name: "Population Genetics",
    crn: "GENE412",
    description: "Study of genetic variation in populations and the evolutionary forces that shape it.",
    created_by: creator.id
  },
  {
    name: "Genetics",
    crn: "GENE603",
    description: "Graduate-level examination of advanced genetic concepts and research methodologies.",
    created_by: creator.id
  },
  {
    name: "Introduction to Human Geography",
    crn: "GEOG201",
    description: "Exploration of the spatial organization of human activities and the relationship between people and their environments.",
    created_by: creator.id
  },
  {
    name: "Economic Geography",
    crn: "GEOG304",
    description: "Analysis of the location and distribution of economic activities and resources.",
    created_by: creator.id
  },
  {
    name: "Principles of Geographic Information Systems",
    crn: "GEOG390",
    description: "Introduction to the theory and application of GIS technology for spatial analysis.",
    created_by: creator.id
  },
  {
    name: "Principles of Geology",
    crn: "GEOL101",
    description: "Introduction to the materials, processes, and history of the Earth.",
    created_by: creator.id
  },
  {
    name: "Sedimentology and Stratigraphy",
    crn: "GEOL306",
    description: "Study of sedimentary rocks and the principles of stratigraphy used to interpret Earth history.",
    created_by: creator.id
  },
  {
    name: "Geology Senior Thesis",
    crn: "GEOL450",
    description: "Independent research project involving geological field or laboratory work.",
    created_by: creator.id
  },
  {
    name: "History of the United States",
    crn: "HIST105",
    description: "Survey of U.S. history from the colonial period to the end of the Civil War.",
    created_by: creator.id
  },
  {
    name: "The Age of the Renaissance",
    crn: "HIST305",
    description: "Examination of the cultural, intellectual, and political developments in Europe during the Renaissance.",
    created_by: creator.id
  },
  {
    name: "History of the American West",
    crn: "HIST455",
    description: "Study of the history and mythology of the American West and its role in national development.",
    created_by: creator.id
  },
  {
    name: "Introduction to Health Disparities and Diversity",
    crn: "HLTH236",
    description: "Examination of health inequities and the influence of diversity on health outcomes.",
    created_by: creator.id
  },
  {
    name: "Human Diseases",
    crn: "HLTH335",
    description: "Overview of the nature, cause, and prevention of common human diseases.",
    created_by: creator.id
  },
  {
    name: "Environmental Health",
    crn: "HLTH429",
    description: "Study of environmental factors affecting human health and strategies for control and prevention.",
    created_by: creator.id
  },
  {
    name: "Horticultural Science and Practices",
    crn: "HORT201",
    description: "Principles of plant science applied to the production and management of horticultural crops.",
    created_by: creator.id
  },
  {
    name: "Garden Science",
    crn: "HORT301",
    description: "Scientific principles of gardening, including plant selection, soil management, and pest control.",
    created_by: creator.id
  },
  {
    name: "Urban Horticulture",
    crn: "HORT435",
    description: "Study of the role of horticulture in urban environments, including green infrastructure and community gardens.",
    created_by: creator.id
  },
  {
    name: "Introduction to Industrial Distribution",
    crn: "IDIS240",
    description: "Overview of the industrial distribution industry, supply chain channels, and distributor operations.",
    created_by: creator.id
  },
  {
    name: "Distribution Logistics",
    crn: "IDIS343",
    description: "Management of logistics activities in distribution, including transportation, inventory, and warehousing.",
    created_by: creator.id
  },
  {
    name: "Purchasing Applications in Distribution",
    crn: "IDIS424",
    description: "Strategies and practices for purchasing and procurement in the industrial distribution sector.",
    created_by: creator.id
  },
  {
    name: "Leadership in International Affairs",
    crn: "INTA601",
    description: "Study of leadership theories and practices in the context of international organizations and diplomacy.",
    created_by: creator.id
  },
  {
    name: "International Politics in Theory and Practice",
    crn: "INTA606",
    description: "Analysis of major theories of international relations and their application to contemporary global issues.",
    created_by: creator.id
  },
  {
    name: "Fundamentals of the Global Economy",
    crn: "INTA608",
    description: "Examination of the global economic system, trade, finance, and development.",
    created_by: creator.id
  },
  {
    name: "Fundamentals of Information Systems",
    crn: "ISTM210",
    description: "Introduction to the role of information systems in business organizations.",
    created_by: creator.id
  },
  {
    name: "Network Communications and Infrastructure",
    crn: "ISTM310",
    description: "Technical and managerial aspects of data communications and network infrastructure.",
    created_by: creator.id
  },
  {
    name: "Management of Information Systems",
    crn: "ISTM410",
    description: "Strategic management of information resources and technology in organizations.",
    created_by: creator.id
  },
  {
    name: "Required Physical Activity",
    crn: "KINE199",
    description: "Participation in various physical activities to promote health and fitness.",
    created_by: creator.id
  },
  {
    name: "Lifespan Motor Development",
    crn: "KINE307",
    description: "Study of motor development across the human lifespan, from infancy to old age.",
    created_by: creator.id
  },
  {
    name: "Exercise Biomechanics",
    crn: "KINE426",
    description: "Application of mechanical principles to the analysis of human movement and exercise.",
    created_by: creator.id
  },
  {
    name: "Engineering Mathematics I",
    crn: "MATH151",
    description: "Calculus for engineers, covering limits, differentiation, and integration with applications.",
    created_by: creator.id
  },
  {
    name: "Differential Equations",
    crn: "MATH308",
    description: "Solutions of ordinary differential equations and their applications in science and engineering.",
    created_by: creator.id
  },
  {
    name: "Advanced Calculus I",
    crn: "MATH409",
    description: "Rigorous treatment of the calculus of one variable, including convergence and continuity.",
    created_by: creator.id
  },
  {
    name: "Legal and Social Environment of Business",
    crn: "MGMT211",
    description: "Introduction to the legal system and ethical issues affecting business operations.",
    created_by: creator.id
  },
  {
    name: "Managing People in Organizations",
    crn: "MGMT363",
    description: "Study of organizational behavior and human resource management principles.",
    created_by: creator.id
  },
  {
    name: "Strategic Management",
    crn: "MGMT466",
    description: "Capstone course focusing on strategic analysis and decision-making for organizational success.",
    created_by: creator.id
  },
  {
    name: "Marketing",
    crn: "MKTG321",
    description: "Introduction to marketing principles, including product, price, place, and promotion.",
    created_by: creator.id
  },
  {
    name: "Principles of Marketing",
    crn: "MKTG409",
    description: "Survey of marketing concepts and strategies for non-business majors.",
    created_by: creator.id
  },
  {
    name: "Marketing Management",
    crn: "MKTG621",
    description: "Graduate-level analysis of marketing management and strategy development.",
    created_by: creator.id
  },
  {
    name: "Music Theory I",
    crn: "MUSC102",
    description: "Fundamentals of music theory, including notation, scales, intervals, and chords.",
    created_by: creator.id
  },
  {
    name: "Music and the Human Experience",
    crn: "MUSC201",
    description: "Exploration of the role of music in human culture and society.",
    created_by: creator.id
  },
  {
    name: "Music in World Cultures",
    crn: "MUSC324",
    description: "Survey of musical traditions from around the world, emphasizing cultural context.",
    created_by: creator.id
  },
  {
    name: "Introduction to Nuclear Engineering",
    crn: "NUEN101",
    description: "Overview of the field of nuclear engineering, including power generation and radiation applications.",
    created_by: creator.id
  },
  {
    name: "Nuclear Reactor Theory",
    crn: "NUEN301",
    description: "Physics of nuclear reactors, including neutron diffusion and reactor kinetics.",
    created_by: creator.id
  },
  {
    name: "Nuclear Engineering Systems and Design",
    crn: "NUEN406",
    description: "Design and analysis of nuclear engineering systems, focusing on safety and performance.",
    created_by: creator.id
  },
  {
    name: "Nursing Care of Adults I",
    crn: "NURS306",
    description: "Clinical management of adult patients with common acute and chronic health problems.",
    created_by: creator.id
  },
  {
    name: "Nursing Care of Children and Families",
    crn: "NURS412",
    description: "Family-centered nursing care for infants, children, and adolescents.",
    created_by: creator.id
  },
  {
    name: "Professional Nursing Issues",
    crn: "NURS424",
    description: "Examination of current issues and trends influencing the nursing profession.",
    created_by: creator.id
  },
  {
    name: "Fundamentals of Human Nutrition",
    crn: "NUTR202",
    description: "Principles of nutrition and their application to health and well-being.",
    created_by: creator.id
  },
  {
    name: "Nutrition Through Life Cycle",
    crn: "NUTR301",
    description: "Nutritional needs and concerns during different stages of the human life cycle.",
    created_by: creator.id
  },
  {
    name: "Community Nutrition",
    crn: "NUTR430",
    description: "Assessment of community nutritional needs and planning of nutrition programs.",
    created_by: creator.id
  },
  {
    name: "Introduction to Ocean Engineering",
    crn: "OCEN201",
    description: "Overview of ocean engineering disciplines, including offshore structures and coastal processes.",
    created_by: creator.id
  },
  {
    name: "Ocean Engineering Wave Mechanics",
    crn: "OCEN300",
    description: "Study of water wave theories and their application to ocean engineering problems.",
    created_by: creator.id
  },
  {
    name: "Basic Coastal Engineering",
    crn: "OCEN400",
    description: "Principles of coastal engineering, including sediment transport and coastal protection.",
    created_by: creator.id
  },
  {
    name: "Introduction to Drilling Systems",
    crn: "PETE225",
    description: "Fundamentals of drilling equipment and operations for oil and gas wells.",
    created_by: creator.id
  },
  {
    name: "Reservoir Petrophysics",
    crn: "PETE311",
    description: "Properties of reservoir rocks and fluids, and their measurement.",
    created_by: creator.id
  },
  {
    name: "Production Engineering",
    crn: "PETE410",
    description: "Design and analysis of oil and gas production systems.",
    created_by: creator.id
  },
  {
    name: "Contemporary Moral Issues",
    crn: "PHIL111",
    description: "Philosophical analysis of current ethical controversies and moral dilemmas.",
    created_by: creator.id
  },
  {
    name: "Introduction to Logic",
    crn: "PHIL240",
    description: "Study of the principles of correct reasoning, including formal logic systems.",
    created_by: creator.id
  },
  {
    name: "Philosophy of Art",
    crn: "PHIL330",
    description: "Examination of philosophical questions regarding the nature and value of art.",
    created_by: creator.id
  },
  {
    name: "Newtonian Mechanics for Engineering and Science",
    crn: "PHYS206",
    description: "Calculus-based introduction to classical mechanics, covering motion, force, and energy.",
    created_by: creator.id
  },
  {
    name: "Modern Physics for Engineers",
    crn: "PHYS222",
    description: "Introduction to relativity, quantum mechanics, and atomic physics for engineering students.",
    created_by: creator.id
  },
  {
    name: "Modern Physics",
    crn: "PHYS309",
    description: "In-depth study of 20th-century physics, including quantum theory and particle physics.",
    created_by: creator.id
  },
  {
    name: "American National Government",
    crn: "POLS206",
    description: "Survey of the institutions, processes, and politics of the United States government.",
    created_by: creator.id
  },
  {
    name: "Contemporary Political Problems",
    crn: "POLS306",
    description: "Analysis of current political issues and policy challenges facing the nation.",
    created_by: creator.id
  },
  {
    name: "Contemporary Political Philosophy",
    crn: "POLS415",
    description: "Study of major political philosophers and theories from the 20th century to the present.",
    created_by: creator.id
  },
  {
    name: "Introduction to Psychology",
    crn: "PBSI107",
    description: "Overview of the scientific study of behavior and mental processes.",
    created_by: creator.id
  },
  {
    name: "Psychology of Women",
    crn: "PBSI300",
    description: "Examination of psychological theories and research regarding women's experiences and development.",
    created_by: creator.id
  },
  {
    name: "Developmental Psychology",
    crn: "PBSI307",
    description: "Study of human development across the lifespan, focusing on cognitive and social changes.",
    created_by: creator.id
  },
  {
    name: "Introduction to Sociology",
    crn: "SOCI205",
    description: "Survey of basic sociological concepts, theories, and methods for understanding society.",
    created_by: creator.id
  },
  {
    name: "Population and Society",
    crn: "SOCI312",
    description: "Analysis of population dynamics, including fertility, mortality, and migration.",
    created_by: creator.id
  },
  {
    name: "Sociology of the Community",
    crn: "SOCI404",
    description: "Study of the social organization and dynamics of communities.",
    created_by: creator.id
  },
  {
    name: "Beginning Spanish I",
    crn: "SPAN101",
    description: "Introduction to the Spanish language and Hispanic cultures, focusing on basic communication.",
    created_by: creator.id
  },
  {
    name: "Intermediate Spanish I",
    crn: "SPAN201",
    description: "Review and expansion of Spanish grammar and vocabulary, with emphasis on conversation and reading.",
    created_by: creator.id
  },
  {
    name: "Contrastive Grammar",
    crn: "SPAN302",
    description: "Comparative analysis of Spanish and English grammar structures.",
    created_by: creator.id
  },
  {
    name: "Principles of Statistics I",
    crn: "STAT211",
    description: "Introduction to probability and statistical inference for science and engineering majors.",
    created_by: creator.id
  },
  {
    name: "Statistical Methods",
    crn: "STAT302",
    description: "Survey of statistical methods for data analysis, including regression and ANOVA.",
    created_by: creator.id
  },
  {
    name: "Statistics in Research I",
    crn: "STAT651",
    description: "Graduate-level introduction to statistical methods for research applications.",
    created_by: creator.id
  },
  {
    name: "3D Modeling and Animation",
    crn: "VIZA613",
    description: "Advanced techniques in 3D computer modeling and animation for visual effects.",
    created_by: creator.id
  },
  {
    name: "Digital Image",
    crn: "VIZA654",
    description: "Study of digital image creation and manipulation, including photography and compositing.",
    created_by: creator.id
  },
  {
    name: "Graphic Design",
    crn: "VIZA656",
    description: "Principles and practices of graphic design for visual communication.",
    created_by: creator.id
  }
]

courses.each do |course_data|
  course = Course.find_or_initialize_by(crn: course_data[:crn])
  course.name = course_data[:name]
  course.description = course_data[:description]
  course.created_by = course_data[:created_by]

  # Extract department and course code from CRN (e.g., "CSCE601")
  if match = course_data[:crn].match(/^([A-Z]+)(\d+)$/)
    course.department = match[1]
    course.course_code = match[2]
  end

  course.save!
end

# Generate sample courses for all other departments
# Identify departments that already have specific seed data
existing_depts = courses.map { |c| c[:crn].match(/^([A-Z]+)/)[1] }.uniq

Course::DEPARTMENTS.each do |dept_code, dept_name|
  next if existing_depts.include?(dept_code)

  # Create 3 realistic-sounding courses for each remaining department
  [
    { code: 200, title_prefix: "Principles of", desc_prefix: "Fundamental principles and theories of" },
    { code: 300, title_prefix: "Topics in", desc_prefix: "Selected topics and current issues in" },
    { code: 400, title_prefix: "Seminar in", desc_prefix: "Advanced seminar exploring research and practice in" }
  ].each do |level|
    crn = "#{dept_code}#{level[:code]}"
    name = "#{level[:title_prefix]} #{dept_name}"

    Course.find_or_create_by!(crn: crn) do |course|
      course.name = name
      course.description = "#{level[:desc_prefix]} #{dept_name}. Designed to provide students with a comprehensive understanding of the field."
      course.created_by = creator.id
      course.department = dept_code
      course.course_code = level[:code].to_s
    end
  end
end

puts "Seeded #{Course.count} courses."
