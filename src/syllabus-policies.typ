// Statements every UF syllabus must carry. Wording copied from the Office of the Provost:
//   https://syllabus.ufl.edu/syllabus-policy/uf-syllabus-policy-links/   (policy links, retrieved 2026-12-08)
//   https://syllabus.ufl.edu/artificial-intelligence-syllabus-statement/ (AI statement, last revised September 2026)
//   https://syllabus.ufl.edu/syllabus-policy/uf-policy-on-course-syllabi/ (required elements, last revised October 2026)
// Check those pages each term and update this file when the wording changes.

#let lnk(url, body) = link(url, body)

// ---- Artificial intelligence (required in all syllabi) -------------------------------------------

#let ai-student = (
  no: [*No AI:* The use of AI is not permitted for any graded assignment in this course.],
  some: [*Some AI:* The use of AI in graded assignments is permitted but limited as described with each assignment. Students should consult the directions for assigned work to determine what types of AI are allowed and how they can be used. The use of AI in graded assignments must be properly disclosed.],
  permitted: [*AI-Permitted:* AI is used in this course and graded assignments. Students are responsible for oversight, interpretation, and accuracy of all expressions of work. The use of AI in graded assignments must be properly disclosed.],
)

#let ai-instructor = (
  no: [*No AI:* AI tools were not used to develop course materials and assessments, evaluate student work, or support course delivery.],
  some: [*Some AI:* AI tools were used to prepare some of the course materials and assessments. The use of AI is clearly indicated, and all AI-generated materials were reviewed and revised by the instructor.],
  integrated: [*AI-Integrated Teaching:* AI tools were used extensively to support teaching and learning in the development and delivery of this course. All AI-supported content was developed in partnership with human-guided expertise and reviewed for accuracy and alignment with learning goals. The use of AI is clearly indicated, and all AI-generated materials were reviewed and revised by the instructor.],
)

#let ai-grading = (
  no: [*No AI:* AI tools are not used to assist in grading.],
  assisted: [*AI-Assisted-Grading:* UF-Approved AI tools are used to assist in grading.],
)

// Each argument is one of the keys above, or content for an instructor-provided statement.
#let ai-statement(student: none, instructor: none, grading: none, detail: none) = {
  let pick(opts, k) = if type(k) == str { opts.at(k) } else { k }
  [
    == Student use of AI
    #pick(ai-student, student)

    == Instructor use of AI
    #pick(ai-instructor, instructor)

    == Instructor use of AI to assist in grading
    Instructors may not use Autonomous AI to grade. Instructors are responsible for grades assigned. Approved AI tools may be used as an aid to grading. #pick(ai-grading, grading)
    #if detail != none { par(detail) }
  ]
}

// ---- Academic policies --------------------------------------------------------------------------

#let policy-attendance = [
  Requirements for class attendance and make-up exams, assignments, and other work in the course are consistent with university policies. See #lnk("https://catalog.ufl.edu/UGRD/academic-regulations/attendance-policies/")[UF Academic Regulations and Policies] for more information regarding the University Attendance Policies.
]

#let policy-accommodations = [
  Students with disabilities who experience learning barriers and would like to request academic accommodations should connect with the #lnk("https://disability.ufl.edu/")[Disability Resource Center]. See the “#lnk("https://disability.ufl.edu/get-started/")[Get Started With the DRC]” webpage on the Disability Resource Center site. It is important for students to share their accommodation letter with their instructor and discuss their access needs, as early as possible in the semester.
]

#let policy-grading = [
  Information on current UF grading policies for assigning grade points is available in the #lnk("https://catalog.ufl.edu/UGRD/academic-regulations/grades-grading-policies/")[University grades and grading policies].
]

#let policy-evaluations = [
  Students are expected to provide professional and respectful feedback on the quality of instruction in this course by completing course evaluations online. Students can complete evaluations in three ways:
  - The email they receive from GatorEvals
  - Their Canvas course menu under GatorEvals
  - The central portal at #lnk("https://my-ufl.bluera.com")[https://my-ufl.bluera.com]

  Guidance on how to provide constructive feedback is available at #lnk("https://gatorevals.aa.ufl.edu/students/")[https://gatorevals.aa.ufl.edu/students/]. Students will be notified when the evaluation period opens. Summaries of course evaluation results are available to students at #lnk("https://gatorevals.aa.ufl.edu/public-results/")[https://gatorevals.aa.ufl.edu/public-results/].
]

#let policy-honesty = [
  UF students are bound by The Honor Pledge which states “We, the members of the University of Florida community, pledge to hold ourselves and our peers to the highest standards of honor and integrity by abiding by the Honor Code. On all work submitted for credit by students at the University of Florida, the following pledge is either required or implied: ‘On my honor, I have neither given nor received unauthorized aid in doing this assignment.’” The Conduct Code specifies a number of behaviors that are in violation of this code and the possible sanctions. See the #lnk("https://sccr.dso.ufl.edu/process/student-conduct-code/")[UF Conduct Code website] for more information. If you have any questions or concerns, please consult with the instructor or TAs in this class.
]

#let policy-recording = [
  Students are allowed to record video or audio of class lectures. However, the purposes for which these recordings may be used are strictly controlled. The only allowable purposes are (1) for personal education use, (2) in connection with a complaint to the university, or (3) as evidence in, or in preparation for, a criminal or civil proceeding. All other purposes are prohibited. Specifically, students may not publish recorded lectures without the written consent of the instructor. A “class lecture” is an educational presentation intended to inform or teach enrolled students about a particular subject, including any instructor-led discussions that form part of the presentation, and deliver by an instructor hired or appointed by the University, or by a guest instructor, as part of a University of Florida course.

  A class lecture does not include lab sessions, student presentations, clinical presentation such as patient history, academic exercises involving solely student participation, assessments (quizzes, tests, exams), field trips, private conversations between students in the class or between a student and the faculty or guest lecturer during a class session.

  Publication without permission of the instructor is prohibited. To “publish” means to share, transmit, circulate, distribute, or provide access to a recording, regardless, of format or medium, to another person (or persons), including but not limited to another student within the same class section. Additionally, a recording, or transcript of a recording, is considered published if it is posted on or uploaded to, in whole or in part, any media platform, including but not limited to social media, book, magazine, newspaper, leaflet, or third-party note/tutoring services. A student who publishes a recording without written consent may be subject to a civil cause of action instituted by a person injured by the publication and/or discipline under UF Regulation 4.040 Student Honor Code and Student Conduct Code.
]

// ---- Resources ----------------------------------------------------------------------------------

#let resources-academic = [
  - *E-learning technical support:* Contact the UF Computing Help Desk at 352-392-4357 or via e-mail at #lnk("mailto:helpdesk@ufl.edu")[helpdesk\@ufl.edu].
  - *Career Connections Center:* Reitz Union Suite 1300, 352-392-1601. Career assistance and counseling services. #lnk("https://career.ufl.edu/")[career.ufl.edu]
  - *Library Support:* Various ways to receive assistance with respect to using the libraries or finding resources. Call 866-281-6309 or email #lnk("mailto:ask@ufl.libanswers.com")[ask\@ufl.libanswers.com] for more information.
  - *Academic Resources:* 1317 Turlington Hall, call 352-392-2010, or to make a private appointment: 352-392-6420. Email: #lnk("mailto:teaching-center@ufl.edu")[teaching-center\@ufl.edu]. General study skills and tutoring.
  - *Writing Studio:* Daytime (9:30am–3:30pm): 2215 Turlington Hall, 352-846-1138 | Evening (5:00pm–7:00pm): 1545 W University Avenue (Library West, Rm. 339). Help brainstorming, formatting, and writing papers.
  - *Academic Complaints:* Office of the Ombuds; visit the #lnk("https://www.ombuds.ufl.edu/complaint-portal/")[Complaint Portal] webpage for more information.
  - *Enrollment Management Complaints (Registrar, Financial Aid, Admissions):* View the #lnk("https://registrar.ufl.edu/complaint")[Student Complaint Procedure] webpage for more information.
  - *UF Student Success Initiative:* Visit #lnk("https://studentsuccess.ufl.edu/")[studentsuccess.ufl.edu] for resources that support your success as a UF student.
  - *Public Speaking Lab:* (Dial Center, 501 Rolfs Hall). Offering online and in-person help developing, organizing, and practicing oral presentations. Contact email: #lnk("mailto:publicspeakinglab@clas.ufl.edu")[publicspeakinglab\@clas.ufl.edu].
]

#let resources-wellness = [
  - *UF Whole Gator Resources:* Visit #lnk("https://one.uf.edu/whole-gator/discover")[one.uf.edu/whole-gator/discover] for resources that are designed to help you thrive physically, mentally, and emotionally at UF.
]

// ---- The whole required block -------------------------------------------------------------------

// Everything in the UF-wide list, in the order of the Provost's page. Call after the course-specific
// sections. `level` is the heading level of the section titles (1 by default).
#let uf-policies(ai: (:), level: 1) = {
  let h(t) = heading(level: level, t)
  let h2(t) = heading(level: level + 1, t)
  h[Artificial Intelligence]
  ai-statement(..ai)
  h[Academic Policies]
  h2[Attendance and make-up work]
  policy-attendance
  h2[Students requiring accommodations]
  policy-accommodations
  h2[Grades and grading policies]
  policy-grading
  h2[Course evaluations]
  policy-evaluations
  h2[Academic honesty]
  policy-honesty
  h2[In-class recording]
  policy-recording
  h[Academic Resources]
  resources-academic
  h[Campus Health and Wellness Resources]
  resources-wellness
}

// ---- Herbert Wertheim College of Engineering statements --------------------------------------------
// Carried over unchanged from the Design 1/2 syllabi (Spring 2025). NOT checked against a current
// College source: the names, phone numbers and offices below need confirming each year.

#let hwcoe-statements(level: 1) = {
  let h(t) = heading(level: level, t)
  h[Commitment to a Safe and Inclusive Learning Environment]
  [The Herbert Wertheim College of Engineering values broad diversity within our community and is committed to individual and group empowerment, inclusion, and the elimination of discrimination. It is expected that every person in this class will treat one another with dignity and respect regardless of gender, sexuality, disability, age, socioeconomic status, ethnicity, race, and culture.

  If you feel like your performance in class is being impacted by discrimination or harassment of any kind, please contact your instructor or any of the following:
  - Your academic advisor or Graduate Program Coordinator
  - Jennifer Nappo, Director of Human Resources, 352-392-0904, #lnk("mailto:jpennacc@ufl.edu")[jpennacc\@ufl.edu]
  - Curtis Taylor, Associate Dean of Student Affairs, 352-392-2177, #lnk("mailto:taylor@eng.ufl.edu")[taylor\@eng.ufl.edu]
  - Toshikazu Nishida, Associate Dean of Academic Affairs, 352-392-0943, #lnk("mailto:nishida@eng.ufl.edu")[nishida\@eng.ufl.edu]]
  h[Software Use]
  [All faculty, staff, and students of the University are required and expected to obey the laws and legal agreements governing software use. Failure to do so can lead to monetary damages and/or criminal penalties for the individual violator. Because such violations are also against University policies and rules, disciplinary action will be taken as appropriate. We, the members of the University of Florida community, pledge to uphold ourselves and our peers to the highest standards of honesty and integrity.]
  h[Reporting Academic Misconduct]
  [Students are encouraged to report any condition that facilitates academic misconduct to appropriate personnel.]
  h[Student Privacy]
  [There are federal laws protecting your privacy with regards to grades earned in courses and on individual assignments. For more information, please see: #lnk("https://registrar.ufl.edu/ferpa.html")[registrar.ufl.edu/ferpa.html]]
  h[Health and Safety Resources]
  [*U Matter, We Care:* Your well-being is important to the University of Florida. The U Matter, We Care initiative is committed to creating a culture of care on our campus by encouraging members of our community to look out for one another and to reach out for help if a member of our community is in need. If you or a friend is in distress, please contact #lnk("mailto:umatter@ufl.edu")[umatter\@ufl.edu] so that the U Matter, We Care Team can reach out to the student in distress. A nighttime and weekend crisis counselor is available by phone at 352-392-1575. The U Matter, We Care Team can help connect students to the many other helping resources available including, but not limited to, Victim Advocates, Housing staff, and the Counseling and Wellness Center. Please remember that asking for help is a sign of strength. In case of emergency, call 9-1-1.

  *Counseling and Wellness Center:* #lnk("https://counseling.ufl.edu")[counseling.ufl.edu], 392-1575; and the University Police Department: 392-1111 or 9-1-1 for emergencies.

  *Sexual Discrimination, Harassment, Assault, or Violence:* If you or a friend has been subjected to sexual discrimination, sexual harassment, sexual assault, or violence contact the #lnk("https://titleix.ufl.edu/")[Office of Title IX Compliance], located at Yon Hall Room 427, 1908 Stadium Road, (352) 273-1094, #lnk("mailto:title-ix@ufl.edu")[title-ix\@ufl.edu].

  *Sexual Assault Recovery Services (SARS):* Student Health Care Center, 392-1161.

  *University Police Department:* 392-1111 (or 9-1-1 for emergencies), #lnk("http://www.police.ufl.edu/")[police.ufl.edu].]
}
