import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "How the assistant works out a figure",
  description: "The ranking, pass rate and missing-mark rules the Proprietor Assistant follows, so any figure can be checked.",
  robots: { index: false, follow: false },
};

const rules: { heading: string; body: string[] }[] = [
  {
    heading: "Pass and fail",
    body: [
      "A learner passes when their total out of 100 is at or above the school's pass mark. The mark comes from the school's own grade bands and is 40 by default.",
      "The total is CA1 + CA2 + CA3 (each out of 10, 30 together) plus the exam (out of 70). This is exactly how the Results Portal grades a report card.",
      "The pass mark is stated in every answer that gives a pass or fail figure, with the formula. An exam-only rate is never mixed with a total-based rate.",
      "The rate is counted against the whole class. A learner with no mark on the chosen part counts as not passing until it lands, and is named beside the rate, so \"40 of 64 passed\" never hides the two blanks.",
    ],
  },
  {
    heading: "Ranking",
    body: [
      "Learners are ranked by the total of their recorded subject totals, highest first. A subject total is CA1 + CA2 + CA3 (capped at 30) plus the exam, following the Results Portal.",
      "The percentage is the learner's total divided by the class maximum marks recorded so far: 100 for each real subject with an exam recorded in the class, and 30 for each subject without an exam recorded. It is shown to one decimal place.",
      "When a proprietor asks for one part alone, the list uses the sum of marks on that part across subjects, without averaging percentages.",
      "A learner joins the ranking as soon as one mark is recorded on the chosen basis in one subject. There is no need to wait for the exam.",
      "Learners with the same total share the position, and every one of them is listed. A top or weakest list never drops a tie. The list shows rank, percentage and total marks, for example: 1st 89% (1123).",
    ],
  },
  {
    heading: "A term that is still filling up",
    body: [
      "Recorded marks are never treated as a fault or as missing work. The answer uses what is on file and says how much of the exam is in.",
      "\"Current\" means every mark recorded so far. Naming a part (CA1, the test, the exam) narrows the basis to that part alone.",
      "A learner with no mark on the basis has no total that can pass, so the class is the rate's denominator and those learners are named. A ranking percentage uses the class maximum marks recorded so far.",
    ],
  },
  {
    heading: "Checking a figure",
    body: [
      "Ask \"show me the source table\" and the assistant returns one row per learner and subject: the marks, the marks recorded out of, a Percent of that recorded total, the total out of 100 and whether that learner passed.",
      "Every answer can also be printed or copied on its own from the buttons under it.",
    ],
  },
  {
    heading: "Testing the failure message",
    body: [
      "Add `?failtest=1` to the assistant address to put the failed-answer banner on the page straight away, without waiting for a real failure. A developer account also sees the Models pointer in that banner.",
    ],
  },
  {
    heading: "The classes",
    body: [
      "Crèche to Primary 5 are pupils. JSS1 to SS3 are students. Names are alphabetical in every list.",
    ],
  },
];

export default function AssistantMethodPage() {
  return <main className="assistantMethod">
    <p className="assistantEyebrow">PROPRIETOR ASSISTANT</p>
    <h1>How a figure is worked out</h1>
    <p className="assistantMethodLead">The same rules every time, so any number in an answer can be checked against the record.</p>
    {rules.map((rule) => <section key={rule.heading}>
      <h2>{rule.heading}</h2>
      {rule.body.map((line) => <p key={line}>{line}</p>)}
    </section>)}
    <p className="assistantMethodFoot"><Link href="/assistant">Back to the assistant</Link></p>
  </main>;
}
