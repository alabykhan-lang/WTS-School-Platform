-- Teaching Compass JSS1 seed: 12 subjects, 120 weeks.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values ('jss1', 'JSS1', 'JSS1 Curriculum', 11, '2nd Term') on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'business-studies', 'Business Studies', 'business', 6, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC topic list.** The official NERDC JSS topic documents were not directly extractable in this run. Re-check topic titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing. Do not label this sequence \"the NERDC scheme\" until seen.\n2. **Bookkeeping placement varies.** Some state schemes (e.g. Lagos unified scheme) place introduction to bookkeeping late in Second Term or in Third Term, with source documents and journals after it, and consumer/market topics inside Second Term. This source brings a bookkeeping–documents–profit foundation into Weeks 7–9 so the term ends with usable records skills; consumer protection is touched in Week 3 (fair play) and Week 6, and needs its full treatment in the term the school''s scheme places it. If the school must follow a state scheme week-for-week, Weeks 7–9 move and consumer/market weeks move in.\n3. **Chemicals ethics** (Week 3) appears in some schemes as its own week. It is compressed here into business ethics and safe sourcing; expand it if the approved scheme gives it a full week.\n4. **Money figures are teaching figures**, chosen round for JSS1 arithmetic. They are not market prices and must not be quoted as current prices.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 is revision only — no new topic."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Factors of production', '["1", "Factors of production", "Land, labour, capital, entrepreneur; features, rewards, importance", "Production questions; rewards of factors"]', '- **Week 1 — Factors of production:** Meaning of production and of each factor; features and reward of land (rent), labour (wages/salary), capital (interest) and entrepreneur (profit); how the four combine in one business.', 'TOPIC: Factors of production

Meaning: Production is the creation of goods and services to satisfy human wants. The factors of production are the resources combined to produce those goods and services. There are four: land, labour, capital and the entrepreneur.

The four factors:
1. **Land** means all natural resources — the ground itself, water, forests, minerals, oil and climate. It is a free gift of nature, its supply is fixed, and it cannot be moved. Its reward is **rent**.
2. **Labour** means human effort, physical or mental, used in production — the farmer, teacher, driver, tailor and programmer. Labour is active, it cannot be stored, and its quality improves with training. Its reward is **wages or salary**.
3. **Capital** means man-made resources used to produce more goods — money invested, machines, tools, buildings and vehicles. Capital is itself produced, and it wears out with use. Its reward is **interest**.
4. **The entrepreneur** is the person who combines land, labour and capital, takes decisions and bears the risk of the business. The entrepreneur''s reward is **profit** — and the entrepreneur also bears any loss.

Why each factor matters:
1. Without land there are no raw materials and nowhere to site a farm, shop or factory.
2. Without labour, machines and materials stand idle; skilled labour raises quality and output.
3. Without capital, production stays small and slow; good equipment raises quantity and consistency.
4. Without the entrepreneur, the other three are never organised into a working business.

Worked example — one bakery, four factors:
| Factor | In the bakery | Reward |
|---|---|---|
| Land | The plot the bakery stands on; wheat, water, gas from nature | Rent paid for the plot |
| Labour | Bakers, counter staff, delivery rider | Wages/salary |
| Capital | Oven, mixer, delivery motorcycle, money for flour | Interest on any loan; the equipment itself |
| Entrepreneur | The owner who planned the bakery and bears the risk | Profit after all costs |

Summary: Land, labour, capital and the entrepreneur combine to produce goods and services. Their rewards are rent, wages, interest and profit respectively. The entrepreneur organises the others and bears the risk.

Practice:
1. Define production.
2. List the four factors of production and the reward of each.
3. State two features of land.
4. A tailor buys a sewing machine with a bank loan. Name the factor the machine belongs to and the reward the bank receives.
5. Why is the entrepreneur called the risk-bearer?

Answers:
1. The creation of goods and services to satisfy human wants.
2. Land — rent; labour — wages/salary; capital — interest; entrepreneur — profit.
3. Any two: free gift of nature; fixed in supply; immobile (cannot be moved).
4. Capital; interest.
5. Because the entrepreneur combines the other factors, makes the decisions, and gains the profit or bears the loss.'),
(2, 'Types of occupation', '["2", "Types of occupation", "Meaning, divisions, direct/indirect services, choice of occupation", "Occupation classification"]', '- **Week 2 — Types of occupation:** Meaning of occupation; industrial, commercial and service occupations; direct and indirect services; factors affecting choice of occupation.', 'TOPIC: Types of occupation

Meaning: An occupation is the work a person does regularly to earn a living. Occupations are grouped by the kind of work done.

Divisions of occupation:
1. **Industrial occupations** produce or extract goods: farming, fishing, mining, quarrying, manufacturing and construction.
2. **Commercial occupations** move goods from producer to consumer and support trade: trading, transport, banking, insurance, warehousing and advertising.
3. **Service occupations** provide services directly to people: teaching, medicine, law, hairdressing, tailoring services and public service.

Direct and indirect services:
1. A **direct service** satisfies a want immediately — a barber cuts hair, a teacher teaches, a doctor treats a patient.
2. An **indirect service** helps production or trade without directly satisfying the final consumer — banking, transport of goods, insurance and warehousing.
3. The same work can be read both ways: a bus driver carrying passengers gives a direct service; a truck driver carrying factory goods gives an indirect service.

Factors affecting choice of occupation:
1. Education, training and skills possessed.
2. Personal interest, talent and physical fitness.
3. Availability of capital for self-employment.
4. Income and job security expected.
5. Family background and influence; government policy and availability of jobs.

Summary: Occupations are industrial, commercial or service. Services are direct when they satisfy the consumer at once and indirect when they support production and trade. Choice of occupation depends on training, interest, capital, income and opportunity.

Practice:
1. Define occupation.
2. Classify each: (a) fishing, (b) banking, (c) teaching, (d) trading.
3. Distinguish between direct and indirect services, with one example each.
4. State three factors that affect choice of occupation.
5. Why is transport called an aid to trade?

Answers:
1. Work done regularly to earn a living.
2. (a) Industrial; (b) commercial; (c) service; (d) commercial.
3. Direct service satisfies a want immediately (barber); indirect service supports production/trade (insurance).
4. Any three from the list above.
5. Because it moves goods from where they are produced to where they are needed, making trade possible.'),
(3, 'Honesty, fair play and business ethics', '["3", "Honesty, fair play and business ethics", "Truthfulness, fair play, ethics, safe sourcing of chemicals", "Ethics and consumer fairness"]', '- **Week 3 — Honesty, fair play and business ethics:** Truthfulness and its attributes; causes and consequences of dishonesty; fair play; business ethics; ethics and safety in sourcing, storing and disposing of chemicals.', 'TOPIC: Honesty, fair play and business ethics

Meaning: Honesty in business is truthfulness in words, records, measures and dealings. Fair play is treating customers, workers and competitors justly, by the same rules for everyone. Business ethics are the moral principles that guide right conduct in business.

Truthfulness in business:
1. Attributes of a truthful trader: correct measures and weights, genuine goods, honest prices, accurate records, keeping promises on quality and delivery.
2. Causes of dishonesty: greed, pressure to meet targets, weak supervision, fear of loss, and the example of others cheating without punishment.
3. Rewards of honesty: customer trust and repeat patronage, good name, easier access to credit, and peace of mind.
4. Consequences of dishonesty: loss of customers, fines and prosecution, seizure of goods, damaged reputation and eventual collapse of the business.

Fair play:
1. Same price and quality for every customer; no discrimination.
2. No false advertising, no hoarding to force prices up, no selling expired or fake goods.
3. Fair wages and safe conditions for workers; honest competition — winning by quality and service, not by destroying rivals.

Ethics in sourcing chemicals:
1. Chemicals are substances used in production, cleaning, farming and medicine; some are useful, some are dangerous if misused.
2. Ethical sourcing means buying only approved chemicals from known suppliers, checking labels and expiry dates, and never buying banned or fake products because they are cheaper.
3. Safe handling: store away from food and children, keep in original labelled containers, use protective gloves/masks where required, and never pour chemical waste into gutters, wells or streams.
4. Monitoring and control protect workers, customers and the environment, and keep the business within the law.

Summary: Honesty and fair play build the trust on which trade depends. Dishonesty may gain once and lose always. Ethical sourcing of chemicals protects people, the environment and the business itself.

Practice:
1. Define honesty in business and fair play.
2. State three attributes of a truthful trader.
3. Give two causes and two consequences of dishonesty in business.
4. What is ethical sourcing of chemicals?
5. State three safe-handling rules for chemicals in a shop.

Answers:
1. Honesty: truthfulness in words, records, measures and dealings. Fair play: treating customers, workers and competitors justly by the same rules.
2. Any three: correct measures, genuine goods, honest prices, accurate records, keeping promises.
3. Causes: greed, target pressure (any two). Consequences: loss of customers, prosecution/fines (any two).
4. Buying only approved chemicals from known suppliers, checking labels and expiry, and refusing banned or fake products.
5. Any three: store away from food/children; keep original labels; use protection; never dispose into water/gutters.'),
(4, 'Entrepreneurship and self-employment', '["4", "Entrepreneurship and self-employment", "Entrepreneur, enterprise, self-employment, start-up needs", "Entrepreneurship definitions and importance"]', '- **Week 4 — Entrepreneurship and self-employment:** Entrepreneur, enterprise and self-employment; qualities of an entrepreneur; facilities and start-up needs; importance to the individual and the economy.', 'TOPIC: Entrepreneurship and self-employment

Meaning: Entrepreneurship is the process of identifying a business opportunity, organising resources and bearing risk to start and run an enterprise. An entrepreneur is the person who does this. An enterprise is the business unit created. Self-employment is working for oneself instead of being employed by another person or organisation.

Qualities of an entrepreneur:
1. Initiative and creativity — seeing opportunities others miss.
2. Risk-taking with calculation, not gambling.
3. Hard work, discipline and perseverance.
4. Good record-keeping and honesty with money.
5. Ability to plan, decide and manage people.

Facilities and start-up needs:
1. A clear idea and knowledge of customers.
2. Capital — savings, family support, co-operative or bank finance.
3. A suitable location, equipment and raw materials.
4. Basic skills or training in the trade.
5. Registration and any required permits; a simple business plan.

Worked example — start-up budget for a small printing/photocopy shop:
| Item | Amount (₦) |
|---|---|
| Photocopier (fairly used) | 80,000 |
| Computer and printer | 45,000 |
| Shop rent deposit | 25,000 |
| Paper and toner (first stock) | 15,000 |
| Furniture and fittings | 10,000 |
| **Total start-up cost** | **175,000** |

Check: 80,000 + 45,000 + 25,000 + 15,000 + 10,000 = ₦175,000. From capital of ₦200,000, the amount left as working capital is ₦200,000 − ₦175,000 = **₦25,000** for daily expenses before income builds up.

Importance of entrepreneurship:
1. Creates jobs for the entrepreneur and others.
2. Provides goods and services the community needs.
3. Raises income and reduces dependence on government jobs.
4. Encourages innovation and competition, which improves quality.

Summary: The entrepreneur spots an opportunity, organises land, labour and capital, and bears the risk. Self-employment needs an idea, skills, capital, location and honest records — and a budget that leaves working capital after start-up costs.

Practice:
1. Define entrepreneur, enterprise and self-employment.
2. State four qualities of an entrepreneur.
3. List four facilities needed for self-employment.
4. A trader has ₦120,000. Start-up items cost ₦40,000, ₦30,000 and ₦20,000. Find the total start-up cost and the working capital left.
5. State three importance of entrepreneurship to Nigeria.

Answers:
1. Entrepreneur: person who identifies an opportunity, organises resources and bears risk. Enterprise: the business unit created. Self-employment: working for oneself.
2. Any four from the list above.
3. Any four: idea/customers, capital, location, equipment/materials, skills, permits/plan.
4. Total = ₦90,000; working capital left = ₦120,000 − ₦90,000 = ₦30,000.
5. Any three: jobs, goods/services, income, innovation/competition.'),
(5, 'Forms of business organisation I', '["5", "Forms of business organisation I", "Sole proprietorship and partnership", "Features, advantages, disadvantages"]', '- **Week 5 — Forms of business organisation I:** Sole proprietorship and partnership — meaning, features, sources of capital, advantages, disadvantages, profit sharing.', 'TOPIC: Forms of business organisation I

Meaning: A form of business organisation is the legal/ownership structure under which a business is owned and run. The simplest forms are the sole proprietorship (one owner) and the partnership (two or more owners).

Sole proprietorship:
1. Owned and controlled by one person, who provides the capital and takes all decisions.
2. Easy and cheap to start; the owner keeps all profit and has direct contact with customers.
3. Disadvantages: capital is limited to one person''s resources; the owner bears unlimited liability (personal property can be used to pay business debts); the business may die with the owner; one person may lack all needed skills.

Partnership:
1. Owned by two or more people (partners — in Nigeria an ordinary partnership is limited to 20 partners, unless it is a professional firm such as lawyers or accountants) who contribute capital and share profit, loss and management, usually under a partnership agreement (deed) stating capital contributed, profit-sharing ratio, duties and what happens if a partner leaves or dies.
2. Advantages: more capital than a sole trader, combined skills, shared risk and responsibilities, better decisions through consultation.
3. Disadvantages: disagreement among partners, unlimited liability for ordinary partners, profit must be shared, and a partner''s action can bind the firm.

Worked example — sharing partnership profit:
Ada and Bello share profit in the ratio 3:2. Profit for the year is ₦50,000.
1. Total parts = 3 + 2 = 5. One part = ₦50,000 ÷ 5 = ₦10,000.
2. Ada receives 3 × ₦10,000 = **₦30,000**. Bello receives 2 × ₦10,000 = **₦20,000**.
3. Check: ₦30,000 + ₦20,000 = ₦50,000. ✓

Summary: A sole proprietor owns, controls and risks alone, keeping all profit but facing limited capital and unlimited liability. Partners pool capital and skills and share profit by an agreed ratio, but must manage disagreement and shared liability.

Practice:
1. Define sole proprietorship and partnership.
2. State three advantages and three disadvantages of a sole proprietorship.
3. What is a partnership deed? State three things it contains.
4. Two partners share ₦80,000 profit in the ratio 5:3. Find each share.
5. Explain unlimited liability.

Answers:
1. Sole proprietorship: business owned/controlled by one person. Partnership: business owned by two or more partners sharing capital, profit and management.
2. Advantages: easy/cheap to start, all profit to owner, quick decisions, direct customer contact (any three). Disadvantages: limited capital, unlimited liability, business may end with owner, limited skills (any three).
3. The written agreement between partners; contains capital contributed, profit-sharing ratio, duties, admission/retirement/death terms (any three).
4. Total parts 8; one part ₦10,000; shares ₦50,000 and ₦30,000.
5. The owner''s personal property can be used to settle business debts if business assets are not enough.'),
(6, 'Forms of business organisation II', '["6", "Forms of business organisation II", "Limited liability companies and co-operative societies", "Company/co-operative features; consumer and market link"]', '- **Week 6 — Forms of business organisation II:** Private and public limited companies, co-operative societies; shares and limited liability; consumer, market and society in brief.', 'TOPIC: Forms of business organisation II

Meaning: A limited liability company is a business owned by shareholders, registered as a separate legal person from its owners. A co-operative society is an association of people who join together voluntarily to meet common economic needs, owned and controlled by its members.

Limited liability companies:
1. **Private limited company (Ltd):** shares are not sold to the public; membership is restricted, often family/friends.
2. **Public limited company (Plc):** shares are offered to the general public, e.g. through the stock exchange; it can raise very large capital.
3. Shareholders have **limited liability** — if the company fails, they lose only the amount invested in shares, not their personal property.
4. Advantages: large capital, continuity (the company continues when shareholders change), professional management. Disadvantages: costly and complex to form, profits shared among many owners, less secrecy, decisions can be slow.

Co-operative societies:
1. Members contribute savings/shares and elect their leaders; each member has one vote, however much they contributed.
2. Types include thrift and credit (savings and loans), consumer co-operatives (buying goods cheaply in bulk for members) and producer/farmers'' co-operatives (selling members'' produce together).
3. Advantages: members help one another, loans at fair interest, bulk buying lowers prices, democratic control. Disadvantages: limited capital, possible poor management, and slow decisions.

Consumer, market and society (link):
1. A **consumer** is the final user of goods and services. A **market** is any arrangement where buyers and sellers meet to exchange — a physical market, a shop, or an online platform.
2. Businesses exist to serve consumers; fair prices, genuine goods and honest information protect consumers and keep society''s trust in business (Week 3).

Summary: Companies raise large capital from shareholders whose liability is limited to their investment; public companies sell shares to everyone, private companies do not. Co-operatives are member-owned, one-member-one-vote associations for saving, borrowing, buying or selling together.

Practice:
1. Distinguish between a private and a public limited company.
2. Explain limited liability and state why it encourages investment.
3. State three features of a co-operative society.
4. Name three types of co-operative society and what each does.
5. Define consumer and market.

Answers:
1. Private: shares not sold to the public, restricted membership. Public: shares offered to the general public.
2. Shareholders lose only their investment if the company fails; this limits personal risk, so more people are willing to invest.
3. Any three: voluntary membership, member-owned, one member one vote, elected leaders, members contribute savings/shares.
4. Thrift and credit — savings/loans; consumer — bulk buying for members; producer/farmers'' — selling produce together.
5. Consumer: final user of goods/services. Market: arrangement where buyers and sellers meet to exchange.'),
(7, 'Introduction to bookkeeping and source/office documents', '["7", "Introduction to bookkeeping and source/office documents", "Meaning, importance, qualities, invoice, receipt, credit/debit notes, cheque", "Source documents and their uses"]', '- **Week 7 — Introduction to bookkeeping and source/office documents:** Meaning and importance of bookkeeping; qualities of a bookkeeper; common practices; source documents — invoice, receipt, credit note, debit note, cheque, cash register tape.', 'TOPIC: Introduction to bookkeeping and source/office documents

Meaning: Bookkeeping is the systematic recording of the financial transactions of a business in books of account. A source document is the original written evidence of a transaction, from which entries are made in the books. Office documents are the papers a business uses to request, supply, charge for, pay for and acknowledge goods and services.

Importance of bookkeeping:
1. Shows whether the business is making profit or loss.
2. Shows what the business owns and what it owes.
3. Helps control cash, stock and debtors; prevents and detects fraud.
4. Provides records for tax, loans and business decisions.

Qualities of a bookkeeper and common practices:
1. Honesty, accuracy, neatness, and knowledge of figures; confidentiality with business information.
2. Common practices: record every transaction promptly from its source document; keep documents filed in order; never erase — correct errors openly; balance and check totals regularly.

Source/office documents and their uses:
| Document | Issued by | Use |
|---|---|---|
| Invoice | Seller to buyer | Lists goods supplied on credit, quantities, prices and total due |
| Receipt | Receiver of money | Acknowledges that payment has been received |
| Credit note | Seller to buyer | Reduces the amount owed — e.g. goods returned or overcharged |
| Debit note | Seller to buyer | Increases the amount owed — e.g. undercharge corrected |
| Cheque | Account holder to bank | Written order to the bank to pay a stated sum to a named person |
| Cash register tape / till receipt | Seller''s till | Record of a cash sale at the point of sale |
| Quotation / proforma invoice | Seller to enquirer | States prices/terms in advance; not yet a demand for payment |

Worked example — preparing an invoice:
A stationery shop supplies a school on credit: 20 exercise books at ₦450 each and 10 pens at ₦150 each, less 5% trade discount.
| Item | Calculation | Amount (₦) |
|---|---|---|
| 20 exercise books | 20 × 450 | 9,000 |
| 10 pens | 10 × 150 | 1,500 |
| Subtotal | 9,000 + 1,500 | 10,500 |
| Less 5% trade discount | 5% of 10,500 | 525 |
| **Total due** | 10,500 − 525 | **9,975** |

The invoice total is **₦9,975**. When the school pays, the shop issues a receipt for ₦9,975. If the school returns damaged goods worth ₦450, the shop issues a credit note for ₦450, reducing the amount owed.

Summary: Bookkeeping records every transaction from its source document. Invoices charge, receipts acknowledge payment, credit notes reduce and debit notes increase amounts owed, and cheques order banks to pay. Accurate documents make accurate books possible.

Practice:
1. Define bookkeeping and source document.
2. State four importance of bookkeeping.
3. Name the document used to: (a) charge a credit customer, (b) acknowledge payment, (c) reduce an amount owed for returned goods, (d) order a bank to pay.
4. Prepare the total: 12 rulers at ₦250 and 6 calculators at ₦500, less 10% trade discount.
5. State three qualities of a good bookkeeper.

Answers:
1. Bookkeeping: systematic recording of a business''s financial transactions. Source document: original written evidence of a transaction.
2. Any four from the list above.
3. (a) Invoice; (b) receipt; (c) credit note; (d) cheque.
4. Rulers ₦3,000 + calculators ₦3,000 = ₦6,000; discount ₦600; total due ₦5,400.
5. Any three: honesty, accuracy, neatness, confidentiality, numeracy.'),
(8, 'Journals and double entry', '["8", "Journals and double entry", "Sales/purchases journals, returns, double-entry rule, ledger", "Books of original entry; debit and credit"]', '- **Week 8 — Journals and double entry:** Books of original entry; sales, purchases and returns journals; the double-entry rule; the ledger and classification of accounts.', 'TOPIC: Journals and double entry

Meaning: A journal is a book of original (prime) entry in which transactions are first recorded in date order before being posted to the ledger. Double entry is the rule that every transaction has two aspects — a debit entry in one account and an equal credit entry in another. The ledger is the book containing all the accounts of the business.

Types of journal:
1. **Sales journal (sales day book):** credit sales only, from copies of invoices issued.
2. **Purchases journal (purchases day book):** credit purchases only, from invoices received.
3. **Returns inwards journal:** goods returned by customers, from credit notes issued.
4. **Returns outwards journal:** goods returned to suppliers, from credit notes received.
5. **General journal:** transactions that fit no other journal, e.g. opening entries, correction of errors.
6. Cash transactions go to the cash book (Week 9), not the sales/purchases journals.

The double-entry rule:
1. Debit the receiver, credit the giver (personal accounts).
2. Debit what comes in, credit what goes out (real accounts — assets).
3. Debit expenses and losses, credit incomes and gains (nominal accounts).
4. Total debits always equal total credits; that equality is what makes checking possible.

Worked example 1 — sales journal for one week (credit sales):
| Date | Customer | Invoice No. | Amount (₦) |
|---|---|---|---|
| Mon | A. Musa | 101 | 12,500 |
| Tue | B. Eze | 102 | 8,750 |
| Thu | C. Adeyemi | 103 | 15,000 |
| Fri | D. Okafor | 104 | 6,250 |
| | **Total credit sales for the week** | | **42,500** |

Check: 12,500 + 8,750 + 15,000 + 6,250 = **₦42,500**, posted as a debit to each customer''s account and a credit of ₦42,500 to the Sales account.

Worked example 2 — double entry for three transactions:
| Transaction | Debit | Credit |
|---|---|---|
| Owner starts business with ₦100,000 cash | Cash ₦100,000 | Capital ₦100,000 |
| Bought goods for cash ₦30,000 (30 cartons × ₦600 = ₦18,000 and 15 cartons × ₦800 = ₦12,000; total ₦30,000) | Purchases ₦30,000 | Cash ₦30,000 |
| Sold goods on credit to Musa ₦12,500 | Musa ₦12,500 | Sales ₦12,500 |

Each line has equal debit and credit. In the ledger, Musa''s account is debited (he receives goods and owes the business); when he pays, Cash is debited and Musa credited.

Summary: Journals record transactions first, by type, from source documents. Double entry gives every transaction an equal debit and credit, posted to ledger accounts classified as personal, real or nominal.

Practice:
1. Define journal and double entry.
2. Name four types of journal and the source document for each.
3. State the three double-entry rules.
4. A purchases journal shows ₦9,000, ₦14,500 and ₦6,500. Find the total credit purchases.
5. Give the debit and credit entries for: (a) paid rent by cash ₦20,000; (b) bought furniture on credit from Kano Stores ₦45,000.

Answers:
1. Journal: book of original entry recording transactions in date order. Double entry: every transaction recorded as equal debit and credit.
2. Sales — invoices issued; purchases — invoices received; returns inwards — credit notes issued; returns outwards — credit notes received.
3. Debit receiver/credit giver; debit what comes in/credit what goes out; debit expenses/losses, credit incomes/gains.
4. ₦30,000.
5. (a) Debit Rent ₦20,000, credit Cash ₦20,000. (b) Debit Furniture ₦45,000, credit Kano Stores ₦45,000.'),
(9, 'Profit, loss and the simple cash book', '["9", "Profit, loss and the simple cash book", "Cost price, selling price, gross/net profit, cash book balance", "Profit calculation; cash book"]', '- **Week 9 — Profit, loss and the simple cash book:** Cost price and selling price; gross profit and net profit; loss; percentage profit in simple form; receipts, payments and balance in a simple cash book.', 'TOPIC: Profit, loss and the simple cash book

Meaning: Cost price is what goods cost the trader. Selling price is what the trader sells them for. Gross profit is sales minus the cost of goods sold. Net profit is gross profit minus business expenses. A loss occurs when cost and expenses exceed sales. A cash book records all cash received and paid, and its balance is the cash in hand.

Profit calculations:
1. Gross profit = Sales − Cost of goods sold.
2. Net profit = Gross profit − Expenses (rent, transport, wages, etc.).
3. Percentage profit may be expressed on cost price (mark-up) or on selling price (margin); always state which base is used.

Worked example 1 — profit on exercise books:
A trader buys 100 exercise books at ₦300 each and sells all 100 at ₦450 each. Transport costs ₦2,000 and stall charges ₦3,000.
1. Cost of goods = 100 × ₦300 = ₦30,000. Sales = 100 × ₦450 = ₦45,000.
2. Gross profit = ₦45,000 − ₦30,000 = **₦15,000**.
3. Expenses = ₦2,000 + ₦3,000 = ₦5,000. Net profit = ₦15,000 − ₦5,000 = **₦10,000**.
4. Mark-up on cost = ₦15,000 ÷ ₦30,000 × 100 = **50%**. Margin on selling price = ₦15,000 ÷ ₦45,000 × 100 ≈ **33.3%**.

Worked example 2 — a loss:
A trader buys 20 shirts at ₦1,000 each (₦20,000) but must clear them at ₦850 each (₦17,000). Loss = ₦20,000 − ₦17,000 = **₦3,000 loss**, before any expenses.

Worked example 3 — simple cash book (one week):
| Receipts | ₦ | Payments | ₦ |
|---|---|---|---|
| Balance brought forward | 20,000 | Bought goods | 12,000 |
| Cash sales | 15,000 | Transport | 3,000 |
| Received from Musa | 8,000 | Stationery | 1,500 |
| **Total receipts** | **43,000** | **Total payments** | **16,500** |

Balance carried forward = ₦43,000 − ₦16,500 = **₦26,500** cash in hand. Check: payments + balance = 16,500 + 26,500 = ₦43,000 = total receipts. ✓

Summary: Gross profit compares sales with the cost of goods; net profit also deducts expenses. Selling below cost makes a loss. The cash book proves cash in hand: receipts minus payments equals the balance.

Practice:
1. Define cost price, selling price, gross profit and net profit.
2. A trader buys 60 bags at ₦500 each and sells all at ₦700 each. Expenses are ₦4,000. Find gross profit and net profit.
3. Goods costing ₦40,000 are marked at ₦50,000 and sold at 10% trade discount off the marked price. How much does the buyer pay? (State the discount too.)
4. A cash book shows opening balance ₦5,000, receipts ₦9,000, payments ₦6,500 and ₦1,000. Find the closing balance.
5. Distinguish between mark-up and margin.

Answers:
1. Cost price: what goods cost the trader. Selling price: what they are sold for. Gross profit: sales − cost of goods sold. Net profit: gross profit − expenses.
2. Cost ₦30,000; sales ₦42,000; gross profit ₦12,000; net profit ₦12,000 − ₦4,000 = ₦8,000.
3. Discount = 10% of ₦50,000 = ₦5,000; buyer pays ₦45,000 (profit ₦5,000 on cost).
4. ₦5,000 + ₦9,000 − ₦7,500 = ₦6,500.
5. Mark-up: profit as a percentage of cost price. Margin: profit as a percentage of selling price.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9 consolidated; mixed practice", "Whole-term BECE-style foundation"]', '- **Week 10 — Revision:** No new topic. Definitions, tables, document identification, journal totals, profit and cash-book practice across Weeks 1–9.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision is the organised re-study of the term''s work to fix definitions, tables and calculations before examination. No new topic is introduced this week.

Revision map:
1. **Production and occupation (Weeks 1–2):** four factors and rewards; industrial/commercial/service occupations; direct vs indirect services.
2. **Ethics and enterprise (Weeks 3–4):** honesty, fair play, chemical sourcing; entrepreneur qualities and start-up budgeting.
3. **Forms of organisation (Weeks 5–6):** sole proprietor, partnership (profit ratios), private/public companies, co-operatives; limited vs unlimited liability.
4. **Records (Weeks 7–9):** bookkeeping importance; invoice/receipt/credit note/debit note/cheque; journals and totals; double-entry rules; gross/net profit; cash-book balance.

Common examination traps:
1. Mixing up rewards: rent—land, wages—labour, interest—capital, profit—entrepreneur.
2. Calling a credit note a charge: credit note reduces, debit note increases the amount owed.
3. Putting cash sales in the sales journal: the sales journal is for credit sales only.
4. Calling gross profit the final profit: expenses must still be deducted to get net profit.
5. Forgetting to state the base in percentage profit (on cost or on selling price).

Summary: The term moves from how goods are produced and who produces them, through honest enterprise and forms of ownership, to recording transactions and proving profit and cash. Every later BECE Business Studies topic builds on these definitions and calculations.

Practice (mixed, BECE foundation style):
1. The reward of the entrepreneur is (a) rent (b) wages (c) profit (d) interest.
2. Which document acknowledges payment? (a) invoice (b) receipt (c) debit note (d) quotation.
3. Partners sharing ₦60,000 in ratio 2:1 receive (a) ₦30,000 each (b) ₦40,000 and ₦20,000 (c) ₦20,000 and ₦40,000 (d) ₦45,000 and ₦15,000.
4. Credit sales of ₦7,500, ₦9,250 and ₦5,250 total how much in the sales journal?
5. Sales ₦90,000, cost of goods ₦65,000, expenses ₦10,000: find gross and net profit.
6. State two differences between a sole proprietorship and a public limited company.

Answers:
1. (c) profit.
2. (b) receipt.
3. (b) ₦40,000 and ₦20,000.
4. ₦22,000.
5. Gross profit ₦25,000; net profit ₦15,000.
6. Any two: one owner vs many shareholders; unlimited vs limited liability; small vs large capital; continuity; shares sold to public or not.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'business-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'citizenship-social-values', 'Citizenship and Social Values', 'social', 7, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Subject name:** official BEC name at JSS is Social and Citizenship Studies, not Citizenship and Social Values. Confirm which name the school timetable, report card and state scheme use, and align the cover before printing.\n2. **Pacing is an MOA scaffold, not a verified NERDC topic list.** The official NERDC JSS topic documents were not directly extractable in this run; published second-term sequences (national identity, unity, leadership, democracy, rule of law, security, social justice) and older Civic Education schemes (citizenship, rights and duties) were blended so no BECE foundation strand is missing. Re-check topic titles, order and ceilings against the live NERDC portal and the approved state scheme before printing.\n3. **National anthem:** Nigeria re-adopted the former anthem, \"Nigeria, We Hail Thee\", in May 2024, replacing \"Arise, O Compatriots\". Confirm the version sung at school assembly and the exact words used by the school before printing Week 1; this source teaches identity and meaning, and deliberately does not print a full anthem text that could conflict with the school''s adopted version.\n4. **Constitutional detail is kept at JSS1 level:** sections are named for the rights/duties/citizenship core (Chapter III, sections 25–27; Chapter IV, sections 33–44; duties, section 24). Court procedure and amendment processes belong to later years.\n5. **Sensitive topics** (security, conflict, justice) are taught as civic knowledge and peaceful conduct. No student is asked to disclose personal or family experiences.\n6. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 is revision only — no new topic."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'National identity and symbols', '["1", "National identity and symbols", "Flag, coat of arms, anthem, pledge, motto, currency", "Symbols and their meanings"]', '- **Week 1 — National identity and symbols:** Meaning of national identity; the flag, coat of arms, national anthem and pledge, motto and currency; what each symbol represents; respect for symbols.', 'TOPIC: National identity and symbols

Meaning: National identity is the sense of belonging to a nation and sharing its symbols, history and values. National symbols are official emblems that represent the country and unite its people.

The symbols and their meanings:
1. **National flag:** three vertical stripes — green, white, green. Green represents agriculture and the land''s wealth; white represents peace and unity.
2. **Coat of arms:** a black shield (Nigeria''s fertile soil) with a silver wavy Y (the Rivers Niger and Benue meeting at Lokoja); a red eagle above (strength); two white horses at the sides (dignity); green ground with yellow Costus spectabilis flowers (the national flower); and the motto beneath: **"Unity and Faith, Peace and Progress"**.
3. **National anthem:** the official song of the nation, sung standing at attention on national and school occasions. Nigeria re-adopted "Nigeria, We Hail Thee" in 2024.
4. **National pledge:** a promise of loyalty to Nigeria, recited after the anthem, committing the citizen to serve the country with all their strength, defend her unity, and uphold her honour and glory.
5. **Currency:** the naira (₦), issued by the Central Bank of Nigeria; notes carry portraits and national images and must be handled with respect, not mutilated.

Respect for national symbols:
1. Stand still and sing/recite respectfully; do not talk, laugh or move about during the anthem and pledge.
2. Fly the flag correctly (green-white-green, vertical stripes) and keep it clean; never use it as ordinary cloth.
3. Know what each symbol means — identity is understanding, not only display.

Summary: Flag, coat of arms, anthem, pledge, motto and currency express Nigeria''s land, rivers, strength, peace and progress. Knowing and respecting the symbols is the first mark of national identity.

Practice:
1. Define national identity and national symbol.
2. State what the green and white stripes of the flag represent.
3. Explain three features of the coat of arms.
4. State the national motto.
5. Give three ways of showing respect for national symbols.

Answers:
1. National identity: sense of belonging to a nation, sharing its symbols, history and values. National symbol: official emblem representing the country.
2. Green: agriculture/land''s wealth. White: peace and unity.
3. Any three: black shield — fertile soil; silver Y — Niger and Benue; red eagle — strength; white horses — dignity; Costus spectabilis — national flower.
4. "Unity and Faith, Peace and Progress".
5. Any three: stand attentively for anthem/pledge, fly flag correctly and cleanly, know the meanings, handle currency respectfully.'),
(2, 'National unity and integration', '["2", "National unity and integration", "Meaning, importance, factors promoting unity", "Unity measures and obstacles"]', '- **Week 2 — National unity and integration:** Meaning and importance of unity; diversity as strength; factors and government measures promoting unity; obstacles to unity.', 'TOPIC: National unity and integration

Meaning: National unity is the oneness of the people of a country despite differences of tribe, religion, language and region. National integration is the process of bringing diverse groups together into one nation with shared loyalty.

Why unity matters:
1. Peace and security: united people settle differences without violence.
2. Development: resources and talents from every part build the whole country.
3. Strength: a united Nigeria speaks with one voice and protects its interests.
4. Equal opportunity: every citizen can live, work and learn anywhere in the country.

Factors and measures promoting unity:
1. Common national symbols, anthem and pledge (Week 1); English as a common official language, with respect for Nigerian languages.
2. Federal Character principle — fair representation of states/groups in federal appointments and admissions.
3. Unity schools (Federal Government Colleges) and the National Youth Service Corps (NYSC), which mix young Nigerians across regions.
4. Inter-marriage, trade, travel, sport and national festivals that bring groups together.
5. Tolerance, hospitality and respect for other people''s religion and culture in daily life.

Obstacles to unity:
1. Tribalism/nepotism — favouring one''s own group over merit and fairness.
2. Religious intolerance and hate speech.
3. Unequal development and perceived injustice between regions.
4. Corruption and poor leadership that divide people for personal gain.

Summary: Unity makes Nigeria''s diversity a strength. Symbols, fair representation, NYSC, unity schools, tolerance and everyday mixing promote it; tribalism, intolerance, injustice and corruption destroy it.

Practice:
1. Define national unity and national integration.
2. State three importance of national unity.
3. Explain how NYSC and unity schools promote unity.
4. What is the Federal Character principle?
5. State three obstacles to national unity.

Answers:
1. Unity: oneness of a country''s people despite differences. Integration: process of bringing diverse groups into one nation with shared loyalty.
2. Any three: peace/security, development, national strength, equal opportunity.
3. They place young Nigerians from different regions together to live, learn and serve, building understanding and friendships across groups.
4. Fair representation of states/groups in federal appointments and admissions.
5. Any three: tribalism/nepotism, religious intolerance/hate speech, unequal development/injustice, corruption/poor leadership.'),
(3, 'Citizenship', '["3", "Citizenship", "Meaning, types, acquiring citizenship, indigene/settler care", "Citizenship by birth/registration/naturalisation"]', '- **Week 3 — Citizenship:** Meaning of citizen and citizenship; citizenship by birth, registration and naturalisation; dual citizenship awareness; rights that follow from citizenship.', 'TOPIC: Citizenship

Meaning: A citizen is a legal member of a country, with rights protected by its constitution and duties owed to it. Citizenship is that legal membership. It is different from merely living in a country: a visitor or resident who is not a citizen does not hold all citizens'' rights, such as voting in national elections.

Ways of becoming a Nigerian citizen (1999 Constitution, Chapter III):
1. **By birth (section 25):** a person born in Nigeria to a Nigerian parent or grandparent, or born outside Nigeria to a Nigerian parent, is a citizen by birth.
2. **By registration (section 26):** a woman who is or has been married to a Nigerian citizen, or a person of full age born outside Nigeria any of whose grandparents is a citizen of Nigeria, may be registered on application and approval (good character, intention to be domiciled in Nigeria, and the Oath of Allegiance).
3. **By naturalisation (section 27):** a foreigner who has lived in Nigeria for the required long period, is of good character, intends to live in Nigeria permanently, and takes the oath of allegiance may be granted citizenship.
4. A Nigerian citizen by birth may also hold another country''s citizenship (dual citizenship); citizenship by registration or naturalisation can be lost in defined circumstances, e.g. disloyalty — citizenship by birth cannot be taken away.

Citizenship in daily life:
1. Citizens carry evidence of identity where required (e.g. National Identification Number, NIN) and keep personal documents safe.
2. Place of birth is where a person was born; state/place of origin is the ancestral home community. The two may differ, and neither removes Nigerian citizenship or the right to live and work anywhere in Nigeria.
3. Good citizenship is shown in conduct: obeying laws, respecting others, and contributing to the community (Weeks 4 and 8).

Summary: Citizenship is legal membership of Nigeria, acquired by birth, registration or naturalisation under sections 25–27 of the constitution. It carries rights no visitor holds and duties every citizen owes.

Practice:
1. Define citizen and citizenship.
2. State the three ways of becoming a Nigerian citizen, with the constitutional section for each.
3. Distinguish between place of birth and place of origin.
4. Name two rights a citizen holds that a visitor does not.
5. Can citizenship by birth be taken away? Explain briefly.

Answers:
1. Citizen: legal member of a country with constitutional rights and duties. Citizenship: that legal membership.
2. By birth — s.25; by registration — s.26; by naturalisation — s.27.
3. Place of birth: where a person was born. Place of origin: ancestral home community.
4. Any two: vote in national elections, hold a Nigerian passport as of right, stand for elective office, protection of citizenship itself.
5. No. Citizenship by birth cannot be renounced by the state or taken away; only registration/naturalisation citizenship can be lost in defined cases.'),
(4, 'Rights and duties of citizens', '["4", "Rights and duties of citizens", "Fundamental rights (Ch. IV), duties (s.24), balance", "Rights/duties lists and differences"]', '- **Week 4 — Rights and duties of citizens:** Fundamental human rights in Chapter IV of the 1999 Constitution; duties under section 24; political, social and economic rights; consequences of neglecting duties.', 'TOPIC: Rights and duties of citizens

Meaning: Rights are freedoms and entitlements the constitution guarantees to every person in Nigeria (some, such as freedom from discrimination, expressly to citizens). Duties (obligations) are responsibilities every citizen owes to the country and to other citizens. Rights and duties balance each other: one person''s right ends where another''s begins.

Fundamental human rights (1999 Constitution, Chapter IV, sections 33–44):
| Right | Section | In simple words |
|---|---|---|
| Life | 33 | No one may be deprived of life except by lawful court sentence |
| Dignity of the human person | 34 | No torture or inhuman/degrading treatment |
| Personal liberty | 35 | No arrest or detention except as the law allows |
| Fair hearing | 36 | A fair, public hearing by an impartial court |
| Private and family life | 37 | Privacy of home, correspondence and communication |
| Thought, conscience and religion | 38 | Freedom to hold and practise one''s faith |
| Expression and the press | 39 | Freedom to hold opinions and share information |
| Peaceful assembly and association | 40 | Freedom to gather peacefully and join lawful groups |
| Freedom of movement | 41 | Freedom to move and reside anywhere in Nigeria |
| Freedom from discrimination | 42 | No discrimination by tribe, religion, sex or origin |
| Property | 43–44 | Right to own property; government acquisition only by law with compensation |

Types of rights:
1. **Political rights:** vote and be voted for, join a political party.
2. **Social rights:** education, health care, association, religion.
3. **Economic rights:** own property, work, engage in lawful business.

Duties of citizens (section 24 and civic practice):
1. Abide by the constitution and obey the laws of Nigeria.
2. Be loyal to Nigeria; respect national symbols; defend the country when lawfully called upon.
3. Pay taxes and levies honestly; protect public property.
4. Respect the rights and dignity of others; assist law-enforcement agencies with information.
5. Contribute to community development; keep the environment clean; vote and participate in civic life when of age.

Importance and consequences:
1. Rights protect the citizen from oppression and guarantee dignity and freedom.
2. Duties keep society orderly, fund public services through taxes, and protect everyone''s rights.
3. Neglect of duties brings consequences: breakdown of law and order, poor public services, insecurity, and loss of the very rights citizens claim.

Summary: Chapter IV guarantees rights from life and dignity to movement and freedom from discrimination; section 24 sets duties of obedience, loyalty, tax payment and respect for others. A good citizen claims rights and performs duties together.

Practice:
1. Define rights and duties.
2. List five fundamental rights with their constitutional sections.
3. Classify as political, social or economic: (a) voting, (b) owning a shop, (c) attending school.
4. State five duties of a Nigerian citizen.
5. State two consequences of citizens neglecting their duties.

Answers:
1. Rights: freedoms/entitlements guaranteed by the constitution. Duties: responsibilities owed to the country and others.
2. Any five from the table, correctly sectioned.
3. (a) Political; (b) economic; (c) social.
4. Any five from the duties list.
5. Any two: lawlessness, poor services from unpaid taxes, insecurity, erosion of rights.'),
(5, 'The constitution and the rule of law', '["5", "The constitution and the rule of law", "Meaning, supremacy, features, rule-of-law principles", "Constitution and rule of law"]', '- **Week 5 — The constitution and the rule of law:** Meaning and supremacy of the constitution; its main features; meaning and principles of the rule of law; equality before the law.', 'TOPIC: The constitution and the rule of law

Meaning: A constitution is the supreme set of written fundamental laws that establishes how a country is governed, the powers of government, and the rights and duties of citizens. The rule of law means government and citizens alike are subject to the law — no one is above it.

The Nigerian constitution:
1. The current constitution is the Constitution of the Federal Republic of Nigeria 1999 (as amended). It is supreme: any law or action inconsistent with it is void to the extent of the inconsistency.
2. Main contents: fundamental objectives and directive principles of state policy (Chapter II), citizenship (Chapter III), fundamental rights (Chapter IV), the arms and tiers of government, elections, and amendment procedures.
3. It promotes unity by guaranteeing equal rights, freedom of movement and non-discrimination to every Nigerian (Weeks 2 and 4).

Principles of the rule of law:
1. **Equality before the law:** rich and poor, leader and follower, answer to the same law.
2. **Supremacy of the law:** government acts only within powers the constitution and laws grant.
3. **Fair hearing and independent courts:** disputes are settled by impartial judges, not by force or favour (section 36).
4. **Protection of rights:** laws and officials must respect fundamental rights; a citizen whose rights are violated may go to court.

Importance:
1. Prevents dictatorship and abuse of power.
2. Gives citizens confidence that rights will be protected and contracts enforced.
3. Settles disputes peacefully and predictably, supporting development.

Summary: The 1999 Constitution is Nigeria''s supreme law, defining government powers and citizens'' rights and duties. The rule of law subjects everyone — including government — to that law equally, with fair hearing in independent courts.

Practice:
1. Define constitution and rule of law.
2. State the full name of Nigeria''s current constitution.
3. Explain constitutional supremacy.
4. List three principles of the rule of law.
5. State three importance of the rule of law.

Answers:
1. Constitution: supreme written fundamental laws governing a country. Rule of law: everyone, including government, is subject to the law.
2. Constitution of the Federal Republic of Nigeria 1999 (as amended).
3. The constitution is above every other law and action; anything inconsistent with it is void to that extent.
4. Any three: equality before the law, supremacy of the law, fair hearing/independent courts, protection of rights.
5. Any three: prevents abuse of power, protects rights/confidence, peaceful settlement of disputes, supports development.'),
(6, 'Democracy, government and elections', '["6", "Democracy, government and elections", "Meaning, characteristics, arms/tiers, voting", "Democracy features; electoral process"]', '- **Week 6 — Democracy, government and elections:** Meaning and characteristics of democracy; three arms and three tiers of government in Nigeria; elections, voting age and secret ballot; roles of INEC in outline.', 'TOPIC: Democracy, government and elections

Meaning: Democracy is government of the people, by the people and for the people — leaders are chosen by citizens in free elections and remain accountable to them. Government is the machinery through which a state is ruled.

Characteristics of democracy:
1. Free, fair and regular elections; citizens of voting age (18 years in Nigeria) choose leaders by secret ballot.
2. Fundamental rights are protected, including expression, association and a free press.
3. Rule of law and independent courts; leaders can be removed peacefully by election or lawful process.
4. Majority rule with respect for minority rights; more than one political party may compete.

Arms and tiers of government in Nigeria:
| | Levels / parts | Main work |
|---|---|---|
| Three arms | Legislature (National/State Assemblies) | Makes laws |
| | Executive (President/Governors, ministers/commissioners) | Implements laws and runs government |
| | Judiciary (courts) | Interprets laws and settles disputes |
| Three tiers | Federal, State, Local Government | Each governs its constitutionally assigned matters; local government is closest to the people |

Separation of powers means no arm holds all power; checks and balances let each arm restrain the others — for example, courts can declare an executive action unconstitutional.

Elections:
1. The Independent National Electoral Commission (INEC) organises national and state elections in outline: registration of voters, conduct of voting, counting and declaration of results.
2. Voting is by secret ballot: each voter marks a choice privately, so no one can be forced or bought openly.
3. Electoral offences — vote buying, ballot snatching, falsifying results, violence — destroy democracy and are punishable by law.
4. Citizens who are not yet of voting age still practise democracy: class elections, respecting results, and peaceful disagreement.

Summary: Democracy rests on free elections by secret ballot, protected rights, rule of law and accountable leaders. Nigeria''s government works through three arms (legislature, executive, judiciary) and three tiers (federal, state, local), with INEC conducting elections.

Practice:
1. Define democracy and government.
2. State four characteristics of democracy.
3. Name the three arms of government and the main work of each.
4. Name the three tiers of government in Nigeria.
5. State the voting age in Nigeria and explain secret ballot.

Answers:
1. Democracy: government of/by/for the people, leaders chosen in free elections and accountable. Government: machinery through which a state is ruled.
2. Any four from the characteristics list.
3. Legislature — makes laws; executive — implements laws/runs government; judiciary — interprets laws/settles disputes.
4. Federal, state and local government.
5. 18 years; each voter marks a choice privately, free from force or open buying.'),
(7, 'Leadership and followership', '["7", "Leadership and followership", "Meaning, qualities, types, responsibilities of followers", "Qualities of a good leader"]', '- **Week 7 — Leadership and followership:** Meaning of leadership; qualities of a good leader; types of leadership; duties of good followers; leadership in school and community.', 'TOPIC: Leadership and followership

Meaning: Leadership is the ability to guide, influence and organise people towards a common goal. A leader is the person who exercises that guidance. Followership is the role of those who support, cooperate with and hold leaders accountable.

Qualities of a good leader:
1. Honesty and integrity — truthful, incorruptible, keeps promises.
2. Vision and competence — knows the goal and how to reach it.
3. Fairness — treats everyone justly, without tribal or personal favouritism.
4. Humility and listening — accepts advice and correction.
5. Courage and responsibility — takes decisions and accepts blame, shares credit.
6. Self-discipline and example — punctual, hardworking, law-abiding.

Types of leadership:
1. **Democratic:** leader consults followers and decides with their input; suits schools, co-operatives and democratic government.
2. **Autocratic:** leader decides alone and expects obedience; fast in emergencies but can breed resentment.
3. **Laissez-faire:** leader leaves followers almost entirely free; works only with mature, self-disciplined groups.
4. Traditional, religious and elected leadership all exist in Nigerian communities; each is judged by the same qualities above.

Duties of good followers:
1. Cooperate with lawful instructions; support good policies actively, not only by words.
2. Offer honest advice and constructive criticism through proper channels.
3. Hold leaders accountable peacefully — ask questions, vote, use courts and press lawfully.
4. Refuse to follow instructions that are illegal or harmful, and report them appropriately.

Summary: Good leaders are honest, competent, fair, humble, courageous and disciplined; democratic leadership consults followers. Good followers cooperate, advise honestly and hold leaders accountable by lawful means.

Practice:
1. Define leadership and followership.
2. State five qualities of a good leader.
3. Distinguish between democratic and autocratic leadership.
4. State three duties of good followers.
5. A class captain favours friends in sharing duties. Which leadership qualities are missing?

Answers:
1. Leadership: guiding/influencing/organising people towards a common goal. Followership: supporting, cooperating with and holding leaders accountable.
2. Any five from the qualities list.
3. Democratic: consults followers, shared decisions. Autocratic: decides alone, expects obedience.
4. Any three from the followers list.
5. Fairness, honesty/integrity (and humility/example) — favouritism is the opposite of just leadership.'),
(8, 'Social values, discipline and social justice', '["8", "Social values, discipline and social justice", "Values, discipline, equity, fairness in daily life", "Values and justice concepts"]', '- **Week 8 — Social values, discipline and social justice:** Meaning of values; core Nigerian social values; discipline and self-control; social justice, equity and fairness.', 'TOPIC: Social values, discipline and social justice

Meaning: Values are principles a society regards as right and important, guiding behaviour. Social values are those principles as they govern life with other people. Discipline is self-control and obedience to rules for a good purpose. Social justice is fairness in how opportunities, resources, rights and burdens are shared in society.

Core social values:
1. **Honesty and integrity:** truthfulness in speech, records and dealings.
2. **Respect:** for elders, for other people''s rights, religion and culture, and for public property.
3. **Tolerance and hospitality:** accepting differences and welcoming others.
4. **Hard work and dignity of labour:** every lawful work is honourable; laziness and dependence are discouraged.
5. **Co-operation and communal spirit:** extended-family and community support; helping neighbours in need.
6. **Patriotism:** love of country shown in service, not only in words.

Discipline:
1. Self-discipline: controlling temper, time, appetite and speech; doing homework, chores and duties without being forced.
2. Discipline in school and society: punctuality, obeying rules, queueing, keeping the environment clean.
3. Indiscipline — examination malpractice, cultism, vandalism, lateness, disrespect — harms the individual and the whole community and attracts sanctions.

Social justice, equity and fairness:
1. **Equality** gives everyone the same treatment; **equity** gives each person what they need to have a fair chance — for example, extra support for a student with a disability.
2. Fairness in daily life: sharing duties and resources justly, hearing both sides before judging, no discrimination by tribe, religion, sex or wealth (section 42).
3. Injustice — bribery, favouritism, denial of rights — breeds anger and conflict; justice builds trust and peace.

Summary: Honesty, respect, tolerance, hard work, co-operation and patriotism are core Nigerian social values. Discipline applies them to oneself; social justice applies fairness and equity to everyone.

Practice:
1. Define values, discipline and social justice.
2. State five core social values and explain one.
3. Distinguish between equality and equity, with an example.
4. Give three examples of indiscipline in school and one consequence of each.
5. How does social justice promote peace?

Answers:
1. Values: principles regarded as right/important, guiding behaviour. Discipline: self-control and obedience to rules for a good purpose. Social justice: fairness in sharing opportunities, resources, rights and burdens.
2. Any five from the values list, one explained.
3. Equality: same treatment for all. Equity: support matched to need for a fair chance (e.g. extra help for a student with a disability).
4. Any three: malpractice, cultism, vandalism, lateness, disrespect — with sensible consequences (sanctions, harm, lost learning, damaged property).
5. Fair treatment removes grievances and builds trust, so disputes are settled peacefully instead of by conflict.'),
(9, 'Security, peace and conflict resolution', '["9", "Security, peace and conflict resolution", "Personal/community security, agencies, peaceful resolution", "Security awareness; conflict causes/solutions"]', '- **Week 9 — Security, peace and conflict resolution:** Meaning of security; personal, school and community safety; security agencies; causes of conflict and peaceful ways of resolving it.', 'TOPIC: Security, peace and conflict resolution

Meaning: Security is freedom from danger, threat and harm to life and property. Peace is not only the absence of fighting but the presence of justice, safety and good relations. Conflict is a disagreement or clash of interests between people or groups.

Personal, school and community security:
1. Personal: be alert, avoid isolated places at night, do not share personal information with strangers, tell a trusted adult about threats.
2. School: obey safety rules, report strangers, bullying, dangerous objects and damaged facilities; know assembly points for fire/emergency drills.
3. Community: know neighbours, join lawful community watch arrangements, report suspicious activity to authorities, keep environment lit and clean.
4. In an emergency in Nigeria, the national emergency number is **112**; students alert a trusted adult and school authorities first where possible.

Security agencies (in outline):
1. **Nigeria Police Force:** internal law and order, crime prevention and investigation.
2. **Armed Forces:** defence of the country against external aggression; support civil authority when lawfully called.
3. **Nigeria Security and Civil Defence Corps (NSCDC):** protection of public infrastructure and civil defence.
4. **Federal Road Safety Corps (FRSC):** safety on the roads. Citizens support agencies with information and obedience to the law; no citizen takes the law into their own hands.

Conflict: causes and peaceful resolution:
1. Causes: misunderstanding, competition for resources, injustice, intolerance, rumours and hate speech, poor communication.
2. Peaceful resolution: dialogue and listening to both sides, mediation by a neutral elder/teacher, compromise, apology and forgiveness, and lawful channels (school authorities, community leaders, courts) where needed.
3. Violence, revenge and mob action are never acceptable solutions; they multiply harm and attract legal punishment.

Summary: Security protects life and property at personal, school and community levels, supported by police, armed forces, NSCDC and FRSC. Conflict is normal; violence is not — dialogue, mediation, compromise and lawful channels resolve it.

Practice:
1. Define security, peace and conflict.
2. State three personal-security rules for a JSS1 student.
3. Name three security agencies and the main duty of each.
4. State four causes of conflict.
5. Describe a peaceful way to resolve a quarrel between two classmates over a lost book.

Answers:
1. Security: freedom from danger/threat to life and property. Peace: absence of fighting plus justice, safety and good relations. Conflict: disagreement/clash of interests.
2. Any three from the personal list.
3. Police — internal law/order; Armed Forces — external defence; NSCDC — infrastructure/civil defence; FRSC — road safety (any three).
4. Any four from the causes list.
5. Calm dialogue, both sides heard, mediation by teacher/prefect if needed, agreement/apology/compromise, no violence or revenge.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9 consolidated; mixed practice", "Whole-term BECE-style foundation"]', '- **Week 10 — Revision:** No new topic. Definitions, symbol meanings, rights/duties tables and scenario practice across Weeks 1–9.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision is the organised re-study of the term''s work to fix definitions, symbol meanings, rights/duties tables and peaceful-conduct scenarios before examination. No new topic is introduced this week.

Revision map:
1. **Identity and unity (Weeks 1–2):** flag, coat of arms, anthem, pledge, motto; unity factors, NYSC, unity schools, Federal Character; obstacles.
2. **Citizenship, rights, duties (Weeks 3–4):** birth/registration/naturalisation (ss.25–27); Chapter IV rights (ss.33–44); duties (s.24); balance of rights and duties.
3. **Constitution, democracy, leadership (Weeks 5–7):** supremacy and rule of law; democratic characteristics; arms/tiers; INEC, secret ballot, voting age 18; leader qualities and follower duties.
4. **Values, justice, security (Weeks 8–9):** core values, discipline, equity vs equality; personal/school/community security, agencies, 112; conflict causes and peaceful resolution.

Common examination traps:
1. Confusing place of birth with place of origin, or citizenship by registration with naturalisation.
2. Listing duties as rights (paying tax is a duty; fair hearing is a right).
3. Naming the arms (legislature/executive/judiciary) when tiers (federal/state/local) are asked, or the reverse.
4. Calling equality and equity the same thing.
5. Giving violent or revenge answers to conflict questions — BECE expects peaceful, lawful resolution.

Summary: The term builds from who Nigerians are (identity, unity, citizenship), through what the constitution guarantees and requires (rights, duties, rule of law, democracy), to how citizens live together (leadership, values, justice, security and peace).

Practice (mixed, BECE foundation style):
1. The silver Y on the coat of arms represents (a) two horses (b) Rivers Niger and Benue (c) fertile soil (d) the national flower.
2. Citizenship by naturalisation is under section (a) 24 (b) 25 (c) 26 (d) 27.
3. Which is a duty, not a right? (a) fair hearing (b) freedom of movement (c) paying taxes (d) freedom of religion.
4. The arm of government that interprets laws is the (a) legislature (b) executive (c) judiciary (d) INEC.
5. Voting age in Nigeria is (a) 16 (b) 18 (c) 21 (d) 25.
6. State three qualities of a good leader and two duties of good followers.

Answers:
1. (b) Rivers Niger and Benue.
2. (d) 27.
3. (c) paying taxes.
4. (c) judiciary.
5. (b) 18.
6. Any three leader qualities and two follower duties from Week 7.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'citizenship-social-values' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 3, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS Cultural and Creative Arts, the state scheme and the school timetable; schools differ in how art/music/dance/drama periods are split and whether specialist teachers take each strand.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references are added.\n- **Cultural and religious sensitivity:** dance, costume, masquerade and festival content must be taught respectfully; follow school policy and parental guidance on participation, dress and mixed-gender dance/drama grouping. A student who cannot take part in a performance for faith or health reasons should be given an alternative role (design, music, narration, props).\n- **Materials safety:** no solvent-based paints, no unknown dyes/pigments, no sharp carving for JSS 1 without close supervision; check allergies (latex, dust, some clays/paints) and keep a first-aid route known.\n- **Music notation ceiling:** simple staff, treble clef awareness and basic note values only at this level; do not turn CCA into full theory-of-music examination drilling.\n- Week 10 is revision/exhibition/performance only — no new topic."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Elements and principles of design', '["1", "Elements and principles of design", "Identify the elements of art and use principles to judge and improve artwork", "Element hunt in artworks; design a patterned border", "Art pictures, sketchbooks, pencils, rulers, colour pencils"]', '- **Week 1 — Elements and principles of design:** Line, shape, form, colour, texture, space and value; balance, contrast, emphasis, pattern, rhythm, unity, movement and proportion. Activities: Element hunt in artworks; design a patterned border. Resources: Art pictures, sketchbooks, pencils, rulers, colour pencils.', 'TOPIC: Elements and principles of design

Meaning: Design is the planned arrangement of visual elements to make artwork that is clear, attractive and meaningful. The elements of art are the building blocks; the principles of design are the rules for arranging them well.

The elements of art:
1. Line is a mark made by a moving point — straight, curved, zigzag, thick or thin; line can show outline, movement and feeling.
2. Shape is a flat enclosed area (circle, square, triangle, free-form).
3. Form is three-dimensional, with height, width and depth, like a ball or a pot.
4. Colour has hue (its name, e.g. red), value (lightness or darkness) and intensity (brightness or dullness).
5. Texture is how a surface feels or looks as if it feels — rough, smooth, silky, coarse.
6. Space is the area around and between objects.
7. Value is the range from light to dark that makes flat shapes look solid.

The principles of design:
1. Balance is the even distribution of visual weight — symmetrical (same both sides) or asymmetrical (different but still balanced).
2. Contrast is strong difference, e.g. light against dark or rough against smooth; it creates emphasis, the focal point the eye sees first.
3. Pattern is a repeated motif; rhythm is pattern with movement, guiding the eye across the work; movement is the path the eye follows through the work, from one part to the next.
4. Unity (harmony) means all parts belong together; proportion is the size relationship between parts, e.g. a head that is too big for the body.

Using elements and principles:
1. Before drawing, decide the focal point, then arrange shapes and colours to lead the eye to it.
2. A good design can be explained: name the elements you used and the principle each one serves.
3. Copying is practice, not design; change arrangement, colour or motif to make the work your own.
4. Keep work neat: clean edges, planned margins and a title/name label are part of presentation.

**Labelled diagram (draw and label):** A labelled poster grid of seven boxes: LINE (five line types), SHAPE (flat shapes), FORM (sphere/cube with shading), COLOUR (colour wheel segment), TEXTURE (rough/smooth patches), SPACE (object with space around it), VALUE (five-step light-to-dark scale). Under it, arrows show BALANCE, CONTRAST, EMPHASIS and MOVEMENT/RHYTHM on one sample picture.

| Term | Meaning | Example |
|---|---|---|
| Element | Building block of art | Line, colour, texture |
| Principle | Rule for arranging elements | Balance, contrast, unity |
| Motif | Single unit repeated in pattern | One leaf shape repeated |
| Focal point | Part seen first | Bright red flower in a green field |

Summary: Elements are what art is made of; principles are how they are arranged. A strong JSS artwork uses both deliberately and can be explained in those words.

Practice:
1. Name the seven elements of art.
2. What is the difference between shape and form?
3. A picture has one bright yellow sun in a dull grey sky. Which principle is at work?
4. Define proportion.

Answers:
1. Line, shape, form, colour, texture, space and value.
2. Shape is flat (2-D); form is solid (3-D) with depth.
3. Contrast creating emphasis — the sun is the focal point.
4. The size relationship between parts of a work or object.'),
(2, 'Drawing: observation, shading and perspective', '["2", "Drawing: observation, shading and perspective", "Draw objects and simple scenes from observation with shading and one-point perspective", "Still-life drawing; one-point perspective street/room drawing", "Pencils (HB, 2B, 4B), erasers, sketchbooks, still-life objects, rulers"]', '- **Week 2 — Drawing: observation, shading and perspective:** Contour and gesture drawing, proportion, light and shade, cross-hatching, horizon line, vanishing point, one-point perspective. Activities: Still-life drawing; one-point perspective street/room drawing. Resources: Pencils (HB, 2B, 4B), erasers, sketchbooks, still-life objects, rulers.', 'TOPIC: Drawing: observation, shading and perspective

Meaning: Drawing is making images with lines and tones, usually in pencil or pen. Observational drawing means drawing what you actually see, not what you assume an object looks like.

Drawing from observation:
1. Look more than you draw: compare heights and widths, e.g. hold a pencil at arm''s length to measure one part against another.
2. Begin with light guide shapes (oval, box, cylinder), check proportion, then add detail; dark lines come last.
3. Contour drawing follows the edges of the object slowly with the eye; gesture drawing captures movement quickly with loose lines.
4. For the human figure, measure in ''heads'': an adult figure is roughly seven to eight heads tall; a JSS student''s figure is fewer — measure, do not guess.

Light, shade and tone:
1. Decide where light comes from; surfaces facing the light are lightest, surfaces turned away are darkest, and the cast shadow falls opposite the light.
2. Shading techniques include smooth blending, hatching (parallel lines), cross-hatching (crossed lines) and stippling (dots); closer lines/dots give darker tone.
3. Leave highlights white or lightest; a full value range from white to near-black makes objects look round and solid.
4. Do not outline everything heavily — tone and edges together create form.

Perspective:
1. Perspective is drawing three-dimensional space on a flat page so near objects look bigger and far objects look smaller.
2. In one-point perspective, parallel lines going away from the viewer appear to meet at a single vanishing point on the horizon line (eye level).
3. Draw the horizon line, mark the vanishing point, then rule the receding edges of a road, room or building to that point; vertical lines stay vertical.
4. Objects nearer the viewer overlap objects behind them and hide part of them — this overlapping also creates depth.

**Labelled diagram (draw and label):** Two labelled drawings side by side: (1) a shaded sphere labelled LIGHT SOURCE, HIGHLIGHT, MID-TONE, CORE SHADOW, CAST SHADOW; (2) a one-point perspective road labelled HORIZON LINE, VANISHING POINT, receding edges ruled to the point, near building large, far building small.

| Technique | How it is done | Effect |
|---|---|---|
| Hatching | Parallel lines | Tone and direction |
| Cross-hatching | Lines crossed over lines | Darker tone |
| Stippling | Many dots | Soft, grainy tone |
| Blending | Smooth rubbing of pencil | Smooth, photographic tone |

Summary: Observe, measure proportion, build from guide shapes, shade from a single light source, and use horizon line plus vanishing point to create depth.

Practice:
1. Why draw light guide shapes first?
2. Where does a cast shadow fall?
3. What are the horizon line and vanishing point?
4. Name two shading techniques.

Answers:
1. To fix proportion and position before committing to detail; they are easy to correct.
2. On the side opposite the light source.
3. Horizon line is eye level; the vanishing point on it is where receding parallel lines appear to meet.
4. Any two of hatching, cross-hatching, stippling, blending.'),
(3, 'Colour theory and painting', '["3", "Colour theory and painting", "Mix colours accurately and paint a composed picture using warm/cool colour and tints/shades", "Colour-wheel painting; landscape or still-life painting", "Poster/water colours (non-toxic), brushes, palettes, water jars, cartridge paper, aprons"]', '- **Week 3 — Colour theory and painting:** Primary, secondary and tertiary colours, colour wheel, tint, shade, tone, warm/cool colours, complementary colours, composition, painting care and safety. Activities: Colour-wheel painting; landscape or still-life painting. Resources: Poster/water colours (non-toxic), brushes, palettes, water jars, cartridge paper, aprons.', 'TOPIC: Colour theory and painting

Meaning: Painting is applying pigment (colour) in a liquid medium to a surface. Colour theory is the organised knowledge of how colours relate and mix.

The colour wheel:
1. Primary colours — red, blue, yellow — cannot be mixed from other colours; they are the parents of all other hues.
2. Secondary colours are made by mixing two primaries: red + blue = violet, blue + yellow = green, yellow + red = orange.
3. Tertiary colours mix a primary with a neighbouring secondary: red-orange, yellow-orange, yellow-green, blue-green, blue-violet, red-violet.
4. Colours opposite each other on the wheel are complementary (e.g. red and green); placed side by side they make each other look brighter.

Tint, shade, warm and cool:
1. A tint is a colour lightened with white; a shade is a colour darkened with black; a tone is a colour dulled with grey.
2. Warm colours (reds, oranges, yellows) seem to advance and feel hot/active; cool colours (blues, greens, violets) seem to recede and feel calm.
3. Use warm colours for near/focal areas and cool colours for distance to deepen a landscape.
4. Mix on the palette, test on scrap paper, and clean the brush between colours to avoid muddy mixtures.

Composition and painting safety:
1. Composition is the arrangement of the picture: choose a focal point, balance shapes and colours, and avoid placing everything in the centre or one corner.
2. Work from light to dark with watercolour; with poster colour, large background areas first, details last.
3. Use only non-toxic school paints; never put brushes in the mouth, never taste paint, wash hands after painting and keep paint water away from drinking water.
4. Store brushes with bristles up or flat, wash palettes, and dispose of paint water as the teacher directs — not into drinking-water sources.

**Labelled diagram (draw and label):** A labelled 12-part colour wheel: primaries RED, BLUE, YELLOW in a triangle; secondaries ORANGE, GREEN, VIOLET between them; six tertiaries between primary and secondary; a line across the wheel labelled COMPLEMENTARY PAIR; below, one colour shown as TINT (+ white) and SHADE (+ black).

| Mixture | Result | Type |
|---|---|---|
| Red + yellow | Orange | Secondary |
| Blue + yellow | Green | Secondary |
| Red + blue | Violet | Secondary |
| Yellow + green | Yellow-green | Tertiary |
| Blue + white | Light blue | Tint |

Summary: Primaries mix secondaries, secondaries with primaries mix tertiaries; white makes tints, black makes shades; warm advances, cool recedes; composition gives the painting a focal point.

Practice:
1. List the primary and secondary colours.
2. How do you make a tint and a shade of green?
3. Why do painters use cool colours in the distance?
4. Give two painting safety rules.

Answers:
1. Primary: red, blue, yellow. Secondary: orange, green, violet.
2. Tint: green + white. Shade: green + black.
3. Cool colours appear to recede, creating depth.
4. Non-toxic paints only and never taste paint/put brushes in mouth; wash hands after painting (any two valid).'),
(4, 'Printmaking and Nigerian textile traditions', '["4", "Printmaking and Nigerian textile traditions", "Make repeat-pattern prints and explain adire, tie-dye and batik as resist-dyeing traditions", "Stamp/block pattern printing on paper or cloth; resist-design planning", "Stamps, foam blocks, poster paint/printing ink, paper/cloth, aprons, gloves as directed"]', '- **Week 4 — Printmaking and Nigerian textile traditions:** Motif and repeat pattern, relief printing, resist dyeing, adire (Yoruba indigo), tie-dye, batik, aso-oke and akwete weaving awareness, dye safety. Activities: Stamp/block pattern printing on paper or cloth; resist-design planning. Resources: Stamps, foam blocks, poster paint/printing ink, paper/cloth, aprons, gloves as directed.', 'TOPIC: Printmaking and Nigerian textile traditions

Meaning: Printmaking is making an image by transferring ink or paint from a prepared surface (block, stamp, stencil) to paper or cloth, so the image can be repeated. Textiles are cloth and the arts of decorating and weaving it.

Pattern and relief printing:
1. A motif is the single unit repeated to make a pattern; repeats may be straight rows, half-drop (each row shifted halfway) or rotated.
2. In relief printing the raised part of the block carries the ink and prints; the cut-away part stays blank — the print is a mirror image of the block.
3. Plan the repeat on paper first, mark registration (alignment) guides, ink evenly and press firmly without sliding.
4. Clean blocks and stamps after use so the next print stays sharp; wash hands and aprons after printing.

Resist dyeing: adire, tie-dye and batik:
1. Resist dyeing protects parts of cloth from dye so a pattern appears where the dye could not reach.
2. Adire is the Yoruba indigo resist-dyed cloth tradition of south-western Nigeria, with patterns made by stitching, tying or applying starch paste before dyeing.
3. Tie-dye folds, twists and ties cloth tightly before dyeing; the tied parts resist the dye. Batik uses hot wax as the resist, applied with a canting tool or stamp, then dyed.
4. Hot wax and hot dye baths are handled by trained adults only. Students design patterns, tie cloth and observe; gloves/aprons are worn as directed, dye splashes are wiped up at once because a wet floor is slippery, and dyes are never tasted or mixed with food items.

Nigerian woven cloth awareness:
1. Aso-oke is the prestigious hand-woven cloth of the Yoruba, woven in narrow strips on a loom and sewn together.
2. Akwete cloth is woven by Igbo women of Akwete in Abia State, known for patterned designs; ukara cloth carries indigo designs with symbolic motifs.
3. Woven cloth is made by interlacing warp threads (lengthwise) with weft threads (crosswise) on a loom.
4. These textiles carry identity, status and history, and provide income for weavers and dyers; buy and wear them respectfully, knowing their names and origins.

**Labelled diagram (draw and label):** Three labelled panels: (1) a block with raised motif, ink roller and printed repeat labelled MOTIF, RELIEF BLOCK, REPEAT; (2) tied cloth → dye bath → opened patterned cloth labelled TIE, DYE (adult-handled), RESIST PATTERN; (3) a simple loom labelled WARP and WEFT with woven strips sewn into aso-oke.

| Tradition | People/place | Method |
|---|---|---|
| Adire | Yoruba, south-west Nigeria | Indigo resist: stitch/tie/starch |
| Tie-dye | Many Nigerian communities | Fold and tie, then dye |
| Batik | Origin Java/Indonesia; adopted practice in Nigeria | Hot-wax resist, then dye |
| Aso-oke | Yoruba | Narrow-strip loom weaving |
| Akwete | Igbo, Abia State | Patterned loom weaving |

Summary: Printing repeats a motif from a prepared surface; resist dyeing (adire, tie-dye, batik) patterns cloth by protecting parts from dye; aso-oke and akwete show Nigeria''s weaving heritage. Heat and dyes are adult-handled.

Practice:
1. What is a motif and a repeat pattern?
2. Why is a relief print a mirror image of the block?
3. What makes adire, tie-dye and batik ''resist'' methods?
4. Who handles hot wax and hot dye, and why?

Answers:
1. A motif is the single unit; a repeat pattern is that unit repeated in an organised way.
2. The inked raised surface is pressed face-down onto paper/cloth, reversing left and right.
3. Part of the cloth is protected so dye cannot reach it, forming the pattern.
4. Trained adults only, because hot wax/dye can burn and some dyes are harmful if misused.'),
(5, 'Nigerian art heritage and appreciation', '["5", "Nigerian art heritage and appreciation", "Identify major Nigerian art traditions and appreciate artworks using art vocabulary", "Picture study and gallery walk; write a short art appreciation", "Art pictures/books, map of Nigeria, sketchbooks"]', '- **Week 5 — Nigerian art heritage and appreciation:** Nok terracotta, Igbo-Ukwu bronzes, Ife heads, Benin bronzes, traditional crafts, contemporary Nigerian art, museums, appreciation vocabulary. Activities: Picture study and gallery walk; write a short art appreciation. Resources: Art pictures/books, map of Nigeria, sketchbooks.', 'TOPIC: Nigerian art heritage and appreciation

Meaning: Art heritage is the artworks, crafts and skills inherited from earlier generations. Art appreciation is looking at artwork carefully, describing it with correct vocabulary and judging its quality and meaning with reasons.

Great traditions of the past:
1. The Nok culture of central Nigeria made terracotta (fired clay) heads and figures over 2,000 years ago — among the earliest known sculptures in Africa.
2. Igbo-Ukwu in the south-east produced intricate bronze castings, including the famous roped pot, showing advanced metalworking many centuries ago.
3. Ife, the Yoruba ancestral city, is famed for naturalistic bronze and terracotta heads of kings and queens, so lifelike they astonished early European viewers.
4. Benin Kingdom artists cast bronze plaques and heads recording court life, history and the Oba''s power; many were looted in 1897, and returns to Nigeria have begun in recent years.

Living crafts and contemporary art:
1. Traditional crafts still practised include bronze casting (Benin City, Igun Street), wood carving, pottery, beadwork, leatherwork, weaving and dyeing.
2. Contemporary Nigerian artists work in painting, sculpture, photography, film and digital art, treating themes of identity, city life, faith, politics and the environment.
3. Art earns income through commissions, exhibitions, design, film, advertising and craft sales, and it preserves identity for future generations.
4. Museums and cultural sites protect heritage; visitors must not touch, damage or remove objects, and looting or illegal sale of antiquities destroys national history.

How to appreciate an artwork:
1. Describe first: subject, materials, size, colours, lines, shapes and texture — only what you can see.
2. Analyse next: how elements and principles are arranged — balance, contrast, emphasis, pattern, unity.
3. Interpret: what the work means, its story, mood and cultural background; then judge: how successful it is, with reasons from the evidence.
4. Use respectful, specific language: ''the dark background creates contrast that emphasises the bronze head'' is stronger than ''it is fine''.

**Labelled diagram (draw and label):** A labelled map of Nigeria marking NOK (central), IGBO-UKWU (south-east), IFE (south-west) and BENIN CITY (south-south), each with a small labelled sketch: terracotta head, roped pot, Ife head, bronze plaque. Below, a four-step staircase: DESCRIBE → ANALYSE → INTERPRET → JUDGE.

| Tradition | Material | Known for |
|---|---|---|
| Nok | Terracotta | Early heads/figures, central Nigeria |
| Igbo-Ukwu | Bronze | Intricate castings, roped pot |
| Ife | Bronze/terracotta | Naturalistic royal heads |
| Benin | Bronze/brass | Plaques and heads of court life |

Summary: Nigeria''s heritage — Nok, Igbo-Ukwu, Ife and Benin — proves ancient mastery; living crafts and contemporary art continue it. Appreciation describes, analyses, interprets and judges with evidence.

Practice:
1. Match each tradition to its material: Nok, Ife, Benin.
2. What happened to many Benin bronzes in 1897?
3. List the four steps of art appreciation.
4. Give two ways art can earn income today.

Answers:
1. Nok — terracotta; Ife — bronze/terracotta; Benin — bronze/brass.
2. They were looted during the British punitive expedition; some are now being returned.
3. Describe, analyse, interpret, judge.
4. Any two: commissions, exhibitions/sales, design, film, advertising, craft sales.'),
(6, 'Music: elements, notation, Nigerian instruments, singing and ensemble', '["6", "Music: elements, notation, Nigerian instruments, singing and ensemble", "Explain elements of music, read simple notation, identify Nigerian instruments, sing a major scale and keep a part in ensemble", "Rhythm and notation work; instrument identification; warm-ups, scale and part singing with percussion", "Notation chart, local instruments (school-owned), song sheets"]', '- **Week 6 — Music: elements, notation, Nigerian instruments, singing and ensemble:** Pitch, rhythm, tempo, dynamics, timbre, texture; staff, treble clef, note values; instrument families; voice care, major scale in sol-fa, rounds, ensemble discipline. Activities: Rhythm and notation work; instrument identification; warm-ups, scale and part singing with percussion. Resources: Notation chart, local instruments (school-owned), song sheets.', 'TOPIC: Music: elements, notation, Nigerian instruments, singing and ensemble

Meaning: Music is organised sound that expresses feeling and meaning. Its elements are the ingredients every piece of music is made from, whether a village drum ensemble or a school choir.

Elements of music:
1. Pitch is how high or low a sound is; melody is a tuneful line of pitches, and harmony is pitches sounding together pleasantly.
2. Rhythm is the pattern of long and short sounds in time; the beat is the steady pulse, and tempo is the speed of the beat (slow, moderate, fast).
3. Dynamics are loudness and softness; timbre is tone colour — why a drum, a flute and a voice sound different on the same pitch.
4. Texture is how many layers sound together — one voice alone (thin) or choir plus drums (thick).

Simple notation:
1. Music is written on a staff of five lines and four spaces; the treble clef at the beginning shows the pitch range, used for higher voices and many instruments.
2. Note values show duration: a semibreve (whole note) lasts four beats in 4/4 time, a minim two beats, a crotchet one beat and a quaver half a beat.
3. A time signature such as 4/4 means four crotchet beats in every bar; bar lines divide the music into equal bars.
4. Rests are silence with value: crotchet rest = one beat of silence. Reading notation is counting beats while following pitch up and down.

Nigerian instruments by family:
1. Membranophones sound from a stretched skin: talking drum (dundun/gangan) and bata drums. Check the sounding material, not the shape — a drum is named for its skin, not its body.
2. Idiophones sound from the body of the instrument itself: shekere (gourd with beads), agogo/ogene (metal gongs/bells), udu (clay pot), ekwe (slit log drum).
3. Aerophones sound from vibrating air: flutes and trumpets, e.g. kakaki (long royal trumpet of the north). Chordophones sound from strings: goje (one-string fiddle of the north), guitars.
4. Handle instruments with clean dry hands, never strike skins with sharp objects, wipe or wash mouth-blown instruments (flute, kakaki) and do not share them without cleaning, return instruments to storage, and treat ceremonial instruments with respect — some are not for casual play.

Singing, scales and ensemble:
1. Stand or sit upright and breathe low into the belly; warm up gently with humming and easy scales, never shout-sing, drink water, rest a hurting throat, and remember boys'' voices deepen in puberty, so sing in a comfortable range and never force high notes.
2. The major scale is sung doh–ray–me–fah–soh–lah–te–doh; sol-fa names and hand signs help singers find pitches and train tuning.
3. A round (canon) is one melody started by groups at different times so the parts overlap in harmony; in two-part singing the upper part carries the tune and the lower part harmonises.
4. Ensemble discipline: watch the leader for start, tempo, dynamics and ending, count rests silently, sing your own part, and keep percussion balanced so lyrics stay clear.

**Labelled diagram (draw and label):** Two labelled diagrams: (1) a five-line staff with treble clef, a 4/4 time signature, bar lines, and semibreve, minim, crotchet and quaver notes labelled with beat values; (2) four instrument boxes labelled MEMBRANOPHONE (talking drum), IDIOPHONE (shekere/agogo), AEROPHONE (kakaki/flute), CHORDOPHONE (goje).

| Note | Beats in 4/4 | Symbol description |
|---|---|---|
| Semibreve | 4 | Open note head, no stem |
| Minim | 2 | Open head with stem |
| Crotchet | 1 | Filled head with stem |
| Quaver | ½ | Filled head, stem and tail/beam |

Summary: Music is built from pitch, rhythm, tempo, dynamics, timbre and texture; notation records pitch and duration; Nigerian instruments group into membrane, self-sounding, air and string families; singing needs posture, breathing, warm-ups and the sol-fa major scale; ensemble success is listening, counting and balance.

Practice:
1. Define pitch, tempo and timbre.
2. In 4/4, how many crotchets equal one semibreve?
3. Classify: talking drum, shekere, kakaki, goje.
4. What does 4/4 mean?
5. Write the major scale in sol-fa and give two voice-care rules.

Answers:
1. Pitch: highness/lowness of sound. Tempo: speed of the beat. Timbre: tone colour distinguishing instruments/voices.
2. Four.
3. Membranophone; idiophone; aerophone; chordophone.
4. Four crotchet beats in every bar.
5. Doh ray me fah soh lah te doh; any two of warm up gently, never shout-sing, rest a hurting throat, drink water, sing in comfortable range.'),
(7, 'Dance: Nigerian cultural dances and choreography', '["7", "Dance: Nigerian cultural dances and choreography", "Perform basic steps of Nigerian cultural dances in formation and create a short choreographed sequence", "Dance practice in formations; group choreography", "Music/drums, open clear space, simple costume items as school policy allows"]', '- **Week 7 — Dance: Nigerian cultural dances and choreography:** Elements of dance (body, space, time, energy), cultural dances (Bata, Atilogwu, Swange, Koroso, Ekombi), formations, choreography, respect and safety. Activities: Dance practice in formations; group choreography. Resources: Music/drums, open clear space, simple costume items as school policy allows.', 'TOPIC: Dance: Nigerian cultural dances and choreography

Meaning: Dance is movement of the body in rhythm, usually to music, expressing feeling, story or celebration. Choreography is the planned creation and arrangement of dance movements.

Elements of dance:
1. Body: which parts move — steps, turns, jumps, arm and head movements, facial expression.
2. Space: level (high, middle, low), direction, pathways and formations such as lines, circles, pairs and diagonals.
3. Time: moving on the beat, fast or slow, with pauses; energy: strong or gentle, sharp or flowing movement.
4. A dancer who controls body, space, time and energy can perform any style more clearly.

Nigerian cultural dances:
1. Bata dance of the Yoruba is energetic, danced to bata drums, historically linked with Sango worship — perform its steps respectfully, without mocking sacred meanings.
2. Atilogwu of the Igbo is acrobatic and youthful, with fast footwork, spins and tumbling elements — only trained, supervised movements for JSS students.
3. Swange of the Tiv people (Benue) uses graceful, flowing movements; Koroso is a Hausa dance of the north with rhythmic steps and clapping; Ekombi of the Efik/Ibibio (Cross River/Akwa Ibom) is graceful with distinctive hand and hip movements.
4. Costumes, hairstyles and props belong to the culture; wear and handle them as directed, check for allergies to face paint, make-up or fabric, keep shared costume items clean and dry between users, and learn the occasion and meaning of each dance, not steps alone.

Choreography, formations and safety:
1. Choreography builds a beginning, development and ending: choose music, count beats (often in 8s), create steps, arrange formations and rehearse transitions.
2. Formations must let every dancer be seen and move without collision; mark spacing before dancing at full speed.
3. Warm up and stretch gently, dance on a clean dry floor in suitable footwear or bare feet as directed, remove jewellery that can catch, and stop if dizzy or in pain.
4. Follow school policy on grouping and dress; students unable to dance take roles in music, narration, costume or design.

**Labelled diagram (draw and label):** A labelled dance-floor plan viewed from above showing formations: LINE, CIRCLE, PAIRS and DIAGONAL, with arrows for pathways and spacing marks; beside it four small figures labelled HIGH, MIDDLE and LOW level, and a beat-count strip 1–8 for choreography.

| Dance | People/region | Character |
|---|---|---|
| Bata | Yoruba, south-west | Energetic, bata drums |
| Atilogwu | Igbo, south-east | Acrobatic, fast footwork |
| Swange | Tiv, Benue | Graceful, flowing |
| Koroso | Hausa, north | Rhythmic steps, clapping |
| Ekombi | Efik/Ibibio, south-south | Graceful hand/hip movement |

Summary: Dance combines body, space, time and energy; Nigerian cultural dances carry identity and meaning; choreography plans steps, counts and formations; warm-up, spacing and respect keep dancers safe.

Practice:
1. Name the four elements of dance.
2. Match Bata, Atilogwu and Swange to their peoples.
3. Why mark spacing before dancing at full speed?
4. What alternative roles exist for a student who cannot dance?

Answers:
1. Body, space, time and energy.
2. Bata — Yoruba; Atilogwu — Igbo; Swange — Tiv.
3. To prevent collisions and ensure every dancer is seen.
4. Music, narration, costume or design roles.'),
(8, 'Drama: elements, improvisation and stagecraft', '["8", "Drama: elements, improvisation and stagecraft", "Act short scripted and improvised scenes using voice, movement and simple stagecraft", "Improvisation games; rehearsed short scene performance", "Short scripts, simple props/costumes, clear performance space"]', '- **Week 8 — Drama: elements, improvisation and stagecraft:** Plot, character, dialogue, setting, theme, conflict; improvisation; voice and movement; stage areas, props, costume, audience etiquette; Nigerian theatre awareness. Activities: Improvisation games; rehearsed short scene performance. Resources: Short scripts, simple props/costumes, clear performance space.', 'TOPIC: Drama: elements, improvisation and stagecraft

Meaning: Drama is a story acted out by performers for an audience. A play is the written script; theatre is the whole art of performance — acting, stage, costume, props and audience together.

Elements of drama:
1. Plot is the sequence of events with a beginning, middle (climax — the turning point) and end; conflict is the problem or struggle that drives the plot.
2. Character is a person in the play, revealed by dialogue (what they say), actions and others'' reactions; setting is where and when the play happens.
3. Theme is the main message or lesson, e.g. honesty, greed punished, unity in diversity.
4. Dialogue must be heard and understood: speak clearly, face the audience, and pause for meaning — do not mumble into the floor.

Improvisation and acting skills:
1. Improvisation is acting without a script, inventing dialogue and action from a given situation; listen to your partner and accept their offers (''yes, and…'') to build the scene.
2. Voice skills: projection (being heard without shouting), pitch, pace, pause and clear diction; movement skills: posture, gesture, facial expression and purposeful walking.
3. Stay in character, do not laugh at mistakes, and recover by continuing the story — the audience believes what you commit to.
4. Nigerian theatre heritage includes travelling theatre pioneers such as Hubert Ogunde and playwrights such as Wole Soyinka, Nobel Prize winner in Literature; school drama continues that tradition.

Stagecraft and safety:
1. Stage areas are named from the actor''s view facing the audience: upstage (back), downstage (front), stage left and stage right; entrances and exits must be planned.
2. Props are objects actors handle; costume shows character, period and status; simple set pieces suggest setting without blocking movement.
3. Rehearse fight or fall scenes in slow motion with teacher supervision — never use real weapons, real fire or dangerous stunts; check props are safe and clean.
4. Audience etiquette: silence phones, no talking or flash photography, applaud at the end; performers bow and thank the audience.

**Labelled diagram (draw and label):** A labelled stage plan viewed from above: AUDIENCE at the bottom, DOWNSTAGE (front), UPSTAGE (back), STAGE LEFT and STAGE RIGHT marked from the actor''s view, entrances at both back corners, a prop table offstage; beside it a plot arc labelled BEGINNING → CONFLICT (RISING ACTION) → CLIMAX → END.

| Element | Meaning | Example |
|---|---|---|
| Plot | Sequence of events | A lost goat is found |
| Conflict | Problem driving the story | Two friends quarrel over money |
| Theme | Main message | Honesty is rewarded |
| Setting | Where/when | A village market, present day |
| Dialogue | Words characters speak | ''I did not take it!'' |

Summary: Drama tells a story through plot, character, dialogue, setting, theme and conflict; improvisation builds listening and invention; stagecraft and safety rules make performance clear and safe.

Practice:
1. Define plot, conflict and theme.
2. What is improvisation?
3. From whose viewpoint are stage left/right named?
4. Give two stage safety rules.

Answers:
1. Plot: sequence of events. Conflict: the problem/struggle driving it. Theme: main message/lesson.
2. Acting without a script, inventing dialogue/action from a situation.
3. The actor''s, facing the audience.
4. Any two: supervised slow-motion fights, no real weapons/fire, safe clean props, planned entrances/exits.'),
(9, 'Exhibition, portfolio and careers in the arts', '["9", "Exhibition, portfolio and careers in the arts", "Prepare a portfolio/exhibition of term work and describe art-related careers and simple craft costing", "Portfolio preparation; mock exhibition with labels", "Term artworks, labels, display boards/tables, price cards (mock)"]', '- **Week 9 — Exhibition, portfolio and careers in the arts:** Portfolio selection, mounting and labelling, exhibition etiquette, costing materials and time, careers: artist, designer, musician, actor, teacher, craft enterprise. Activities: Portfolio preparation; mock exhibition with labels. Resources: Term artworks, labels, display boards/tables, price cards (mock).', 'TOPIC: Exhibition, portfolio and careers in the arts

Meaning: A portfolio is a selected collection of an artist''s best work showing skill and progress. An exhibition is a public display of artworks for viewing, appreciation and sometimes sale.

Preparing a portfolio and exhibition:
1. Select best and varied work — drawing, painting, print, design — not everything; arrange in a logical order showing progress.
2. Mount work neatly on clean backing, label each piece with title, artist name, class, medium and a one-line idea statement.
3. Display at eye level with space between pieces, good light and no overcrowding; fragile work goes where it cannot be knocked; adults hang or mount high pieces — students do not climb on chairs or tables to reach the wall.
4. Exhibition etiquette: do not touch displayed work, move slowly, ask questions politely and give honest, kind comments.

Simple craft costing:
1. Cost of a craft item = materials used + a share of tools/transport + value of time spent; price must cover cost and leave profit, or the maker loses money.
2. Example: materials ₦800 + transport share ₦200 + time ₦500 = cost ₦1,500; selling at ₦2,000 gives ₦500 profit before other expenses.
3. Keep simple records: date, item, materials cost, selling price, profit — records prove whether an enterprise is truly making money.
4. Quality, neat finishing, honest description and polite customer care bring repeat buyers; never sell copied work as your own original.

Careers in the arts:
1. Visual arts: fine artist, graphic/textile/fashion designer, illustrator, animator, photographer, art teacher, museum/gallery worker.
2. Performing arts: musician, singer, dancer, actor, director, choreographer, sound/lighting technician, cultural officer.
3. Design and media careers grow with digital skills: video editing, social-media design and printing — school CCA is the foundation, further training builds specialisation.
4. Success needs talent plus practice, discipline, a portfolio, and business skills; qualifications such as WAEC, diploma and degree routes exist for arts careers.

**Labelled diagram (draw and label):** A labelled exhibition wall: three mounted artworks at EYE LEVEL with space between, each with a LABEL (title, artist, class, medium), a title banner above and a visitor path marked in front; beside it a costing card: MATERIALS + TRANSPORT + TIME = COST, PRICE − COST = PROFIT.

| Item | Amount in example | Meaning |
|---|---|---|
| Materials | ₦800 | Cloth, dye, thread used |
| Transport share | ₦200 | Part of fare to buy materials |
| Time value | ₦500 | Maker''s labour |
| Total cost | ₦1,500 | Break-even point |
| Selling price | ₦2,000 | Profit = ₦500 |

Summary: A portfolio selects and labels best work; exhibitions display it respectfully; costing counts materials, transport and time before pricing; arts careers span visual, performing, design and media work.

Practice:
1. What four items go on an artwork label?
2. Materials ₦1,200, transport ₦300, time ₦500. What is total cost? What profit at ₦2,800?
3. Name three arts careers and their strand.
4. Why not sell copied work as your own?

Answers:
1. Title, artist name, class and medium (plus a one-line idea statement).
2. Cost ₦2,000; profit ₦800.
3. Any three valid, e.g. textile designer (visual), actor (performing), animator (design/media).
4. It is dishonest, harms the original artist and destroys trust with buyers.'),
(10, 'Revision: exhibition and performance', '["10", "Revision: exhibition and performance", "Revise and demonstrate the term''s art, music, dance and drama learning", "Class exhibition; music, dance and drama performances; written revision", "All term artworks, instruments, scripts, labels"]', '- **Week 10 — Revision: exhibition and performance:** Revision of Weeks 1–9: elements/principles, drawing, colour, print/textile, heritage, music, dance, drama, exhibition/careers. No new topic. Activities: Class exhibition; music, dance and drama performances; written revision. Resources: All term artworks, instruments, scripts, labels.', 'TOPIC: Revision: exhibition and performance

Meaning: Revision is revisiting learnt work to fix it firmly in memory and improve performance before assessment. In CCA, revision is practical: show the work, perform the pieces and explain the ideas.

Visual arts revision:
1. Elements and principles: name them and point to them in your own artwork.
2. Drawing and painting: proportion, shading, perspective, colour mixing, tint/shade, warm/cool, composition.
3. Print and textile: motif/repeat, relief printing, adire/tie-dye/batik resist, aso-oke/akwete; heritage: Nok, Igbo-Ukwu, Ife, Benin and appreciation steps.
4. Check portfolio labels, mounting and exhibition order; be ready to explain one artwork in describe–analyse–interpret–judge order.

Performing arts revision:
1. Music: elements, staff and note values, instrument families, major scale in sol-fa, ensemble discipline.
2. Dance: body/space/time/energy, Bata/Atilogwu/Swange/Koroso/Ekombi identities, formations and choreography counts.
3. Drama: plot/conflict/theme/setting/dialogue, improvisation, stage areas and safety.
4. Rehearse entries, endings and transitions; warm up voices and bodies; respect costumes, instruments and fellow performers.

Assessment readiness:
1. Practical marks reward skill, creativity, neatness, effort and explanation — unfinished or unlabelled work loses marks it could have earned.
2. Written revision: practise definitions, labelled diagrams (colour wheel, perspective, staff, stage plan) and matching traditions to peoples/materials.
3. Bring required materials, arrive ready, follow safety rules without reminder, and support classmates'' performances with attention and applause.
4. After assessment, note one strength and one target for next term in the portfolio.

**Labelled diagram (draw and label):** A labelled revision wall chart with nine boxes, one per week (Elements, Drawing, Colour, Print/Textile, Heritage, Music, Dance, Drama, Exhibition), each box containing its key diagram thumbnail and three keywords; a tick column for ''revised'' and ''performed/shown''.

| Strand | Weeks | Show it by |
|---|---|---|
| Visual arts | 1–5 | Portfolio and exhibition |
| Music | 6 | Scale, song and ensemble |
| Dance | 7 | Cultural dance in formation |
| Drama | 8 | Short scene performance |
| Exhibition/careers | 9 | Labels, costing, career talk |

Summary: Week 10 revises Weeks 1–9 through exhibition, performance and written practice. No new topic is introduced.

Practice:
1. List the seven elements of art and four principles of design.
2. Draw and label a colour wheel showing primaries and secondaries.
3. Match: Bata, Nok, adire, shekere to dance/heritage/textile/instrument.
4. State the four appreciation steps and one stage safety rule.

Answers:
1. Elements: line, shape, form, colour, texture, space, value. Principles: any four of balance, contrast, emphasis, pattern, rhythm, unity, movement, proportion.
2. Correct wheel: red/blue/yellow primaries; orange/green/violet secondaries between correct pairs, all labelled.
3. Bata — dance (Yoruba); Nok — heritage terracotta; adire — resist-dyed textile; shekere — idiophone instrument.
4. Describe, analyse, interpret, judge; any valid safety rule.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'digital-literacy', 'Digital Literacy', 'digital-literacy', 11, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Subject name:** official BEC name at JSS is Digital Technologies, not Digital Literacy. Confirm which name the school timetable, report card and state scheme use, and align the cover before printing.\n2. **Pacing is an MOA scaffold, not a verified NERDC topic list.** Published second-term sequences for the new subject differ from one another — some lead with presentations/spreadsheets/internet, others with digital media, coding, variables, loops and game development, and older Computer Studies schemes lead with system unit, computer ethics, word processing and data processing. This source deliberately blends the strands (system → productivity → internet/safety → coding) so no BECE foundation strand is missing whichever sequence the school adopts. Re-check against the live NERDC portal and the approved state scheme before printing; do not label this sequence \"the NERDC scheme\" until seen.\n3. **Equipment assumption:** shared computers/tablets are enough; no student needs a personal phone, personal account or home internet. Every practical idea has an unplugged (paper) equivalent in the notes. Online work only under supervision, on school/demo accounts.\n4. **Software names** (e.g. word processor, spreadsheet, presentation, block-coding tools) are given generically with common examples; menu names differ between versions — the concepts transfer.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 is revision only — no new topic."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Digital literacy and the computer system', '["1", "Digital literacy and the computer system", "Meaning, hardware/software, system unit, storage", "Components and functions"]', '- **Week 1 — Digital literacy and the computer system:** Meaning and importance of digital literacy; input, processing, output and storage; system unit parts; operating system and applications; storage units.', 'TOPIC: Digital literacy and the computer system

Meaning: Digital literacy is the ability to use digital devices and software safely, correctly and responsibly to find, create and share information. A computer system is hardware (parts that can be touched) and software (programs/instructions) working together to accept data, process it and produce information.

Parts of the system:
1. **Input devices** send data in: keyboard, mouse, scanner, microphone, camera, touchscreen.
2. **Processing:** the Central Processing Unit (CPU) carries out instructions. Its Arithmetic and Logic Unit (ALU) calculates and compares; its Control Unit directs operations.
3. **Memory and storage:** RAM (main memory) holds work currently in use and loses it when power goes off. Storage devices and services — SSD, hard disk, USB flash drive, memory card and cloud storage — keep files for later use; cloud storage is an online service, not a local device.
4. **Output devices** present results: monitor/screen, printer, speakers, projector.
5. **Software:** system software (operating system such as Windows or Android) manages the device; application software does tasks — word processor, spreadsheet, browser, games.

Labelled diagram description — desktop computer system (draw and label):
1. Centre: **system unit** box containing motherboard, CPU, RAM, storage drive, power supply and cooling fan; power button and ports (USB, audio, network) on the outside.
2. Left of the system unit: **keyboard** (input) and **mouse** (input), connected by cable or wirelessly.
3. Above/behind: **monitor** (output) showing the desktop, cursor/pointer and open windows.
4. Right: **printer** (output) and **speakers** (output).
5. Arrows: input devices → system unit (data in); system unit → monitor/printer/speakers (information out); double arrow between CPU, RAM and storage inside the system unit.

Storage units:
| Unit | Size | Everyday sense |
|---|---|---|
| Bit | 0 or 1 | Smallest unit |
| Byte | 8 bits | About one character |
| Kilobyte (KB) | 1,024 bytes | A short text file |
| Megabyte (MB) | 1,024 KB | A photo or a song |
| Gigabyte (GB) | 1,024 MB | A film; phone storage is counted in GB |
| Terabyte (TB) | 1,024 GB | A large hard disk |

Worked example: A phone has 2 GB free. In megabytes that is 2 × 1,024 = **2,048 MB**. A 512 MB video therefore fits, with about 2,048 − 512 = 1,536 MB to spare.

Summary: Digital literacy means using technology safely and well. Every computer system inputs data, processes it in the CPU, stores it, and outputs information, under the control of an operating system.

Practice:
1. Define digital literacy and computer system.
2. Classify as input, output or storage: (a) scanner, (b) printer, (c) USB flash drive, (d) microphone, (e) monitor.
3. State the functions of the ALU and the Control Unit.
4. Distinguish between RAM and storage.
5. How many megabytes are in 3 GB? Show your working.

Answers:
1. Digital literacy: using digital devices/software safely, correctly and responsibly to find, create and share information. Computer system: hardware and software working together to accept, process and output data/information.
2. (a) Input; (b) output; (c) storage; (d) input; (e) output.
3. ALU calculates and makes logical comparisons; Control Unit directs and coordinates operations.
4. RAM holds work in use and is cleared when power goes off; storage keeps files permanently.
5. 3 × 1,024 = 3,072 MB.'),
(2, 'Word processing', '["2", "Word processing", "Creating, formatting, tables, saving, printing", "Document production"]', '- **Week 2 — Word processing:** Meaning and uses; creating, editing and formatting documents; lists, tables and images; saving, retrieving and print preview.', 'TOPIC: Word processing

Meaning: Word processing is creating, editing, formatting, saving and printing text documents with a computer. A word processor is the application used — for example Microsoft Word, Google Docs or LibreOffice Writer.

Creating and editing:
1. Type with correct spacing: one space after a full stop, no space before punctuation.
2. Select text before changing it; use undo to reverse mistakes instead of retyping.
3. Use find-and-replace for repeated corrections; run the spelling check, then still read the document — a spellchecker misses wrong words that are spelled correctly.
4. Save early and often, with a clear file name and in the right folder; know how to retrieve (open) the file again.

Formatting:
1. Headings for titles, larger/bold; body text in one consistent size and font.
2. Bold, italic and underline sparingly, for emphasis.
3. Alignment: left for body text, centre for titles; line spacing that is easy to read.
4. Bulleted lists for items in no particular order; numbered lists for steps or ranked items.

Tables, images and printing:
1. Tables organise information in rows and columns — a timetable, a price list, a class register extract.
2. Insert images that belong in the document; resize from a corner so the picture is not stretched; credit the source of images not made by the writer.
3. Use print preview before printing to check layout and save paper and ink.

Worked example — formatting a one-page class notice:
1. Title centred, bold, larger font: "JSS1 Science Club".
2. Body left-aligned: date, venue and what to bring, in short sentences.
3. Bulleted list for the three things to bring (order does not matter); a small table for meeting days and times.
4. File saved as `JSS1_Science_Club_Notice` in the class folder; print preview checked before one copy is printed for the notice board.

Summary: A word processor creates and formats documents with headings, lists, tables and images. Clear file names, frequent saving and print preview prevent lost work and wasted paper.

Practice:
1. Define word processing and name two word processors.
2. When is a bulleted list better than a numbered list?
3. State three formatting features and what each is used for.
4. Why is print preview used before printing?
5. A file is saved as "doc1" in an unknown folder. State two problems this causes and the better practice.

Answers:
1. Creating/editing/formatting/saving/printing text documents by computer; any two of Microsoft Word, Google Docs, LibreOffice Writer.
2. When items have no required order; numbering implies steps or rank.
3. Any three: heading (title), bold (emphasis), centre alignment (titles), bullets/numbering (lists), table (rows/columns of data).
4. To check layout, page breaks and content before using paper/ink.
5. The file is hard to find and its content is unclear; use a descriptive name in a known folder.'),
(3, 'Presentation software', '["3", "Presentation software", "Slides, layout, images, presenting", "Slide design and delivery"]', '- **Week 3 — Presentation software:** Meaning and uses; slide layouts; text and images; transitions/animations in moderation; saving and presenting.', 'TOPIC: Presentation software

Meaning: Presentation software creates slideshows — a sequence of slides combining text, images, charts and sound to support a talk. Examples include Microsoft PowerPoint, Google Slides and LibreOffice Impress.

Building slides:
1. One main idea per slide; a clear title on every slide.
2. Few words in large, readable text — slides highlight key points, the speaker explains them.
3. Images and diagrams that explain, not decoration only; credit sources.
4. Consistent colours and layout; strong contrast between text and background.
5. Transitions (how one slide changes to the next) and animations (movement of objects) used sparingly — effects must never hide the message.

Labelled diagram description — a good slide:
1. Top band: **title** in large bold text.
2. Left two-thirds: **key points** as short bullets, maximum about five.
3. Right one-third: **image or chart** supporting the points, with a caption/source line beneath.
4. Bottom corner: **slide number**; the whole slide has empty space (white space) so it does not look crowded.

Presenting:
1. Face the audience, speak clearly and slowly; do not read every word off the slides.
2. Practise timing; know the order of slides; be ready for questions.
3. Save the file in two places where possible and test it on the display device before the talk.

Summary: Presentation software supports a talk with clear, uncluttered slides — one idea each, readable text, meaningful images and restrained effects. The speaker, not the slide, carries the explanation.

Practice:
1. Define presentation software and name two examples.
2. State four features of a good slide.
3. Distinguish between a transition and an animation.
4. A slide contains 120 words in small text. State two problems and how to fix them.
5. Why should image sources be credited on slides?

Answers:
1. Software for creating slideshows of text/images/charts to support a talk; any two of PowerPoint, Google Slides, LibreOffice Impress.
2. Any four: one idea, clear title, few words/large text, explanatory image, contrast, consistency, white space.
3. Transition: how one slide changes to the next. Animation: movement/effect of an object on a slide.
4. Unreadable and the audience reads instead of listening; cut to key points in large text and explain the rest aloud.
5. Honesty and respect for the creator''s work; avoids plagiarism.'),
(4, 'Spreadsheets I', '["4", "Spreadsheets I", "Cells, data entry, formulas, functions", "Cell addresses; SUM/AVERAGE"]', '- **Week 4 — Spreadsheets I:** Workbook, worksheet, rows, columns, cells and addresses; entering text, numbers and formulas; SUM, AVERAGE, MAX, MIN.', 'TOPIC: Spreadsheets I

Meaning: A spreadsheet is an application of rows and columns used to organise data, perform calculations and draw charts. Examples include Microsoft Excel, Google Sheets and LibreOffice Calc. A workbook is the file; it contains worksheets (sheets).

Cells and addresses:
1. Columns are labelled with letters (A, B, C…), rows with numbers (1, 2, 3…).
2. A cell is where a column and row meet; its address is column letter + row number, e.g. B3.
3. Cells hold text (labels), numbers (values) or formulas. A range such as B2:B6 means cells B2, B3, B4, B5 and B6.

Formulas and functions:
1. Every formula begins with **=**, e.g. `=B2+B3` adds the contents of B2 and B3.
2. `=SUM(B2:B6)` adds a range. `=AVERAGE(B2:B6)` finds the mean. `=MAX(B2:B6)` and `=MIN(B2:B6)` find the highest and lowest values.
3. When a number in the range changes, formula results update automatically — the great advantage of a spreadsheet over a calculator.
4. Format money and percentages properly; check that numbers are stored as numbers, not text, or formulas will fail or ignore them.

Worked example — class test scores in a spreadsheet:
| | A (Name) | B (Score) |
|---|---|---|
| 1 | Name | Score |
| 2 | Ada | 72 |
| 3 | Bello | 85 |
| 4 | Chidi | 90 |
| 5 | Damilola | 64 |
| 6 | Efe | 79 |

1. `=SUM(B2:B6)` = 72 + 85 + 90 + 64 + 79 = **390**.
2. `=AVERAGE(B2:B6)` = 390 ÷ 5 = **78**.
3. `=MAX(B2:B6)` = **90**; `=MIN(B2:B6)` = **64**.

Summary: Spreadsheets store data in addressed cells and calculate with formulas beginning with =. SUM, AVERAGE, MAX and MIN summarise a range, and results recalculate when data changes.

Practice:
1. Define spreadsheet, workbook and cell.
2. What is the address of the cell in column D, row 7?
3. Write formulas to: (a) add the values in C2:C10, (b) find the average of C2:C10, (c) find the lowest value in C2:C10.
4. Scores in B2:B5 are 40, 55, 60 and 45. Find SUM and AVERAGE.
5. State two advantages of a spreadsheet over manual calculation.

Answers:
1. Spreadsheet: rows/columns application for data, calculation and charts. Workbook: the spreadsheet file. Cell: intersection of a column and a row.
2. D7.
3. (a) `=SUM(C2:C10)`; (b) `=AVERAGE(C2:C10)`; (c) `=MIN(C2:C10)`.
4. SUM = 200; AVERAGE = 50.
5. Any two: automatic recalculation, speed, accuracy, charts, easy correction/sorting.'),
(5, 'Spreadsheets II and data processing', '["5", "Spreadsheets II and data processing", "Charts, sorting; data → information cycle", "Charts; data processing stages"]', '- **Week 5 — Spreadsheets II and data processing:** Column/bar charts with titles and labels; sorting data; meaning of data and information; the data-processing cycle.', 'TOPIC: Spreadsheets II and data processing

Meaning: Data are raw facts and figures. Information is data that has been processed into a meaningful form. Data processing is converting data into information through a cycle of stages. A chart is a pictorial representation of data that makes comparison easy.

Charts from spreadsheet data:
1. Select the data (including labels), then insert a column/bar chart to compare values, a line chart to show change over time, or a pie chart to show parts of a whole.
2. Every chart needs a title, labelled axes (for bar/line charts) and readable values.
3. A chart must match its data — check figures before presenting; a wrong chart misleads faster than a wrong table.

Worked example — tuck-shop sales chart data:
| Day | Sales (₦) |
|---|---|
| Monday | 1,200 |
| Tuesday | 1,500 |
| Wednesday | 900 |
| Thursday | 1,800 |

Total sales `=SUM` = 1,200 + 1,500 + 900 + 1,800 = **₦5,400**. Drawn as a column chart titled "Tuck-shop sales by day (₦)", Thursday''s column is tallest and Wednesday''s shortest — the comparison is visible at a glance. Sorting the table by sales in descending order would order the days Thursday, Tuesday, Monday, Wednesday.

The data-processing cycle:
1. **Collection:** gathering raw data — counting, measuring, questionnaires, sensors.
2. **Input:** entering data into the computer accurately; wrong input gives wrong output (garbage in, garbage out).
3. **Processing:** calculating, sorting, classifying and summarising.
4. **Output:** presenting information — screen, printout, chart, report.
5. **Storage:** saving data/information for later use, with backup.

Labelled diagram description — data-processing cycle: five boxes in a ring with arrows in order Collection → Input → Processing → Output → Storage, and an arrow from Storage back to Processing labelled "retrieved for further use". Beneath the ring: "Data (raw) → Information (meaningful)".

Summary: Charts turn spreadsheet numbers into visible comparisons and must carry titles and labels. Data becomes information through collection, input, processing, output and storage — accuracy at input decides accuracy everywhere.

Practice:
1. Distinguish between data and information, with an example.
2. Name three chart types and what each is best for.
3. List the five stages of the data-processing cycle in order.
4. Explain "garbage in, garbage out".
5. From the worked example, which day had the lowest sales, and what was the total for the four days?

Answers:
1. Data: raw facts (scores 72, 85, 90…). Information: processed meaning (class average 78).
2. Column/bar — comparing values; line — change over time; pie — parts of a whole.
3. Collection, input, processing, output, storage.
4. Wrong data entered produces wrong results, however good the computer is.
5. Wednesday (₦900); total ₦5,400.'),
(6, 'Internet and digital communication', '["6", "Internet and digital communication", "Networks, web, email, searching, citing", "Internet concepts; email parts"]', '- **Week 6 — Internet and digital communication:** Networks and the internet; web browser, website, search engine; email parts and etiquette; evaluating and citing sources; digital footprint.', 'TOPIC: Internet and digital communication

Meaning: A network connects computers so they can share data and resources. The internet is the worldwide network of networks. The World Wide Web is the collection of websites/pages reached through the internet with a web browser. Digital communication is sending messages and files through devices and networks.

Internet basics:
1. A **website** is a collection of related web pages; each page has an address (URL). A **browser** (e.g. Chrome, Firefox, Edge) displays pages.
2. A **search engine** indexes web pages and finds them from keywords. Search with keywords, not full sentences: `Nigeria independence 1960` works better than a long question.
3. Judge reliability: who wrote it, when, and do other trusted sources agree? Government, school and encyclopaedia sites are usually stronger than anonymous posts.
4. **Plagiarism** — copying others'' work as one''s own — is dishonest. Summarise in one''s own words and cite the source (site/author and date accessed).

Email and messaging:
1. Parts of an email: recipient address, subject (short and clear), greeting, body, closing, sender''s name. Cc sends a visible copy to others who should see it; attachments are files sent with the message.
2. Check the recipient and attachment before sending; never open attachments or links from unknown senders.
3. Messaging etiquette: polite language, no messages sent in anger, no insulting or excluding others, no forwarding of hurtful or unverified content.
4. **Digital footprint:** the trail left online — posts, photos, comments. Content can be copied and kept even after deletion, so think before posting: would this be acceptable face to face, in front of a teacher?

Worked example — a correct school email:
| Part | Example |
|---|---|
| To | scienceclub@school.example |
| Subject | JSS1 Science Club — meeting on Thursday |
| Greeting | Good afternoon, Ma, |
| Body | Our club meets on Thursday at 2:00 pm in the science laboratory. Please bring your notebook. |
| Closing | Thank you. |
| Name | Adaeze O., JSS1 |

Summary: The internet connects networks worldwide; browsers display websites and search engines find them by keywords. Reliable sources are checked and cited, email is structured and polite, and every post adds to a lasting digital footprint.

Practice:
1. Distinguish between the internet and the World Wide Web.
2. Define browser, website and search engine.
3. List the parts of an email.
4. What is plagiarism, and how is it avoided in school research?
5. Explain digital footprint and give two rules that follow from it.

Answers:
1. Internet: worldwide network of connected computers/networks. Web: collection of websites/pages accessed through the internet.
2. Browser: program that displays web pages. Website: collection of related web pages. Search engine: tool that finds pages from keywords.
3. Recipient, subject, greeting, body, closing, name (Cc/attachment where used).
4. Copying others'' work as one''s own; avoided by summarising in one''s own words and citing sources.
5. The online trail of posts/photos/comments, which can be copied and kept; rules: think before posting, share no personal information, post nothing hurtful/unverified (any two).'),
(7, 'Online safety, privacy and computer ethics', '["7", "Online safety, privacy and computer ethics", "Passwords, privacy, cyberbullying, lab ethics", "Safety rules; ethics"]', '- **Week 7 — Online safety, privacy and computer ethics:** Personal information, strong passwords, privacy settings, cyberbullying response; computer-room rules and care of equipment.', 'TOPIC: Online safety, privacy and computer ethics

Meaning: Online safety means protecting oneself, one''s information and one''s devices while using the internet. Privacy is control over who sees personal information. Computer ethics are the rules of right conduct when using computers and other people''s data and work.

Protecting personal information:
1. Never share full name with address, school name with location, phone number, passwords, or personal photos with strangers online.
2. **Strong passwords** are long, mix letters, numbers and symbols, are different for important accounts, and are never shared — even with friends. Two-step verification adds a second check where an adult sets it up.
3. Use privacy settings so only known friends see a profile; log out on shared devices; ask a parent/teacher before downloading apps or joining platforms, and obey age limits.
4. Beware scams and **spam** (unwanted bulk messages): offers that sound too good, requests for money or codes, and links from unknown senders are not to be clicked, answered or forwarded.

Cyberbullying:
1. Cyberbullying is repeated hurtful behaviour through devices or messages — insults, threats, exclusion, or sharing embarrassing content.
2. Response: do not reply in anger; block the sender; report on the platform; save evidence (screenshots with dates); tell a trusted adult.
3. Bystanders support the person targeted and never forward hurtful content.

Computer-room ethics and care:
1. Clean, dry hands; no food or drink near devices; handle cables and peripherals gently; arrange chairs and equipment orderly.
2. Dust-free, ventilated, well-lit room; shut down properly; report faults instead of forcing equipment.
3. Respect others'' files and accounts: no opening, copying or deleting another person''s work; no installing software without permission.

Safety table — situation and right action:
| Situation | Right action |
|---|---|
| Stranger online asks for school name and photo | Do not reply; block/report; tell a trusted adult |
| Message says "You won a phone — send ₦2,000 to claim" | Scam: do not pay or click; delete/report; tell an adult |
| Friend asks for your password | Refuse politely; passwords are never shared |
| Hurtful edited photo of a classmate is circulating | Do not forward; support the classmate; report and tell a teacher |

Summary: Safety online rests on guarding personal information, strong unshared passwords, privacy settings, scepticism toward scams/spam, and a block-report-tell response to cyberbullying. The same respect governs the computer room: care for equipment and for other people''s work.

Practice:
1. List four items of personal information never to share with strangers online.
2. State three features of a strong password.
3. Define cyberbullying and give the four-step response.
4. What is spam? How should a suspicious prize message be handled?
5. State four computer-room rules.

Answers:
1. Any four: full name with address, school/location, phone number, password, personal photos.
2. Long; mixes letters/numbers/symbols; unique per important account; never shared (any three).
3. Repeated hurtful behaviour through devices/messages; do not reply in anger, block, report (saving evidence), tell a trusted adult.
4. Unwanted bulk messages; do not click/pay/reply — delete/report and tell an adult.
5. Any four from the computer-room list above.'),
(8, 'Coding I: algorithms and sequence', '["8", "Coding I: algorithms and sequence", "Algorithm, flowchart/pseudocode, sequence, debugging", "Algorithm meaning and steps"]', '- **Week 8 — Coding I:** Meaning of coding and algorithm; sequence; representing algorithms in words, pseudocode and flowchart symbols; bugs and debugging.', 'TOPIC: Coding I: algorithms and sequence

Meaning: Coding (programming) is writing instructions a computer can follow. An algorithm is a step-by-step plan for solving a problem, in the correct order, with a clear start and end. Sequence means instructions are carried out one after another in order.

Writing algorithms:
1. Break the problem into small steps; each step must be clear and possible — a computer does exactly what it is told, not what was meant.
2. Algorithms can be written in plain numbered steps, in **pseudocode** (structured English close to code), or as a **flowchart** (diagram of symbols joined by arrows).
3. Flowchart symbols: oval = start/end; rectangle = process/action; diamond = decision (yes/no); parallelogram = input/output; arrows show the flow.

Labelled diagram description — flowchart for making tea:
1. Oval (top): START. Arrow down to parallelogram: INPUT — water, tea bag, cup.
2. Rectangle: boil water. Arrow to rectangle: pour water on tea bag in cup.
3. Rectangle: wait one minute. Arrow to diamond: "Strong enough?" — No arrow loops back to the wait-one-minute rectangle; Yes arrow goes down.
4. Parallelogram: OUTPUT — serve tea. Arrow to oval: END.

Worked example — algorithm with sequence (drawing a square by instructions):
1. Move forward 100 steps. 2. Turn right 90°. 3. Move forward 100 steps. 4. Turn right 90°. 5. Move forward 100 steps. 6. Turn right 90°. 7. Move forward 100 steps. 8. Turn right 90°.
Followed in order, the eight instructions draw a closed square. Changing the order — for example turning before the first move — draws the same square rotated, while removing a turn breaks the shape: order is part of the program.

Bugs and debugging:
1. A **bug** is an error in a program; **debugging** is finding and fixing it.
2. Method: run the program, compare actual with expected result, test small parts, change one thing at a time, test again.
3. Clear, ordered instructions prevent most bugs.

Summary: An algorithm is an ordered step-by-step plan; sequence executes steps in order. Pseudocode and flowcharts represent algorithms before coding, and debugging fixes errors one tested change at a time.

Practice:
1. Define coding and algorithm.
2. Name four flowchart symbols and what each means.
3. Write a numbered algorithm (at least five steps) for brushing teeth.
4. In the square example, what happens if step 2 (turn right) is removed?
5. Define bug and debugging; state the debugging method in order.

Answers:
1. Coding: writing instructions a computer can follow. Algorithm: step-by-step plan to solve a problem, in order, with start and end.
2. Oval start/end; rectangle process; diamond decision; parallelogram input/output.
3. Any sensible ordered five-plus steps, e.g. take brush, apply paste, brush all sides, rinse mouth, rinse brush, put away.
4. The shape is not a square and does not close: after the first move there is no turn, so the second move continues straight before the later turns make an open irregular path.
5. Bug: error in a program. Debugging: finding/fixing it — run, compare, test parts, change one thing, retest.'),
(9, 'Coding II: variables, conditions and loops', '["9", "Coding II: variables, conditions and loops", "Variables, if-then, repeat; block coding; AI awareness", "Programming building blocks"]', '- **Week 9 — Coding II:** Variables, conditions (if-then) and loops (repeat) in block coding; simple game logic; responsible use of AI tools.', 'TOPIC: Coding II: variables, conditions and loops

Meaning: Beyond sequence, programs use three more building blocks. A variable stores a value that can change. A condition makes a choice (if-then). A loop repeats instructions. Block-coding tools (such as Scratch) let these blocks be joined visually before text coding.

Variables:
1. A variable has a name and a value, e.g. `score = 0`; the value changes as the program runs, e.g. `score = score + 10` after a correct answer.
2. Variables hold numbers, text or true/false values, and are used for scores, lives, timers and names in games.

Conditions:
1. `IF condition THEN action ELSE other action` — e.g. IF score ≥ 50 THEN say "Pass" ELSE say "Try again".
2. Conditions compare values: equal to, greater than, less than. The diamond in a flowchart is a condition.

Loops:
1. A loop repeats a block: `REPEAT 4: move, turn` draws the Week 8 square in two instructions instead of eight.
2. Loops may repeat a fixed number of times or until a condition is met, e.g. repeat until the sprite touches the wall.

Worked example — simple quiz game logic (block description):
1. Set `score = 0`. Ask question 1.
2. IF answer is correct THEN `score = score + 10` and say "Correct!" ELSE say "Try again".
3. REPEAT for questions 2 to 5.
4. IF `score ≥ 30` THEN say "Well done!" ELSE say "Keep practising". Show final score.

Responsible use of new technology and AI:
1. Artificial intelligence (AI) tools generate answers, text and images from patterns in data; they can help explain and practise, but they can be wrong or invent facts.
2. Verify important answers with books, teachers or trusted sites; never enter personal/private information into AI tools.
3. Presenting AI-generated work as one''s own without permission is dishonest; follow school rules. Balance screen time with sleep, reading, play and family.

Summary: Variables store changing values, conditions choose between actions, and loops repeat instructions — together with sequence, they build real programs, including games. New tools such as AI are used responsibly: verified, private and honest.

Practice:
1. Define variable, condition and loop.
2. Rewrite the Week 8 square instructions using a loop.
3. Write an if-then-else rule for: temperature above 30°C shows "Hot", otherwise "Cool".
4. In the quiz example, a student answers 3 of 5 questions correctly. What is the final score and message?
5. State three rules for responsible use of AI tools in schoolwork.

Answers:
1. Variable: named store for a value that can change. Condition: if-then choice based on a test. Loop: repetition of instructions.
2. REPEAT 4: move forward 100, turn right 90°.
3. IF temperature > 30 THEN say "Hot" ELSE say "Cool".
4. Score = 3 × 10 = 30; message "Well done!" (30 ≥ 30).
5. Any three: verify answers, no personal information, do not present AI work as own without permission, follow school rules, balance screen time.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9 consolidated; mixed practice", "Whole-term BECE-style foundation"]', '- **Week 10 — Revision:** No new topic. Labelling, tables, formulas, safety scenarios and algorithm practice across Weeks 1–9.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision is the organised re-study of the term''s work to fix labels, tables, formulas and safety responses before examination. No new topic is introduced this week.

Revision map:
1. **System (Week 1):** input/process/output/storage; CPU (ALU, Control Unit), RAM vs storage; storage units KB–TB.
2. **Productivity (Weeks 2–5):** word-processing formatting; slide rules; cell addresses and `=SUM/=AVERAGE/=MAX/=MIN`; chart types; data-processing cycle.
3. **Internet and safety (Weeks 6–7):** browser/website/search engine; email parts; plagiarism and citation; footprint; passwords, privacy, spam/scams, cyberbullying response; lab ethics.
4. **Coding (Weeks 8–9):** algorithm, sequence, flowchart symbols, debugging; variables, conditions, loops; responsible AI use.

Common examination traps:
1. Calling the monitor an input device, or RAM permanent storage.
2. Writing a formula without the opening **=**, or averaging a range that includes the heading text.
3. A chart without a title or axis labels; a slide crowded with small text.
4. Sharing a password with a friend, or replying to a scam/spam message.
5. Confusing condition (choice) with loop (repetition).

Summary: The term builds from the computer system, through producing documents, slides and spreadsheets, to safe internet use and the building blocks of coding. Each strand is a BECE foundation and a daily-life skill.

Practice (mixed, BECE foundation style):
1. Which is an output device? (a) keyboard (b) scanner (c) printer (d) microphone.
2. `=AVERAGE(B2:B5)` where B2:B5 are 10, 20, 30, 40 gives (a) 100 (b) 25 (c) 40 (d) 10.
3. The trail left by online activity is called (a) spam (b) digital footprint (c) browser (d) algorithm.
4. REPEAT 4: move, turn is an example of a (a) variable (b) condition (c) loop (d) bug.
5. State the block-report-tell response to cyberbullying in full.
6. Label in words: the five parts of a desktop system and one example of each.

Answers:
1. (c) printer.
2. (b) 25.
3. (b) digital footprint.
4. (c) loop.
5. Do not reply in anger; block the sender; report on the platform and save evidence; tell a trusted adult.
6. Input (keyboard), processing (CPU), memory/storage (RAM/SSD), output (monitor), software (operating system/applications) — any correct examples.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'digital-literacy' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'english-studies', 'English Studies', 'english', 1, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** Second Term progression is assumed after First Term foundations (basic sentence parts, present/past simple, short comprehension, paragraph writing). If First Term coverage differed, re-sequence Weeks 2–4 before use.\n- Topic titles, order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing; do not label this file “official NERDC” until seen.\n- Week 10 is revision only; no new topic.\n- BECE foundation: every week builds a skill later examined at BECE — reading accuracy, grammatical accuracy, summary selection, organised composition, literary response and clear spoken English.\n- Content-only: these are subject notes for coverage and study, in plain language."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Comprehension skills and vocabulary in context', '["1", "Comprehension skills and vocabulary in context", "Reading / Vocabulary"]', '### Week 1 — Comprehension skills and vocabulary in context
- Subtopics: literal, inferential and evaluative questions; main idea; supporting details; word meaning from context; synonyms, antonyms; pronoun reference; sequence words.', '**TOPIC:** Reading a passage accurately and working out word meanings from context.

#### Meaning
Comprehension is understanding what a writer says, what the writer implies, and how the parts of a passage fit together. A good reader answers from the passage, not from guesswork or outside knowledge.

#### Types of comprehension question
| Type | What it asks | Clue words |
|---|---|---|
| Literal | Information stated directly | *Who, when, where, how many* |
| Inferential | A conclusion drawn from evidence | *Why, what does this suggest, how do we know* |
| Vocabulary | Meaning of a word as used here | *As used in the passage, closest in meaning* |
| Reference | What a pronoun or phrase points to | *What does “it/they/this” refer to?* |
| Evaluative | A judgement supported by the text | *Do you agree? Give a reason from the passage* |

#### Worked example passage (original)
> When the harmattan arrived, Amina covered the seedlings with dry grass. The wind was sharp, and the soil dried quickly, but the grass kept some moisture in the ground. Her younger brother laughed at the “blanket for plants”, yet after two weeks Amina''s seedlings were the greenest on the plot.

- Literal: What did Amina use to cover the seedlings? **Dry grass.**
- Inferential: Why were her seedlings greenest? **The grass reduced moisture loss, so the plants kept growing well.**
- Vocabulary: “sharp” as used here means **biting / harsh**, not pointed.
- Reference: in “The grass covered the soil and kept some moisture in the ground”, “it” in a follow-up such as “It stayed moist” would refer to **the soil** — check sense, not distance alone.
- Sequence words (*first, next, then, after that, finally*) show the order of events; underline them to answer “what happened first/last” questions.

#### Vocabulary in context
1. Read the whole sentence, then the sentences before and after.
2. Decide the word class: noun, verb, adjective or adverb.
3. Look for clues: definition, example, contrast (*but, however, unlike*), cause (*because, so*).
4. Substitute your guess into the sentence. It must fit grammar and meaning.
5. Reject options that are true in general but wrong in this passage.

Synonyms have similar meanings (*rapid/fast*); antonyms are opposites (*rapid/slow*). A word may have several meanings: *bank* (river edge / money house), *light* (not heavy / brightness). Context decides.

#### Main idea and supporting details
The main idea is the point the whole paragraph makes. Supporting details are examples, reasons, facts or explanations that develop it. A detail is too narrow to be the main idea; a vague statement covering everything is too wide.

#### Summary points
- Answer from the passage; quote or paraphrase evidence.
- Inferential answers need a reason drawn from the text.
- Vocabulary answers must fit this context.
- Pronoun reference is settled by sense and grammar together.

#### Practice exercises
1. In the passage above, why did the brother laugh?
2. Give a synonym and an antonym for *quickly* and for *greenest* in context (antonym only where sensible).
3. “The market was **bustling**; traders called out and buyers hurried between stalls.” What does *bustling* mean?
4. State the main idea of the Amina passage in one sentence.

**Answers:** 1. He thought covering plants with grass (“a blanket for plants”) was funny. 2. *quickly* = rapidly/fast; antonym *slowly*. *greenest* = most green/healthiest-looking; no exact single antonym — *palest/driest* by contrast. 3. Busy and full of activity. 4. Covering seedlings with dry grass during harmattan protected soil moisture and helped them grow best.'),
(2, 'Parts of speech I: nouns, pronouns and adjectives', '["2", "Parts of speech I: nouns, pronouns and adjectives", "Grammar"]', '### Week 2 — Parts of speech I: nouns, pronouns and adjectives
- Subtopics: common, proper, abstract, collective and uncountable nouns; singular/plural; personal, possessive, reflexive, demonstrative and relative pronouns; adjective types and order; comparative and superlative forms.', '**TOPIC:** Naming words, words that replace nouns, and describing words.

#### Meaning
A **noun** names a person, place, thing or idea. A **pronoun** replaces a noun to avoid repetition. An **adjective** describes or limits a noun or pronoun.

#### Nouns
| Type | Meaning | Examples |
|---|---|---|
| Common | General name | teacher, city, book |
| Proper | Particular name, capital letter | Lagos, Amina, Nigeria |
| Abstract | Idea or quality, not touched | honesty, courage, freedom |
| Collective | Group as one unit | team, flock, committee |
| Countable | Can be counted | one chair, two chairs |
| Uncountable | Not counted directly | water, rice, information, advice |

Plural patterns: *book→books; box→boxes; city→cities; leaf→leaves; child→children; man→men; sheep→sheep*. Uncountable nouns take singular verbs: *The information **is** useful* (not *are*); say *a piece of advice*, *two bottles of water*.

#### Pronouns
| Type | Examples | Use |
|---|---|---|
| Personal | I, you, he, she, it, we, they; me, him, her, us, them | Subject/object |
| Possessive | mine, yours, his, hers, ours, theirs | Ownership, stands alone |
| Reflexive | myself, yourself, himself, herself, itself, ourselves, yourselves, themselves | Action returns to subject |
| Demonstrative | this, that, these, those | Pointing out |
| Relative | who, whom, whose, which, that | Joining clauses |

Worked examples: *This is **my** book; the book is **mine**.* (*my* is a possessive adjective before a noun; *mine* is a pronoun.) *She hurt **herself**.* *The girl **who** won is my sister.* Use *who* for people, *which* for things, *whose* for possession.

#### Adjectives and comparison
Adjectives answer: What kind? (*a **red** pen*), How many? (***three** pens*), Which one? (***that** pen*), Whose? (***her** pen*).
Usual order before a noun: opinion → size → age → shape → colour → origin → material → noun: *a beautiful small old round brown Nigerian wooden table* (in practice, two or three adjectives are enough).

Comparison: *tall–taller–tallest; careful–more careful–most careful; good–better–best; bad–worse–worst; far–farther/further–farthest/furthest*. Use comparative for two (*taller than*), superlative for three or more (*the tallest in the class*).

#### Summary points
- Proper nouns begin with capital letters.
- Uncountable nouns: no plural *-s*, singular verb.
- Possessive adjective (*my*) needs a noun after it; possessive pronoun (*mine*) does not.
- Comparative + *than*; superlative usually with *the*.

#### Practice exercises
1. Identify noun types: *courage, Abuja, flock, furniture*.
2. Correct: *These informations are wrong.*
3. Choose: *That bag is (her / hers).*
4. Write comparative and superlative of *happy, difficult, bad*.

**Answers:** 1. Abstract; proper; collective; uncountable. 2. *This information is wrong.* 3. *hers*. 4. *happier, happiest; more difficult, most difficult; worse, worst*.'),
(3, 'Verbs and tenses I: present and past forms', '["3", "Verbs and tenses I: present and past forms", "Grammar"]', '### Week 3 — Verbs and tenses I: present and past forms
- Subtopics: lexical and auxiliary verbs; transitive/intransitive; simple present; present continuous; simple past; past continuous; regular and irregular verbs; time expressions.', '**TOPIC:** Action/state words and how tense places them in time.

#### Meaning
A **verb** expresses action (*run, write*), state (*be, seem*) or occurrence (*happen*). **Tense** shows time. Auxiliary verbs (*be, have, do, will, can*) help the main verb form tenses and questions.

A transitive verb takes an object (*She wrote **a letter***); an intransitive verb does not (*She slept*).

#### Present forms
| Form | Pattern | Use | Example |
|---|---|---|---|
| Simple present | base / base+s (he/she/it) | Habits, facts, routines | *Water boils at 100°C. She walks daily.* |
| Present continuous | am/is/are + verb-ing | Happening now, temporary | *I am reading now.* |

Time expressions: *always, usually, every day* (simple); *now, at the moment, today* (continuous). State verbs (*know, love, believe, belong*) are not normally continuous: *I know* (not *I am knowing*).

#### Past forms
| Form | Pattern | Use | Example |
|---|---|---|---|
| Simple past | verb-ed / irregular | Finished past action | *We visited Kano yesterday.* |
| Past continuous | was/were + verb-ing | Action in progress at a past time | *At 8 p.m. we were eating.* |

Combined: *While I **was walking** home, it **started** to rain.* (Long background action + short interrupting action.)

Irregular verbs must be learnt: *go–went–gone; see–saw–seen; write–wrote–written; take–took–taken; buy–bought–bought; teach–taught–taught; run–ran–run; come–came–come*.

Spelling: *stop→stopped* (double consonant after short vowel), *study→studied*, *play→played*, *make→making* (drop silent *e*).

#### Worked examples
1. *She (go) to school every day* → **goes** (routine, third person singular +s).
2. *Listen! The baby (cry)* → **is crying** (now).
3. *They (buy) the books last week* → **bought** (finished, irregular).
4. *At midnight he (sleep)* → **was sleeping**.

#### Summary points
- He/she/it + verb-s in simple present.
- Continuous = *be* + *-ing*; check *am/is/are* or *was/were* agrees with subject.
- Past time expressions (*yesterday, last night, ago*) normally need simple past.
- Learn irregular past forms by heart; BECE tests them directly.

#### Practice exercises
1. *My father (work) in a bank.* 2. *Look! It (rain).* 3. *We (see) a film yesterday.* 4. *While she (cook), the phone rang.* 5. Past forms of *teach, run, write*.

**Answers:** 1. works. 2. is raining. 3. saw. 4. was cooking. 5. taught, ran, wrote.'),
(4, 'Tenses II, future forms and subject–verb concord', '["4", "Tenses II, future forms and subject–verb concord", "Grammar"]', '### Week 4 — Tenses II, future forms and subject–verb concord
- Subtopics: present perfect introduction; *will/shall*, *going to*, present continuous for future; concord rules — singular/plural subjects, *each/every*, collective nouns, *either…or / neither…nor*, distance between subject and verb.', '**TOPIC:** Perfect tense introduction, talking about the future, and making subject and verb agree.

#### Present perfect (introduction)
Pattern: *have/has + past participle*. Uses: experience (*I have visited Abuja*), recent action with present result (*She has lost her key* — she still has no key), action continuing to now with *since/for* (*We have lived here since 2020 / for five years*).
Do not use present perfect with finished past time: *I saw him yesterday* (not *I have seen him yesterday*).

#### Future forms
| Form | Use | Example |
|---|---|---|
| will + base | Decision now, promise, prediction | *I will help you.* |
| going to + base | Plan/intention, evidence-based prediction | *We are going to travel tomorrow. Look at the clouds — it is going to rain.* |
| Present continuous | Fixed arrangement | *She is leaving at dawn tomorrow.* |
| Simple present | Timetable | *The train leaves at 6 a.m.* |

#### Concord (subject–verb agreement)
The verb agrees with its subject in number and person, however many words come between.
1. Singular subject → singular verb: *The box of oranges **is** heavy.*
2. Plural subject → plural verb: *The oranges in the box **are** sweet.*
3. *Each, every, everyone, somebody, nobody* → singular: *Each student **has** a book.*
4. Subjects joined by *and* → plural: *Rice and beans **are** ready* (but one dish idea: *Rice and beans **is** my favourite meal* — treat as one).
5. *Either…or / neither…nor*: verb agrees with nearer subject: *Neither the teacher nor the students **were** late. Neither the students nor the teacher **was** late.*
6. Collective nouns: singular when acting as one (*The team **is** winning*), plural when members act separately (*The team **are** arguing among themselves*).
7. Uncountable nouns singular: *News **is**…; Mathematics **is** my best subject* (subject names ending in *-s* are singular).
8. *A number of* + plural verb; *the number of* + singular verb.

#### Worked examples
- *Every one of the girls **has** a uniform.* (Subject *every one*, singular.)
- *The quality of the mangoes **is** good.* (Subject *quality*, not *mangoes*.)
- *She has **written** three letters today.* (has + past participle.)

#### Summary points
- Perfect = *have/has* + past participle; no *yesterday/last week* with it.
- Choose future form by meaning: decision, plan, arrangement, timetable.
- Find the true subject first; ignore intervening phrases.

#### Practice exercises
1. *Neither Musa nor his friends (was/were) present.*
2. *The number of students (is/are) rising.*
3. *I (have seen / saw) him last night.*
4. *Watch out! You (will drop / are going to drop) the glass.* (evidence now)
5. *Each of the boys (has/have) a pen.*

**Answers:** 1. were. 2. is. 3. saw. 4. are going to drop. 5. has.'),
(5, 'Summary writing: selecting main points', '["5", "Summary writing: selecting main points", "Reading / Writing"]', '### Week 5 — Summary writing: selecting main points
- Subtopics: main point versus example/detail; topic sentences; paraphrase; one sentence per point; avoiding copying, opinion and repetition; counting points.', '**TOPIC:** Reducing a passage to its main points in your own words.

#### Meaning
A summary is a short version containing only the main points of a passage, in the writer''s own words, without examples, repetition or personal opinion.

#### Main point versus detail
| Main point | Detail/example (leave out) |
|---|---|
| Regular exercise improves health. | For example, jogging, swimming and cycling… |
| The school needs more classrooms. | Classrooms A, B and C each hold sixty pupils… |

#### Method in content terms
1. Read the passage fully; note what it is mainly about.
2. Read again paragraph by paragraph; underline the sentence carrying each main point (often first or last).
3. Cross out examples, statistics used as illustration, repetition and story detail.
4. Number the points. If the question asks for five points, give five — one sentence each.
5. Paraphrase: change vocabulary and sentence structure, keep meaning exact.
6. Join points smoothly if a paragraph summary is required; keep within any word limit.

#### Worked example
Passage (original): *Trees protect the soil. Their roots hold the earth together, so rain does not wash it away. Trees also give shade, and their leaves fall and enrich the soil. Birds and insects live in trees, and people gather fruit and firewood from them. For these reasons, cutting down all the trees around a village harms farming and daily life.*

Main points: (1) Tree roots prevent soil erosion. (2) Trees provide shade and enrich soil with fallen leaves. (3) Trees shelter animals and supply fruit and firewood. (4) Removing all trees harms farming and daily life.
Weak summary faults to avoid: copying whole sentences; adding “I think trees are beautiful” (opinion); listing every animal (detail).

#### Paraphrase practice
Original: *The principal warned students against lateness.* Paraphrase: *Students were cautioned by the principal not to come late.* Meaning kept; structure and words changed.

#### Summary points
- Points only: no examples, no opinion, no new information.
- Own words, same meaning; one sentence per point.
- Count points against the question before finishing.

#### Practice exercises
Passage: *Clean water prevents disease. When people drink dirty water, germs enter the body and cause sickness such as cholera and typhoid. Boiling water kills many germs. Storing water in covered containers stops dirt and insects from entering. Communities that protect their wells and streams therefore suffer fewer water-borne diseases.*
1. List three main points. 2. Which sentence is an example/detail?

**Answers:** 1. Any three: dirty water carries germs causing disease; boiling kills germs; covered storage keeps water clean; protecting water sources reduces disease. 2. The naming of cholera and typhoid illustrates disease (detail within point one).'),
(6, 'Composition I: narrative and descriptive writing', '["6", "Composition I: narrative and descriptive writing", "Composition"]', '### Week 6 — Composition I: narrative and descriptive writing
- Subtopics: story structure; setting, character, conflict, climax, resolution; descriptive detail through the senses; paragraphing; opening and closing lines; dialogue punctuation.', '**TOPIC:** Telling a story and painting a picture with words.

#### Narrative writing
A narrative tells events in order. Structure:
| Part | Content |
|---|---|
| Opening | Who, where, when; hook the reader |
| Development | Events build; a problem/conflict appears |
| Climax | Highest tension — the turning point |
| Resolution | Problem solved or outcome shown |
| Closing | Reflection or final effect — e.g. “We never forgot that afternoon.” |

Use past tense mainly, sequence words (*first, then, suddenly, meanwhile, finally*), and show feelings through action: *Her hands shook as she opened the envelope* is stronger than *She was nervous*.

Dialogue: new paragraph for each speaker; punctuation inside quotation marks.
> “Are you ready?” asked Musa.
> “Almost,” replied Zainab, tying her shoe.

#### Descriptive writing
Description appeals to the senses — sight, sound, smell, taste, touch. Organise spatially (near to far, left to right) or by importance. Use precise nouns and verbs and a few well-chosen adjectives; avoid piling adjectives.
Weak: *The market was nice and big and good.*
Stronger: *By seven, the market already hummed: traders stacked pyramids of tomatoes, and the smell of roasted corn drifted between the stalls.*

#### Paragraphing
One main idea per paragraph. Begin with a topic sentence, develop it, link to the next paragraph (*After that…, However…, In the end…*). A composition of about 250–350 words at JSS1 level normally has four to six paragraphs: introduction, body, conclusion.

#### Worked outline — “The Day the Rain Stopped Our Match”
1. Opening: Saturday, school field, final match, clear sky.
2. Build-up: our team leads 1–0; clouds gather.
3. Climax: heavy rain, flooded pitch, referee stops play.
4. Resolution: match replayed next week; we win.
5. Closing: lesson — patience and preparation.

#### Summary points
- Narrative: order, conflict, climax, resolution; mainly past tense.
- Descriptive: senses, organisation, precise words.
- Paragraph = one main idea; link paragraphs.

#### Practice exercises
1. Arrange in story order: climax, opening, resolution, development.
2. Rewrite with sense detail: *The classroom was quiet.*
3. Punctuate: *where is my book asked Halima*

**Answers:** 1. Opening → development → climax → resolution. 2. Example: *Only the ticking clock and the scratch of pens broke the classroom silence.* 3. *“Where is my book?” asked Halima.*'),
(7, 'Composition II: letters — informal and formal', '["7", "Composition II: letters — informal and formal", "Composition"]', '### Week 7 — Composition II: letters — informal and formal
- Subtopics: informal letter layout and tone; formal letter layout, address, date, salutation, heading, complimentary close; purpose and audience; common formal requests.', '**TOPIC:** Writing letters suited to reader and purpose.

#### Informal letter
To friends and family. Friendly tone, contractions allowed (*I''m, don''t*).
Layout: writer''s address (top right), date below it, salutation (*Dear Bola,*), body in paragraphs (opening greeting/news, main message, closing wishes), complimentary close (*Yours affectionately / Your friend*), first name.

#### Formal letter
To officials, principals, companies. Polite, full forms preferred, no slang.
Layout: writer''s address, date, receiver''s address (left), salutation (*Dear Sir/Madam,* or *Dear Mr Bello,*), heading/subject underlined or in capitals, body (purpose in first paragraph, details, polite request/closing), complimentary close (*Yours faithfully* when salutation is *Dear Sir/Madam*; *Yours sincerely* when a named person is addressed), signature, full name.

| Feature | Informal | Formal |
|---|---|---|
| Salutation | Dear Aisha, | Dear Sir/Madam, |
| Tone | Warm, personal | Polite, official |
| Contractions | Allowed | Avoid |
| Close | Your friend | Yours faithfully/sincerely |
| Heading | None | Subject heading required |

#### Worked formal opening
*Dear Sir,*
***REQUEST FOR PERMISSION TO USE THE SCHOOL HALL***
*I write to request permission for the JSS1 Drama Club to use the school hall on Friday, 12 June, from 2 p.m. to 4 p.m. for rehearsals…*
The first paragraph states purpose, who, what and when. Later paragraphs give reasons and assurances; the last thanks the reader and hopes for a favourable reply.

Common formal tasks: permission, complaint (polite, factual), application, apology, request for facilities. State facts; never threaten or insult.

#### Summary points
- Match tone and layout to the reader.
- Formal: two addresses, date, heading, correct close pairing.
- First paragraph of a formal letter states the purpose clearly.

#### Practice exercises
1. Which close pairs with *Dear Madam,*?
2. Write a subject heading for a letter asking for library books.
3. Rewrite formally: *Hey sir, I wanna use the hall.*

**Answers:** 1. *Yours faithfully.* 2. Example: *REQUEST FOR ADDITIONAL LIBRARY BOOKS.* 3. *Dear Sir, I write to request permission to use the school hall.*'),
(8, 'Literature: prose, poetry, drama and figurative language', '["8", "Literature: prose, poetry, drama and figurative language", "Literature"]', '### Week 8 — Literature: prose, poetry, drama and figurative language
- Subtopics: genres; theme, plot, character, setting; stanza, line, rhyme, rhythm; dialogue and stage directions; simile, metaphor, personification, hyperbole, alliteration, onomatopoeia, irony.', '**TOPIC:** The three main literary genres and the language of comparison and effect.

#### Genres
| Genre | Form | Key terms |
|---|---|---|
| Prose | Continuous writing: novels, short stories | Plot, character, setting, theme, narrator |
| Poetry | Lines and stanzas, compressed language | Stanza, line, rhyme, rhythm, imagery |
| Drama | Written to be acted; dialogue | Act, scene, stage directions, dialogue, monologue |

**Theme** is the central idea or message (courage, honesty, the cost of greed). **Plot** is the arranged sequence of events. **Setting** is time and place. A **character** may be main or minor; characterisation is how the writer reveals personality — through speech, action, appearance and others'' reactions.

#### Figurative language
| Device | Meaning | Example |
|---|---|---|
| Simile | Comparison with *like/as* | *Her voice was soft as silk.* |
| Metaphor | Direct comparison, one thing is another | *Time is a thief.* |
| Personification | Human qualities to non-human | *The wind whispered through the trees.* |
| Hyperbole | Deliberate exaggeration | *I have told you a million times.* |
| Alliteration | Repeated initial consonant sound | *Peter picked peppers.* |
| Onomatopoeia | Word imitates sound | *buzz, hiss, splash* |
| Irony | Meaning opposite to words/situation | *“Lovely weather,” he said, soaked by rain.* |
| Imagery | Language creating sense pictures | *golden dust in the evening light* |

#### Responding to literature
Support every comment with evidence: name the device or event, quote briefly, explain its effect. “The poet uses a simile, ‘soft as silk’, to show gentleness” earns more than “the poem is interesting”.
Rhyme scheme is labelled by line endings: *day (a) / light (b) / way (a) / night (b)* = abab.

#### Summary points
- Prose tells, poetry compresses and images, drama is acted through dialogue.
- Theme ≠ plot: theme is message, plot is events.
- Identify device + quote + effect.

#### Practice exercises
1. Identify: *The classroom was a furnace.* 2. Identify: *He ran like the wind.* 3. Give the rhyme scheme: *sun / sky / run / high*. 4. Theme or plot? “Greed destroys friendship.”

**Answers:** 1. Metaphor. 2. Simile. 3. abab. 4. Theme.'),
(9, 'Oral English: sounds, stress, intonation and listening', '["9", "Oral English: sounds, stress, intonation and listening", "Oral English"]', '### Week 9 — Oral English: sounds, stress, intonation and listening
- Subtopics: vowels and consonants; minimal pairs; word stress; sentence stress; rising and falling intonation; listening for detail, main idea and speaker attitude.', '**TOPIC:** Producing and recognising the sounds and music of spoken English.

#### Sounds
English has 44 sounds: 24 consonant sounds and 20 vowel sounds (12 pure vowels and 8 diphthongs). English has vowel and consonant sounds; spelling does not always match sound (*through, though, tough* differ). Minimal pairs differ by one sound: *ship/sheep, full/fool, bet/bat, rice/lice, thin/tin*. The pairs /θ/ (*thin*) and /ð/ (*this*), and /ʃ/ (*ship*) versus /tʃ/ (*chip*), need careful tongue/lip placement.
Silent letters: *knee, write, honest, island, listen* (silent *t* in *listen*).
Labelled diagram description (mouth side view): lips at front, teeth behind lips, tongue tip near teeth/alveolar ridge, tongue body rising toward the hard palate, soft palate at back, vocal cords in the throat — voice on (vibration felt) for /z, ð/, off for /s, θ/.

#### Word stress
Stress is extra force on one syllable: **PHO**-to-graph, pho-**TO**-gra-phy, pho-to-**GRA**-phic. Noun/verb pairs often shift: **RE**-cord (noun) / re-**CORD** (verb); **PRE**-sent (noun) / pre-**SENT** (verb).
Sentence stress falls on content words (nouns, main verbs, adjectives, adverbs), not usually on *the, of, to, a*: *She **BOUGHT** a **NEW BOOK**.*

#### Intonation
Falling tone: statements, wh-questions, commands — *She is **here**↘. Where is she↘?*
Rising tone: yes/no questions, unfinished lists, polite requests — *Are you ready↗?*
Wrong intonation can sound rude or unsure even when words are correct.

#### Listening
Listen for: main idea (what is this about?), specific detail (names, numbers, times), sequence (first/next/finally), and attitude (tone words: pleased, worried, annoyed). Numbers need care: *thirteen* (stress end) versus *thirty* (stress start).

#### Summary points
- Minimal pairs train the ear for one-sound differences.
- Stress can change meaning and word class.
- Falling = statement/wh-question; rising = yes/no question.

#### Practice exercises
1. Which pair is a minimal pair: *ship/sheep* or *ship/boat*?
2. Mark stress: *photograph* (noun), *record* (verb).
3. Rising or falling: *Did you finish?* / *I finished.*
4. Silent letter in *honest* and *knee*.

**Answers:** 1. *ship/sheep*. 2. **PHO**-to-graph; re-**CORD**. 3. Rising; falling. 4. *h*; *k*.'),
(10, 'Revision: BECE-foundation mixed practice', '["10", "Revision: BECE-foundation mixed practice", "All strands"]', '### Week 10 — Revision: BECE-foundation mixed practice
- Subtopics: mixed comprehension, grammar, summary, composition planning, literature terms and oral items from Weeks 1–9. No new topic.', '**TOPIC:** Mixed revision of Weeks 1–9. No new topic.

#### Revision map
| Strand | Weeks | Core check |
|---|---|---|
| Comprehension/vocabulary | 1 | Evidence, inference, context meaning |
| Grammar | 2–4 | Word classes, tenses, concord |
| Summary | 5 | Main points, paraphrase, count |
| Composition | 6–7 | Structure, paragraphing, letter layout |
| Literature | 8 | Genres, devices, evidence + effect |
| Oral English | 9 | Sounds, stress, intonation |

#### Mixed practice (with answers)
1. Passage: *Sule repaired bicycles under a mango tree. Customers trusted him because he charged fairly and finished work on time.* Why did customers trust Sule? **He charged fairly and finished on time.**
2. *The news (is/are) good.* **is.**
3. *She (has gone / went) to market yesterday.* **went.**
4. Comparative of *careful*: **more careful.**
5. Summary rule: give ___ sentence(s) per main point. **One.**
6. Formal close with *Dear Sir,*: **Yours faithfully.**
7. *The moon smiled down* — device: **personification.**
8. Stress in **RE**-cord shows it is a **noun**.
9. *Neither the boys nor the girl (was/were) late.* **was** (nearer subject singular).
10. Plan in five lines a narrative, “A Surprise Visitor”: opening, build-up, climax, resolution, closing — any sensible plan following Week 6 structure is correct.

#### Summary points
- Comprehension answers come from the passage.
- Grammar accuracy: tense, concord, comparison.
- Summary: points, paraphrase, count.
- Composition: structure and layout matched to task.
- Literature and oral: name, evidence, effect; stress and tone.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'history', 'History', 'history', 12, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS History curriculum in this run; re-check against the official document and the school''s approved textbook before printing.\n> 2. Early-history dates/traditions (Nok, Ife, Oyo, Benin, Hausa states, Kanem-Borno) combine archaeology and oral tradition; teach ranges/traditions as the approved textbook gives them and mark legendary material as tradition, not proven fact.\n> 3. Colonial/nationalist history must be taught factually and without ethnic/religious bias. Name actors, dates and policies accurately; avoid praising or blaming whole peoples.\n> 4. Confirm BECE syllabus emphasis in this state (some states examine History within Social Studies/Civic combinations) and adjust Week 10 practice accordingly.\n> 5. Maps are described in words only here; use the school atlas/wall map for locations."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Meaning, sources and chronology of history', '["1", "Meaning, sources and chronology of history", "Define history; classify sources; place events on a timeline", "Source sorting; timeline", "Timeline chart, artefacts/pictures"]', '- **Week 1 — Meaning/sources/chronology:** History defined; oral, written, archaeological sources; BC/AD (BCE/CE), century, timeline skills.', 'TOPIC: Meaning, sources and chronology of history

Meaning: History is the study of past human activities — what people did, how they lived, and how societies changed — using evidence. Chronology is arranging events in time order. A historian asks: what happened, when, why, and how do we know?

Sources of history:
1. Oral sources: oral tradition, folktales, praise poetry (oríkì), songs, interviews with elders. Strength: preserves memory/identity. Weakness: can change in retelling; dates may be vague.
2. Written sources: books, letters, newspapers, government records, inscriptions, travellers'' accounts. Strength: fixed wording/dates. Weakness: writer may be biased or mistaken.
3. Archaeological/material sources: artefacts, buildings, ruins, pottery, tools, bones, artworks (e.g. Nok terracottas, Benin bronzes). Strength: direct physical evidence. Weakness: needs expert interpretation; may be incomplete.
4. Linguistic sources: language similarities showing migration/contact. Visual sources: photographs, maps, drawings.
5. Primary source: from the time itself (eyewitness, original artefact). Secondary source: later account about the past (textbook). Both need checking.

Chronology skills:
1. BC = Before Christ, BCE = Before Common Era (counting backwards); AD = Anno Domini, CE = Common Era (counting forwards). Example: 500 BC is earlier than 100 BC; AD 1914 is later than AD 1800.
2. Century: 100 years. 1st century AD = AD 1–100; 20th century = 1901–2000. Nigeria''s independence (1960) was in the 20th century.
3. Timeline: a line showing events in order with dates. Always check order before explaining cause/effect.
4. Cause and effect: a cause makes something happen; an effect is the result. Historians support both with evidence, not guesswork.

| Source type | Example | One weakness |
|---|---|---|
| Oral | Elder''s account, oríkì | Changes in retelling |
| Written | Newspaper, letter | Bias/error of writer |
| Archaeological | Pottery, bronze head | Incomplete; needs interpretation |

Summary: History studies the past from oral, written and archaeological evidence. Chronology (BC/AD, centuries, timelines) puts events in order so causes and effects can be judged.

Practice:
1. Define history and chronology.
2. Classify: Benin bronze head; elder''s story; 1960 newspaper.
3. Which is earlier: 300 BC or 100 BC? AD 1807 or AD 1914?
4. In which century was 1914? 1804?
5. Primary or secondary: a JSS textbook account of amalgamation?

Answers:
1. History: study of past human activities from evidence. Chronology: arranging events in time order.
2. Archaeological/material; oral; written (primary for 1960 events).
3. 300 BC earlier; AD 1807 earlier than 1914.
4. 1914: 20th century. 1804: 19th century.
5. Secondary source.'),
(2, 'Early peoples: Nok and early settlements', '["2", "Early peoples: Nok and early settlements", "Describe Nok culture and early farming/ironworking", "Picture study; map work", "Map, picture chart"]', '- **Week 2 — Early peoples/Nok:** Stone Age to farming, iron smelting, Nok terracottas (c. 1500 BC–AD 500 in textbooks — verify range), Daima/Ife early settlements mention.', 'TOPIC: Early peoples: Nok culture and early settlements

Meaning: Long before modern Nigeria, peoples lived, farmed, made tools and art across this land. Archaeology (digging/studying remains) is our main evidence for this early period, so dates are ranges, not exact years.

From hunting to farming:
1. Early people hunted/gathered with stone tools (Stone Age), then learnt farming and keeping animals, settling in villages near water/fertile land.
2. Ironworking (smelting iron ore to make tools/weapons) spread and improved farming, hunting and warfare. Taruga is a well-known early ironworking site linked with Nok. [Verify site details in approved textbook.]
3. Settlements grew where soil, water and trade routes favoured them — river valleys (Niger/Benue), Lake Chad basin, forest and savanna edges.

Nok culture:
1. Named after the village of Nok in present Kaduna State, where terracotta (baked clay) heads/figures were found.
2. Dated in textbooks roughly c. 1500 BC–AD 500 (about 1000 BC–AD 500 in some books — teach the approved range and mark it approximate).
3. Famous for stylised terracotta sculptures — heads/figures with detailed hairstyles/ornaments — among Africa''s earliest known sculptures.
4. Nok people farmed and made pottery/stone tools; ironworking appears at Nok-area sites such as Taruga; why the culture ended is not fully known — historians say so honestly.

Other early evidence (outline):
1. Daima (Lake Chad area): early settlement/farming evidence.
2. Ife and Igbo-Ukwu: later, highly skilled art/metalwork (Igbo-Ukwu bronzes, about 9th–10th century AD in textbooks) showing advanced craft/trade before European contact. [Verify dates.]
3. Lesson: Nigerian societies had technology, art and trade long before colonial rule.

Summary: Early Nigerians moved from hunting to farming/ironworking and settled villages. Nok terracottas prove early artistic/technical skill; dates are approximate archaeological ranges.

Practice:
1. What is archaeology?
2. Where does the name Nok come from?
3. What are Nok people famous for? Name two activities.
4. Why are early dates given as ranges?
5. What does Igbo-Ukwu evidence show?

Answers:
1. Study of past peoples through excavated remains/artefacts.
2. Village of Nok in present Kaduna State where terracottas were found.
3. Terracotta sculptures; farming and ironworking (also pottery).
4. No written records; dating is by scientific/archaeological methods with margins.
5. Advanced metalwork/craft and trade before European contact.'),
(3, 'Kingdoms of the south-west/south: Ife, Oyo, Benin', '["3", "Kingdoms of the south-west/south: Ife, Oyo, Benin", "Compare origins, rulers, achievements", "Comparison table", "Map"]', '- **Week 3 — Ife, Oyo, Benin:** Oduduwa tradition, Ife art; Oyo empire/Alaafin; Benin Oba, bronzes, walls/moat.', 'TOPIC: Ife, Oyo and Benin kingdoms

Meaning: From about the 11th–12th century (Ife) and later (Benin, then Oyo empire), powerful kingdoms grew in the forest/savanna south. Ife is remembered as a spiritual/artistic centre, Oyo as a large empire, Benin as a wealthy kingdom famous for bronze art. Origin stories below are traditions — teach them as tradition.

Ile-Ife:
1. Tradition: Oduduwa founded Ife and his descendants founded other Yoruba kingdoms; Ife is regarded as the cradle/source of Yoruba civilisation.
2. Ruler: Ooni of Ife. Ife art — naturalistic bronze/terracotta heads (e.g. Ori Olokun tradition) — shows great skill. [Teach artwork names as in approved text.]
3. Ife was a centre of religion, art and trade, influencing neighbouring Yoruba towns.

Oyo Empire:
1. Founded by Oranmiyan tradition (son/grandson of Oduduwa in traditions); capital Oyo-Ile, later New Oyo (Ago-Oyo).
2. Ruler: Alaafin, checked by the Oyo Mesi council (headed by Bashorun) and Ogboni society — a system limiting absolute power.
3. Strength from cavalry, trade (including Atlantic trade later) and tribute from vassal towns; declined in late 18th–19th century through internal disputes, Fulani pressure and revolts (outline).

Benin Kingdom:
1. Edo kingdom in present Edo State; ruler: Oba. Early Ogiso rulers, then Oba dynasty; Oba Ewuare the Great (15th century) expanded/organised Benin City with wide streets; the great walls/moat were built up over many reigns.
2. Famous Benin bronzes/brass plaques and ivory carving recorded court life/history.
3. Traded with Portuguese from late 15th century (pepper, ivory, later slaves — then restrictions); Benin was conquered by Britain in 1897 and bronzes looted — many are now being returned. [Teach factually.]

| Kingdom | Ruler | Famous for |
|---|---|---|
| Ife | Ooni | Oduduwa tradition; naturalistic art |
| Oyo | Alaafin (+ Oyo Mesi) | Empire, cavalry, checks on power |
| Benin | Oba | Bronzes, walls/moat, Ewuare |

Summary: Ife (Ooni, art/origin tradition), Oyo (Alaafin checked by Oyo Mesi, large empire) and Benin (Oba, bronzes/walls) show organised government, art and trade before colonial rule.

Practice:
1. Who founded Ife in tradition?
2. How was the Alaafin''s power checked?
3. Name two achievements associated with Oba Ewuare/Benin.
4. What happened to Benin in 1897?
5. Why mark origin stories as tradition?

Answers:
1. Oduduwa.
2. By Oyo Mesi council (Bashorun) and Ogboni; Alaafin could be rejected/required to abdicate in extreme cases as taught.
3. Expansion/organisation of Benin City, walls/moat (also bronze art/court organisation). Accept two correct.
4. Conquered by British forces; bronzes looted.
5. They are oral traditions without contemporary written proof; respected, but not proven fact in every detail.'),
(4, 'Northern states: Hausa states, Kanem-Borno, Sokoto', '["4", "Northern states: Hausa states, Kanem-Borno, Sokoto", "Describe trade, Islam, Sokoto Caliphate outline", "Map work; timeline", "Map"]', '- **Week 4 — Hausa/Kanem-Borno/Sokoto:** Hausa city-states, Bayajidda tradition; Kanem-Borno/Lake Chad trade; Usman dan Fodio jihad and Sokoto Caliphate (1804–1808 outline).', 'TOPIC: Hausa states, Kanem-Borno, Sokoto Caliphate

Meaning: In the savanna north, city-states and empires grew on trade routes. Hausa states traded across the Sahara; Kanem-Borno controlled Lake Chad trade; in the 19th century the Sokoto Caliphate united much of the north under Islamic government.

Hausa states:
1. City-states including Kano, Katsina, Zazzau (Zaria), Gobir, Daura, Rano, Biram — the Hausa Bakwai (seven) in tradition.
2. Bayajidda tradition explains Hausa origins/Queen Amina of Zazzau (c. 1576–1610 in the Kano Chronicle) is remembered as a warrior queen who expanded Zaria; conquest details in tradition may be embellished.
3. Kano/Katsina were major trading/manufacturing centres: leather, cloth, metalwork, kola, grain, salt/gold via Sahara routes.
4. Islam spread through trade/scholars from about 14th century in Hausaland (outline).

Kanem-Borno:
1. Empire around Lake Chad (present Borno/Chad area), ruled by Mai (king); later capital Birnin Ngazargamu, then Kukawa.
2. Wealth from trans-Saharan trade, agriculture, fishing and tribute; strong cavalry/army.
3. Islam adopted early at court (about 11th century in textbooks); scholars and trade linked Borno to North Africa/Middle East. [Verify dates.]

Sokoto Caliphate:
1. Shehu Usman dan Fodio, a Fulani Islamic scholar in Gobir, called for reform of Islam/government; jihad began 1804; Sokoto founded 1809 as capital. [Verify founding date in approved text — commonly 1809.]
2. His son Muhammad Bello and brother Abdullahi dan Fodio helped govern/expand; emirates (Kano, Zaria, Bauchi, Ilorin etc.) owed allegiance to Sokoto.
3. Government: Sultan, emirs, Islamic law (sharia courts), taxation, scholarship in Arabic/Hausa/Fulfulde.
4. It lasted until British conquest (Sokoto taken 1903).

Summary: Hausa city-states and Kanem-Borno grew rich on Saharan trade; the Sokoto Caliphate (from 1804 jihad) united much of the north under Sultan/emirs until 1903.

Practice:
1. Name four Hausa states.
2. What goods made Kano/Katsina rich? Name three.
3. Where was Kanem-Borno, and who ruled it?
4. Who led the Sokoto jihad, and when did it begin?
5. When did British forces take Sokoto?

Answers:
1. Any four: Kano, Katsina, Zazzau, Gobir, Daura, Rano, Biram.
2. Example: leather, cloth, metalwork/kola/salt. Accept three correct.
3. Around Lake Chad; ruled by the Mai.
4. Shehu Usman dan Fodio; 1804.
5. 1903.'),
(5, 'External contacts: trans-Saharan trade; Islam & Christianity', '["5", "External contacts: trans-Saharan trade; Islam & Christianity", "Explain trade routes/goods and religions'' entry", "Route tracing", "Map"]', '- **Week 5 — External contacts:** Trans-Saharan routes/goods; Islam via trade/scholars; Christianity via Portuguese/coast and later missions (outline).', 'TOPIC: External contacts: trans-Saharan trade; Islam and Christianity

Meaning: Nigeria''s peoples were never isolated. Caravans crossed the Sahara linking the savanna to North Africa; ships later linked the coast to Europe. Religions, goods, ideas and technologies travelled along these routes.

Trans-Saharan trade:
1. Routes: Kano/Katsina and Borno northward across desert oases to Tripoli, Tunis, Morocco and Egypt. Camels made desert crossing possible.
2. Goods from the south: gold, kola nuts, leather, cloth, ivory, slaves (in earlier centuries). Goods from the north: salt, horses, books, beads, metalware, textiles.
3. Effects: wealthy trading cities, spread of Islam/Arabic learning, new crops/technology, but also slave raiding/warfare for captives.

Spread of Islam:
1. Entered through traders/scholars across Sahara into Borno/Hausaland, then spread by preaching, scholarship, intermarriage and later jihad/reform movements.
2. Centres of learning: Kano, Katsina, Borno, Sokoto — Qur''anic schools, Arabic manuscripts, Islamic law.
3. Islam influenced dress, architecture, calendar, names and government in the north, and spread peacefully in much of Yorubaland through trade/migration too.

Entry of Christianity (outline):
1. Portuguese reached Benin coast late 15th century; early mission attempts in Benin/Warri had limited lasting effect at that time.
2. From 19th century, European/African missionaries (e.g. Church Missionary Society, Wesleyan/Methodist, Roman Catholic) established churches/schools in the south — Badagry/Abeokuta/Lagos/Calabar and Niger missions. Samuel Ajayi Crowther, a Yoruba former slave, became first African Anglican bishop (1864).
3. Mission schools spread Western education/literacy, which later helped nationalism; missions also sometimes clashed with local customs. Teach balanced effects.

Summary: Saharan caravans brought salt/books/Islam and took gold/kola/leather; Atlantic contact brought Christianity/mission schools mainly to the south. Both changed trade, learning and society.

Practice:
1. Name two trans-Saharan routes'' southern cities.
2. List three goods each way across the Sahara.
3. How did Islam mainly spread in the north? Name two ways.
4. Who was Samuel Ajayi Crowther?
5. Give one positive and one negative effect of mission schools/contact.

Answers:
1. Kano/Katsina and Borno (Ngazargamu/Kukawa). Accept correct cities.
2. South→north: gold, kola, leather (etc.). North→south: salt, horses, books (etc.).
3. Trade/scholars, preaching/schooling (also intermarriage/reform). Accept two.
4. Yoruba former slave turned missionary; first African Anglican bishop (1864).
5. Positive: literacy/Western education. Negative: clash with/suppression of some local customs. Accept balanced answers.'),
(6, 'European contact, slave trade and abolition', '["6", "European contact, slave trade and abolition", "Explain causes/effects; abolition efforts", "Cause-effect chart", "Map, chart"]', '- **Week 6 — Slave trade/abolition:** Atlantic slave trade causes/effects; abolition 1807 (British Act), Lagos 1851/1861 link, legitimate trade.', 'TOPIC: European contact, slave trade, abolition

Meaning: From the late 15th century Europeans traded on the coast. Demand for labour on American plantations turned trade into the trans-Atlantic slave trade, which caused immense suffering and loss. Abolition ended the legal trade in the 19th century, but colonial conquest followed.

Atlantic slave trade:
1. Europeans (Portuguese first, later British, French, Dutch etc.) bought captives from African middlemen/rulers at coastal ports (Badagry, Lagos, Bonny, Calabar, Benin river ports) in exchange for guns, cloth, alcohol, beads, metal goods.
2. Captives were marched to coast, held in barracoons, shipped across the Atlantic in terrible conditions (Middle Passage); many died. Survivors were enslaved on plantations in the Americas/Caribbean.
3. Causes: European plantation demand; profit for traders/middlemen; wars/raids supplying captives. Responsibility was shared in a system driven by European demand — teach factually without excusing any side.

Effects on Nigeria/Africa:
1. Loss of millions of young/strong people; families/communities broken.
2. Increased warfare/raiding, insecurity, depopulation of some areas.
3. Some coastal states/rulers grew rich/powerful; inland production/trade distorted toward supplying captives.
4. African culture survived in the Americas (music, food, religion, language influences) despite enslavement.

Abolition and legitimate trade:
1. Campaigners (including formerly enslaved Africans like Olaudah Equiano, an Igbo writer) and changing economics/morality led Britain to abolish its slave trade in 1807; British navy patrolled against slave ships.
2. "Legitimate trade" in palm oil/produce replaced slaves as main export in Niger Delta/Lagos area.
3. Britain bombarded/annexed Lagos (1851 intervention; annexed 1861) claiming anti-slavery/trade protection — a step toward colonial rule.

Summary: Atlantic slave trade shipped millions into American slavery with devastating effects. British abolition (1807) and palm-oil trade followed, but British power on the coast grew toward colonisation.

Practice:
1. Name three coastal slave ports.
2. What goods were exchanged for captives? Name three.
3. Give three effects of the slave trade on Nigeria.
4. Who was Olaudah Equiano?
5. When did Britain abolish its slave trade, and annex Lagos?

Answers:
1. Any three: Badagry, Lagos, Bonny, Calabar, Benin ports.
2. Guns, cloth, alcohol/beads/metal goods. Accept three.
3. Any three from notes.
4. Igbo formerly enslaved writer/abolition campaigner.
5. Slave Trade Act 1807; Lagos annexed 1861 (intervention 1851).'),
(7, 'Colonial conquest and amalgamation (1914)', '["7", "Colonial conquest and amalgamation (1914)", "Explain conquest methods; 1914 amalgamation", "Timeline", "Map"]', '- **Week 7 — Conquest/amalgamation:** Royal Niger Company, conquest of Lagos/Benin/North outline; Lugard; amalgamation 1 Jan 1914.', 'TOPIC: Colonial conquest and amalgamation

Meaning: In the late 19th century European powers scrambled for Africa. Britain conquered Nigerian peoples by treaty, trade pressure and force, creating Northern and Southern Protectorates, then amalgamated (joined) them in 1914 into Nigeria.

Scramble and conquest:
1. Berlin Conference (1884–85): European powers set rules for claiming African territory; Britain claimed the Niger coast/interior.
2. Royal Niger Company (chartered 1886, led by George Goldie) traded/governed along Niger/Benue; its charter was revoked 1899 and Britain took direct control.
3. Conquest examples: Lagos annexed 1861; Benin conquered 1897; Ijebu 1892; northern emirates defeated 1900–1903 (Sokoto 1903); Aro/Igbo resistance in south-east took years. Peoples resisted — conquest was not peaceful acceptance.
4. By 1906 Britain held the Colony and Protectorate of Southern Nigeria (including Lagos) and the Northern Protectorate.

Amalgamation:
1. Sir Frederick Lugard, Governor of both protectorates, joined Northern and Southern Nigeria on 1 January 1914; he became first Governor-General of Nigeria.
2. Reasons given: administrative convenience, southern revenue supporting northern administration, unified railway/customs/trade.
3. Nigeria''s name is credited to Flora Shaw (later Lady Lugard), from "Niger area." [Teach as commonly credited.]
4. Amalgamation joined peoples with different histories/languages/systems under one colonial government without their consent — a fact with long-term effects.

| Date | Event |
|---|---|
| 1861 | Lagos annexed |
| 1884–85 | Berlin Conference |
| 1897 | Benin conquered |
| 1903 | Sokoto taken |
| 1 Jan 1914 | Amalgamation; Lugard Governor-General |

Summary: Britain conquered Nigeria in stages despite resistance, then Lugard amalgamated North and South on 1 January 1914 for colonial administrative/financial reasons.

Practice:
1. What was the Berlin Conference?
2. What was the Royal Niger Company?
3. Give two examples of resistance/conquest with dates.
4. When was amalgamation, and who carried it out?
5. Give two reasons for amalgamation.

Answers:
1. 1884–85 European meeting setting rules for claiming African territory.
2. British chartered company trading/governing on Niger/Benue (1886–1899).
3. Example: Benin 1897; Sokoto 1903 (accept Lagos 1861, Ijebu 1892).
4. 1 January 1914; Sir Frederick Lugard.
5. Administrative convenience; southern revenue for north/unified trade-railway-customs. Accept two.'),
(8, 'Colonial administration: indirect rule', '["8", "Colonial administration: indirect rule", "Describe indirect rule; effects on Nigerians", "Discussion; table", "Chart"]', '- **Week 8 — Indirect rule:** Lugard''s system via emirs/chiefs; Warrant Chiefs in east; taxation, forced labour, education/health effects — balanced.', 'TOPIC: Colonial administration: indirect rule

Meaning: Indirect rule was Lugard''s system of governing through existing African rulers/chiefs under British supervision. It worked differently in north, west and east because pre-colonial political systems differed.

How indirect rule worked:
1. North: emirs/sultan kept courts, tax collection and local administration under British Residents; Islamic law continued in many matters. Lugard considered it successful because emirate government was centralised.
2. West: obas/chiefs used similarly, but educated elites and existing councils sometimes clashed with British-backed chiefs.
3. East/South-South: many Igbo/Ibibio communities had no single kings (acephalous/decentralised, governed by councils/age grades). Britain created Warrant Chiefs, who often lacked legitimacy and abused power.
4. Taxation: direct tax introduced/extended; women''s protest against taxation/census — Aba Women''s War/Riot 1929 in south-east — showed resistance. [Use approved textbook term.]
5. Colonial economy: Nigeria exported raw materials (palm oil/kernels, cocoa, groundnuts, tin, coal) and imported manufactured goods; railways/ports built mainly to move exports. Forced labour was used for some public works.

Effects — balanced judgement:
1. Negative: loss of independence, taxation burden, forced labour, chiefs'' abuse, raw-material economy, limited political rights, education/health mainly for colonial needs.
2. Changes introduced: unified administration, railways/roads/ports, Western schools/hospitals (limited), English as common official language, cash-crop income for some farmers.
3. Historians judge: development served colonial interests first; Nigerians adapted, resisted and later demanded self-government.

Summary: Indirect rule governed through emirs/chiefs — smoother in the centralised north, abusive where Warrant Chiefs were imposed. Taxation/export economy burdened Nigerians and fuelled resistance.

Practice:
1. Define indirect rule.
2. Why did it work more smoothly in the north?
3. Who were Warrant Chiefs, and what was the problem?
4. What happened in 1929 in the south-east?
5. Name three colonial exports.

Answers:
1. Governing through African rulers/chiefs under British supervision.
2. Centralised emirate system with emirs/courts/tax already existed.
3. British-appointed chiefs in decentralised communities; lacked legitimacy, often abused power.
4. Aba Women''s War/protests against taxation/census and Warrant Chiefs.
5. Any three: palm oil/kernels, cocoa, groundnuts, tin, coal.'),
(9, 'Nationalism and road to independence (1960)', '["9", "Nationalism and road to independence (1960)", "Name nationalists/parties; constitutions outline", "Timeline; matching", "Chart"]', '- **Week 9 — Nationalism/independence:** Herbert Macaulay, Nnamdi Azikiwe, Obafemi Awolowo, Ahmadu Bello; NCNC/AG/NPC; constitutions 1946/1951/1954/1957–58 conferences; 1 Oct 1960.', 'TOPIC: Nationalism and independence foundations

Meaning: Nationalism is love of one''s country expressed as demand for self-government/freedom from colonial rule. Nigerian nationalists used newspapers, parties, unions and constitutional conferences to win independence on 1 October 1960.

Early nationalists and parties:
1. Herbert Macaulay: Lagos journalist/politician, founded Nigerian National Democratic Party (NNDP, 1923), called father of Nigerian nationalism.
2. Nnamdi Azikiwe: journalist (West African Pilot), led National Council of Nigeria and the Cameroons (NCNC, founded 1944).
3. Obafemi Awolowo: led Action Group (AG, 1951), strong in Western Region; free primary education in west (1955).
4. Sir Ahmadu Bello: Sardauna of Sokoto, led Northern People''s Congress (NPC, 1951, growing from the 1949 Jam''iyyar Mutanen Arewa), Premier of Northern Region. Abubakar Tafawa Balewa became first Prime Minister in 1957 and was Prime Minister at independence.
5. Women, workers, students and farmers also organised — e.g. Funmilayo Ransome-Kuti (women''s rights/anti-tax campaigns), trade unions and general strike 1945. [Outline.]

Constitutional road:
1. Clifford Constitution 1922: first elections to Legislative Council (Lagos/Calabar) — limited.
2. Richards Constitution 1946: regional assemblies; Nigerians criticised lack of consultation.
3. Macpherson Constitution 1951: wider elections, central/regional governments.
4. Lyttleton Constitution 1954: federal system with regions (North, West, East) — foundation of Nigerian federalism.
5. London constitutional conferences of 1957 and 1958 agreed the independence date (Lagos conference was 1954); Eastern/Western Regions self-governing 1957, Northern 1959.
6. 1 October 1960: Nigeria independent; Sir James Robertson was Governor-General, succeeded in November 1960 by Dr Nnamdi Azikiwe as first Nigerian Governor-General; Sir Abubakar Tafawa Balewa was Prime Minister; Nigeria became republic 1 October 1963.

| Leader | Party/role |
|---|---|
| Herbert Macaulay | NNDP (1923) |
| Nnamdi Azikiwe | NCNC; first Nigerian Governor-General, Nov 1960 |
| Obafemi Awolowo | Action Group; Western Premier |
| Ahmadu Bello | NPC; Northern Premier |
| Tafawa Balewa | First Prime Minister |

Summary: Nationalists from Macaulay to Azikiwe, Awolowo, Bello and Balewa, through parties/press/conferences, won federal self-government and independence on 1 October 1960.

Practice:
1. Define nationalism.
2. Match leader to party: Awolowo, Azikiwe, Bello.
3. Which constitution introduced federalism, and when?
4. When did Nigeria gain independence? Who were Governor-General and Prime Minister?
5. Name one non-party group that contributed to nationalism.

Answers:
1. Demand/love of country expressed as self-government/freedom from colonial rule.
2. Awolowo—AG; Azikiwe—NCNC; Bello—NPC.
3. Lyttleton Constitution, 1954.
4. 1 October 1960; Robertson (Governor-General, succeeded by Azikiwe in Nov 1960), Balewa (Prime Minister).
5. Women (e.g. Ransome-Kuti movement), trade unions, students, farmers. Accept one.'),
(10, 'Revision and BECE skills', '["10", "Revision and BECE skills", "Answer source/essay/objective items", "Mixed practice", "Past-style items"]', '- **Week 10 — Revision/BECE:** No new topic; source questions, timelines, objective/essay practice.', 'TOPIC: Revision and BECE skills

Meaning: Revision prepares for examination. BECE-style History items test knowledge (dates/names), chronology, source interpretation and short explanation (cause/effect, comparison). No new topic this week.

Revision topics:
1. Sources/chronology: oral/written/archaeological; BC/AD; centuries; timelines.
2. Early Nigeria: Nok, Ife/Oyo/Benin, Hausa/Kanem-Borno/Sokoto — rulers, achievements, traditions marked as tradition.
3. Contacts: trans-Saharan trade, Islam, Christianity; slave trade/abolition (1807, Lagos 1861).
4. Colonial: conquest, amalgamation 1914 (Lugard), indirect rule/Warrant Chiefs, Aba 1929.
5. Nationalism: Macaulay, Azikiwe, Awolowo, Bello, Balewa; constitutions; independence 1 Oct 1960, republic 1963.

Answering skills:
1. Objective: eliminate wrong options; watch dates/names exactly (1914 ≠ 1960).
2. Source question: quote/use the source, say what it shows, note bias/limits.
3. Short essay: point + evidence/example + link. Example: "Indirect rule caused resentment in the east because Warrant Chiefs lacked legitimacy and abused tax powers."
4. Timeline: order first, then explain. Never explain effect before cause.

Summary: The term traced Nigeria from Nok/kingdoms through trade, slave trade, colonisation and nationalism to independence in 1960, using sources and chronology throughout.

Practice (mixed/BECE-style):
1. Amalgamation took place in: A. 1861 B. 1903 C. 1914 D. 1960
2. The Alaafin was checked by: A. Oyo Mesi B. Warrant Chiefs C. NPC D. Royal Niger Company
3. Arrange: independence, amalgamation, abolition of British slave trade, Sokoto jihad.
4. Give two effects of indirect rule in the east.
5. Source skill: a colonial officer writes "natives welcomed our rule." Give one reason to treat this cautiously.

Answers:
1. C — 1914.
2. A — Oyo Mesi.
3. Sokoto jihad 1804 → abolition 1807 → amalgamation 1914 → independence 1960.
4. Example: illegitimate Warrant Chiefs/abuse; tax resentment/protests (Aba 1929). Accept two correct.
5. Author is colonial officer with interest/bias; resistance evidence contradicts "welcomed." Accept reasoned answer.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'intermediate-science', 'Intermediate Science', 'science', 8, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** Second Term progression is assumed after First Term foundations (what science is, simple observation, living/non-living, basic materials). If First Term coverage differed, re-sequence Weeks 1 and 4 before use.\n- Subject naming follows the current BEC usage “Intermediate Science” for JSS; some school documents may still say Basic Science/Technology — management to confirm the label used on report cards.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing.\n- Practical work described here is content knowledge; any live practical must follow the school laboratory safety rules and supervision arrangements. No experiment in this file requires hazardous chemicals.\n- Week 10 is revision only; no new topic.\n- BECE foundation: definitions, labelled diagrams described in words, simple calculations with units, and safe practical method.\n- Reproduction (puberty, reproductive system) and force/friction are assumed to fall in another term; confirm placement against the approved scheme.\n- Content-only subject notes in plain language."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Measurement, SI units and laboratory safety', '["1", "Measurement, SI units and laboratory safety", "Measurement / Practical"]', '### Week 1 — Measurement, SI units and laboratory safety
- Subtopics: length, mass, time, temperature, volume; SI units and prefixes; measuring instruments; reading scales; density introduction; laboratory rules, hazard symbols, safe handling and first response.', '**TOPIC:** Measuring quantities correctly and working safely in science.

#### Meaning
Measurement compares a quantity with a standard unit. The SI (International System) units are used worldwide so results can be shared and checked.

| Quantity | SI unit | Symbol | Instrument |
|---|---|---|---|
| Length | metre | m | Metre rule, tape measure |
| Mass | kilogram | kg | Beam/electronic balance |
| Time | second | s | Stopwatch, clock |
| Temperature | kelvin (SI); °C used in school (°C = K − 273) | K (°C) | Thermometer |
| Volume | cubic metre; litre in school | m³ (L) | Measuring cylinder |
| Electric current | ampere | A | Ammeter |

Prefixes: kilo- = 1,000 (1 km = 1,000 m); centi- = 1/100 (100 cm = 1 m); milli- = 1/1,000 (1,000 mm = 1 m; 1,000 mL = 1 L).
Reading scales: eye level with the mark to avoid parallax error; for a measuring cylinder read the bottom of the meniscus (curved liquid surface). Repeat readings and average where suitable.
**Labelled diagram description (measuring cylinder):** Tall transparent cylinder with scale markings up the side, liquid inside, curved meniscus at the surface, eye drawn level with the bottom of the curve.

#### Density (introduction)
Density = mass ÷ volume. **Worked example:** A stone has mass 240 g and volume 80 cm³. Density = 240 ÷ 80 = **3 g/cm³**. Water has density 1 g/cm³; objects less dense than water float, denser objects sink (for solid objects of uniform material).

#### Laboratory safety
Rules: follow instructions exactly; wear eye protection when heating or using chemicals; tie back hair and loose clothing; never taste chemicals; never point a heated test tube at anyone; wash hands after practical work; report breakages and spills at once; know the positions of the first-aid box, fire extinguisher and exits.
Hazard symbols (described): flame = flammable; skull and crossbones = toxic; exclamation mark = irritant/harmful; corrosion symbol (liquid dripping on skin/metal) = corrosive; exploding symbol = explosive.
Safe heating: use a Bunsen burner or spirit lamp on a heatproof mat, clamp or hold with tongs, heat gently and move the tube so liquid does not boil over. Burns: cool under running water and seek adult/first-aid help.

#### Summary points
- Every measurement needs a number and a unit.
- SI units: m, kg, s, K, A; prefixes scale by 1,000.
- Eye level, bottom of meniscus; repeat and average.
- Safety rules and hazard symbols come before any practical.

#### Practice exercises
1. Convert 2.5 km to metres; 450 cm to metres. 2. Mass 150 g, volume 50 cm³: density? 3. Name the instrument for temperature and for current. 4. What does a flame hazard symbol mean?

**Answers:** 1. 2,500 m; 4.5 m. 2. 3 g/cm³. 3. Thermometer; ammeter. 4. Flammable — catches fire easily.'),
(2, 'Matter: states, particles and changes of state', '["2", "Matter: states, particles and changes of state", "Matter"]', '### Week 2 — Matter: states, particles and changes of state
- Subtopics: solids, liquids, gases; particle theory; melting, freezing, evaporation, condensation, sublimation; expansion; diffusion; physical versus chemical change.', '**TOPIC:** Solids, liquids, gases and the particle theory of matter.

#### Meaning
**Matter** is anything that has mass and occupies space. All matter is made of tiny particles too small to see directly.

| Property | Solid | Liquid | Gas |
|---|---|---|---|
| Shape | Fixed | Takes container shape | Fills container |
| Volume | Fixed | Fixed | Expands to fill |
| Particle arrangement | Close, regular | Close, irregular | Far apart, random |
| Particle movement | Vibrate in place | Move/slide past each other | Move fast in all directions |
| Compressibility | Negligible (extremely difficult) | Very slight (difficult) | Easy |

**Labelled diagram description (particles):** Three boxes. Solid box: circles in neat rows touching. Liquid box: circles close but jumbled, near the bottom. Gas box: few circles spread through the whole box with motion arrows.

#### Changes of state
Melting (solid→liquid), freezing (liquid→solid), evaporation/boiling (liquid→gas), condensation (gas→liquid), sublimation (solid→gas directly, e.g. iodine, dry ice, camphor/naphthalene balls slowly).
Water: ice melts at 0°C; water boils at 100°C at standard pressure. Heating gives particles more energy; cooling removes energy.
**Diffusion** is spreading of particles from high to low concentration: perfume scent spreading across a room; a drop of ink colouring water. Diffusion is faster in gases and at higher temperature.
**Expansion:** most materials expand when heated and contract when cooled — gaps in bridges and railway lines allow for this; a thermometer works by liquid expansion.

#### Physical versus chemical change
Physical change: no new substance (melting ice, dissolving salt, tearing paper) — often reversible. Chemical change: new substance formed (burning wood, rusting iron, cooking egg, souring milk) — signs include gas bubbles, colour change, temperature change, precipitate; usually hard to reverse.

#### Summary points
- Particle arrangement and movement explain state properties.
- Heating/cooling drives changes of state.
- Diffusion proves particles move.
- Chemical change makes new substances; physical change does not.

#### Practice exercises
1. Name the change: steam on a cold mirror becomes water. 2. Why does scent spread faster in a warm room? 3. Physical or chemical: iron rusting; ice melting. 4. Which state is easily compressed, and why?

**Answers:** 1. Condensation. 2. Particles have more energy and move faster. 3. Chemical; physical. 4. Gas — particles are far apart with space between them.'),
(3, 'Mixtures and separation techniques', '["3", "Mixtures and separation techniques", "Matter"]', '### Week 3 — Mixtures and separation techniques
- Subtopics: pure substances and mixtures; solutions, solute, solvent, solubility; filtration, evaporation, crystallisation, distillation, chromatography, sieving, magnetic separation, decanting; choosing a method.', '**TOPIC:** Separating mixtures by using differences in properties.

#### Meaning
A **pure substance** contains one kind of particle (pure water, oxygen). A **mixture** contains two or more substances not chemically joined (air, soil, salt water). In a **solution**, a **solute** dissolves in a **solvent**: salt (solute) in water (solvent) gives salt solution. A solution that can dissolve no more solute at that temperature is **saturated**. **Solubility** of most solids increases with temperature.

#### Methods table
| Method | Separates | Property used | Example |
|---|---|---|---|
| Sieving | Different particle sizes | Size | Sand from gravel |
| Filtration | Insoluble solid from liquid | Particle size | Sand from water |
| Decanting | Liquid poured off settled solid | Density/settling | Clear water from mud |
| Evaporation | Dissolved solid from solution | Solvent boils away | Salt from salt water |
| Crystallisation | Pure crystals from solution | Solubility on cooling | Copper sulfate crystals |
| Simple distillation | Liquid from solution/mixture | Boiling point | Pure water from salt water |
| Chromatography | Coloured substances | Different movement in solvent | Ink dyes |
| Magnetic separation | Magnetic from non-magnetic | Magnetism | Iron filings from sand |

**Labelled diagram description (filtration):** Funnel lined with filter paper in a conical flask; mixture poured in; solid residue stays on paper; clear filtrate collects below.
**Labelled diagram description (distillation):** Flask of solution heated, vapour passes into a slanted condenser tube cooled by water, condensed liquid drips into a receiving flask.

#### Choosing a method — worked examples
1. Iron filings + sand: **magnet** (iron is magnetic, sand is not).
2. Salt + sand + water: add water, salt dissolves; **filter** off sand; **evaporate** filtrate to recover salt.
3. Pure water from sea water: **distillation** (water boils, salt stays).
4. Dyes in black ink: **chromatography**.

#### Summary points
- Match method to the property that differs.
- Filtration cannot separate dissolved solids.
- Evaporation recovers solute; distillation recovers solvent.

#### Practice exercises
1. Separate muddy water for clear water (not pure). 2. Recover sugar from sugar solution. 3. Separate oil floating on water (name the funnel type if known). 4. Solute and solvent in tea with dissolved sugar?

**Answers:** 1. Filtration (or settling then decanting, then filtration). 2. Evaporation/crystallisation. 3. Separating funnel (liquids do not mix, different densities). 4. Sugar is solute; water (tea) is solvent.'),
(4, 'Living things: classification, cells and organisation', '["4", "Living things: classification, cells and organisation", "Living things"]', '### Week 4 — Living things: classification, cells and organisation
- Subtopics: characteristics of living things (MRS GREN); classification keys; plant and animal cells; cell parts and functions; tissues, organs, systems, organism.', '**TOPIC:** What makes things alive, grouping organisms, and cells.

#### Characteristics of living things — MRS GREN
**M**ovement, **R**espiration (releasing energy from food), **S**ensitivity (responding to stimuli), **G**rowth, **R**eproduction, **E**xcretion (removing waste), **N**utrition (taking in food/energy). A car moves and uses fuel but does not grow, reproduce or excrete — it is not alive.

#### Classification
Organisms are grouped by shared features: plants/animals; vertebrates (with backbone — fish, amphibians, reptiles, birds, mammals) and invertebrates (without backbone — insects, worms, snails). A **dichotomous key** uses paired choices (“Has wings / No wings”) to identify an organism step by step.

#### Cells
The **cell** is the basic unit of life. Most cells are seen only with a microscope.
**Labelled diagram description (animal cell):** Roughly round cell; outer cell membrane; jelly-like cytoplasm inside; round nucleus near centre.
**Labelled diagram description (plant cell):** Rectangular cell; thick cell wall outside the membrane; cytoplasm; nucleus; large central vacuole; green chloroplasts scattered in cytoplasm.

| Part | Function | Plant / Animal |
|---|---|---|
| Cell membrane | Controls entry/exit | Both |
| Cytoplasm | Where most reactions happen | Both |
| Nucleus | Controls cell; contains hereditary material | Both |
| Cell wall | Support and shape (cellulose) | Plant only |
| Chloroplast | Photosynthesis (chlorophyll) | Plant only |
| Large vacuole | Stores cell sap; keeps firmness | Plant (small/absent in animal) |
| Mitochondrion | Respiration, energy release | Both |

#### Levels of organisation
Cell → tissue (similar cells together, e.g. muscle tissue) → organ (heart, leaf) → organ system (circulatory system) → organism.

#### Summary points
- MRS GREN lists life characteristics; all must be present.
- Plant cells have wall, chloroplasts, large vacuole; animal cells do not.
- Organisation rises cell → tissue → organ → system → organism.

#### Practice exercises
1. Which MRS GREN feature is shown by a plant bending toward light? 2. Name two parts found in plant cells but not animal cells. 3. Put in order: organ, cell, organism, tissue, system. 4. Vertebrate or invertebrate: frog; spider; eagle?

**Answers:** 1. Sensitivity (response to stimulus). 2. Cell wall and chloroplast (also large vacuole). 3. Cell → tissue → organ → system → organism. 4. Vertebrate; invertebrate; vertebrate.'),
(5, 'Nutrition in plants and animals; food chains and ecosystems', '["5", "Nutrition in plants and animals; food chains and ecosystems", "Living things"]', '### Week 5 — Nutrition in plants and animals; food chains and ecosystems
- Subtopics: photosynthesis; leaf structure; balanced diet and food groups; herbivores, carnivores, omnivores; food chains/webs; producers, consumers, decomposers; habitats.', '**TOPIC:** How plants make food, animal diets, and feeding relationships.

#### Photosynthesis
Green plants make glucose using sunlight, carbon dioxide and water, releasing oxygen:
**carbon dioxide + water —(sunlight, chlorophyll)→ glucose + oxygen.**
Leaf adaptations: broad flat surface to catch light; thin for short diffusion distance; chlorophyll in chloroplasts; stomata (tiny pores, mostly underside) for gas exchange; veins transport water and food.
Factors affecting rate: light intensity, carbon dioxide concentration, temperature. Test for starch in a leaf uses iodine solution turning blue-black (leaf first boiled in water, then in alcohol to remove chlorophyll — alcohol is flammable, heated in a water bath only; content knowledge, supervised practical only).

#### Animal nutrition and balanced diet
Herbivores eat plants (goat, grasshopper); carnivores eat animals (lion, hawk); omnivores eat both (human, chicken).
Balanced diet food groups: carbohydrates (energy — yam, rice, maize); proteins (growth/repair — beans, egg, fish, meat); fats/oils (energy store — groundnut oil); vitamins and minerals (health/protection — fruits, vegetables); water; fibre/roughage (digestion).

#### Food chains and ecosystems
A **food chain** shows energy flow: producer → primary consumer → secondary consumer.
Example: grass → grasshopper → frog → snake → hawk. Arrows point to the eater (“is eaten by”). **Producers** (green plants) make food; **consumers** eat others; **decomposers** (bacteria, fungi) break down dead matter and recycle nutrients. A **food web** is linked food chains. An **ecosystem** is living organisms plus their physical environment (habitat) interacting. Removing one species affects others that depend on it.

#### Summary points
- Photosynthesis needs light, chlorophyll, CO₂, water; produces glucose and oxygen.
- Balanced diet contains all food groups in right proportions.
- Arrows in food chains show energy flow to the eater.

#### Practice exercises
1. Write the photosynthesis word equation. 2. In grass → goat → human, name producer and consumers. 3. Which food group mainly builds body tissue? 4. What do decomposers do?

**Answers:** 1. Carbon dioxide + water → glucose + oxygen (sunlight/chlorophyll). 2. Grass producer; goat primary consumer; human secondary consumer. 3. Proteins. 4. Break down dead organisms/waste, recycling nutrients to soil.'),
(6, 'Human body systems and health', '["6", "Human body systems and health", "Living things"]', '### Week 6 — Human body systems and health
- Subtopics: digestive system; respiratory system; circulatory system and heart; skeletal/muscular support; hygiene, disease prevention, balanced lifestyle.', '**TOPIC:** Digestion, breathing, circulation, support, and staying healthy.

#### Digestive system
Food path: mouth → oesophagus (gullet) → stomach → small intestine → large intestine → anus.
Mouth: teeth cut/grind; saliva begins starch digestion. Stomach: acid and enzymes churn food. Small intestine: digestion completed; digested food absorbed into blood through villi (tiny finger-like folds increasing surface area). Large intestine: water absorbed. Undigested waste leaves as faeces.
**Labelled diagram description:** Head with mouth at top, tube down the neck to a J-shaped stomach, coiled small intestine in the abdomen, wider large intestine framing the coils.

#### Respiratory system
Air path: nose → trachea (windpipe) → bronchi → bronchioles → alveoli (tiny air sacs in the lungs). In alveoli, oxygen passes into blood and carbon dioxide passes out (gas exchange, by diffusion). Breathing: diaphragm and rib muscles change chest volume. Inhaled air has more oxygen; exhaled air has more carbon dioxide and water vapour.

#### Circulatory system
Heart pumps blood through arteries (away from heart, thick walls, high pressure), veins (toward heart, valves prevent backflow) and capillaries (thin walls, exchange with cells). Blood carries oxygen, digested food, hormones and waste; white blood cells fight disease; platelets help clotting. Pulse rate rises with exercise because muscles need more oxygen and food.
**Labelled diagram description (heart, simplified):** Four chambers — two upper atria, two lower ventricles; thick muscular wall; valves between chambers; large vessels entering and leaving at the top.

#### Support, movement and health
Skeleton supports, protects organs (skull–brain, ribs–heart/lungs) and, with muscles at joints, enables movement. Health: balanced diet, clean water, exercise, rest/sleep, personal hygiene (handwashing, bathing, oral care), clean environment, immunisation, avoiding smoking/alcohol/drugs. Disease spreads through contaminated water/food, air droplets, vectors (mosquito–malaria) and contact; prevention breaks the chain — clean water, sanitation, mosquito nets, covering coughs, washing hands.

#### Summary points
- Digestion breaks food down; absorption happens mainly in the small intestine.
- Gas exchange happens in alveoli by diffusion.
- Arteries away, veins toward the heart.
- Hygiene, clean water, immunisation and vector control prevent disease.

#### Practice exercises
1. Where is digested food absorbed? 2. Name the air sacs for gas exchange. 3. Which vessels carry blood away from the heart? 4. Give two ways to prevent malaria.

**Answers:** 1. Small intestine (villi). 2. Alveoli. 3. Arteries. 4. Sleep under treated mosquito nets; drain stagnant water/clear breeding sites (also screens, repellents).'),
(7, 'Energy: forms, transfers, heat, light and sound', '["7", "Energy: forms, transfers, heat, light and sound", "Energy"]', '### Week 7 — Energy: forms, transfers, heat, light and sound
- Subtopics: forms of energy; energy transfers and conservation; conduction, convection, radiation; light travel, reflection, shadows; sound production, vibration, pitch and loudness; speed calculation.', '**TOPIC:** Energy forms and how heat, light and sound travel.

#### Meaning
**Energy** is the ability to do work or cause change, measured in joules (J). Forms: kinetic (movement), potential (stored — gravitational, elastic, chemical), heat/thermal, light, sound, electrical, nuclear.
Energy is **conserved**: it is transferred/transformed, not created or destroyed. Example chain: chemical energy in food → kinetic energy in muscles + heat. A torch: chemical (battery) → electrical → light + heat. Some energy is always “wasted” as heat spread to surroundings.

#### Heat transfer
| Method | How | Example |
|---|---|---|
| Conduction | Through solids, particle to particle | Metal spoon heating in hot soup |
| Convection | In fluids, hot rises, cold sinks (currents) | Water heating in a pot; sea breeze |
| Radiation | Waves, no medium needed | Sun warming the Earth; heat from fire |

Metals are good conductors; wood, plastic, air are insulators. Dark dull surfaces absorb/radiate heat faster than shiny light surfaces. Vacuum flask limits all three transfers.

#### Light
Light travels in straight lines at about 300,000 km/s in vacuum. Opaque objects block light and form shadows; transparent materials let light through; translucent scatter it. Reflection: light bounces off surfaces — angle of incidence = angle of reflection. A plane mirror forms an upright, laterally inverted, virtual image, same size as object, as far behind the mirror as the object is in front.
**Labelled diagram description (reflection):** Horizontal mirror line, dashed normal perpendicular at point of incidence, incoming ray slanting down to the point, reflected ray slanting up at equal angle on the other side of the normal.

#### Sound
Sound is produced by vibrations and needs a medium (solid, liquid or gas); it cannot travel through vacuum. Speed in air about 340 m/s. **Pitch** depends on frequency (faster vibration = higher pitch); **loudness** depends on amplitude (bigger vibration = louder).
**Worked example (speed):** A runner covers 100 m in 20 s. Speed = distance ÷ time = 100 ÷ 20 = **5 m/s**.

#### Summary points
- Energy transforms; total energy is conserved.
- Conduction solids, convection fluids, radiation no medium.
- Light straight lines; incidence angle = reflection angle.
- Sound needs a medium; pitch = frequency, loudness = amplitude.

#### Practice exercises
1. Energy chain for a falling stone. 2. Why is a metal spoon handle hot in soup? 3. Can sound travel through vacuum? Why? 4. Speed: 240 m in 40 s.

**Answers:** 1. Gravitational potential → kinetic (+ heat/sound on landing). 2. Conduction through metal. 3. No — no particles/medium to vibrate. 4. 6 m/s.'),
(8, 'Electricity, circuits and magnets', '["8", "Electricity, circuits and magnets", "Energy"]', '### Week 8 — Electricity, circuits and magnets
- Subtopics: circuit components and symbols; series and parallel circuits; current, voltage, resistance (V = IR); conductors/insulators; electrical safety; magnets, poles, magnetic fields, electromagnets.', '**TOPIC:** Simple circuits, electrical quantities, safety, and magnetism.

#### Meaning and components
Electric current is flow of charge, measured in amperes (A) with an ammeter in series. Voltage (potential difference) is the push, in volts (V), measured with a voltmeter in parallel. Resistance opposes current, in ohms (Ω).
Circuit symbols (described): cell = short thick line and long thin line pair; battery = pairs of cells; lamp = circle with cross; switch = gap with slanted line; resistor = rectangle (or zigzag); ammeter = circle A; voltmeter = circle V; wire = straight line.
**Labelled diagram description (series circuit):** Rectangular loop: battery on one side, switch on top, lamp on the other side, ammeter in the loop; one path for current.

#### Series and parallel
| Feature | Series | Parallel |
|---|---|---|
| Paths | One | Two or more branches |
| Current | Same everywhere | Splits between branches |
| If one lamp fails | All go out | Others stay on |
| Use | Simple torch | House wiring |

#### Ohm''s law (introduction)
V = I × R. **Worked example 1:** Current 3 A through resistance 4 Ω: V = 3 × 4 = **12 V**. **Example 2:** A 12 V battery across 6 Ω: I = V ÷ R = 12 ÷ 6 = **2 A**.
Conductors allow current (copper, aluminium, iron, salt water); insulators resist it (plastic, rubber, wood, glass, dry air). Electrical safety: insulated wires, no water near sockets, correct fuses, never overload sockets, switch off before repairs, keep mains electricity to qualified adults.

#### Magnets
Magnets attract iron, steel, nickel, cobalt (magnetic materials). Like poles repel; unlike poles attract. A freely suspended magnet points north–south. Magnetic field lines go from north pole to south pole outside the magnet; field is strongest at poles.
**Labelled diagram description (bar magnet field):** Horizontal bar labelled N left, S right; curved lines looping from N around to S, closest together at the ends.
An **electromagnet** is a coil of wire around an iron core; it is magnetic only when current flows, and stronger with more turns, more current, or a soft-iron core. Uses: electric bell, scrap-yard crane, loudspeaker, relay.

#### Summary points
- Ammeter in series; voltmeter in parallel.
- Series one path; parallel branches keep working independently.
- V = IR; state units V, A, Ω.
- Like poles repel, unlike attract; electromagnets switch on/off with current.

#### Practice exercises
1. V when I = 2 A, R = 5 Ω. 2. I when V = 9 V, R = 3 Ω. 3. Conductor or insulator: copper; rubber. 4. What happens when north pole meets north pole?

**Answers:** 1. 10 V. 2. 3 A. 3. Conductor; insulator. 4. They repel.'),
(9, 'Earth and environment: soil, water cycle, weather and pollution', '["9", "Earth and environment: soil, water cycle, weather and pollution", "Earth / Environment"]', '### Week 9 — Earth and environment: soil, water cycle, weather and pollution
- Subtopics: soil types and components; water cycle; weather instruments and elements; air/water/land pollution, causes, effects, control; conservation.', '**TOPIC:** Soil, the water cycle, weather, pollution and conservation.

#### Soil
Soil forms from weathered rock plus humus (decayed organic matter). Components: mineral particles, humus, water, air, living organisms.
| Soil type | Particles | Properties |
|---|---|---|
| Sandy | Large | Drains fast, low water/nutrient holding |
| Clay | Very fine | Holds water, sticky, drains slowly, cracks when dry |
| Loam | Mixture + humus | Best for farming: drains and holds water/nutrients |

Soil supports plants (anchorage, water, minerals). Erosion by water/wind removes topsoil; control by planting cover crops/trees, terracing, mulching, avoiding overgrazing and bush burning.

#### Water cycle
**Labelled diagram description:** Sun over sea and land; arrows rising labelled evaporation (and transpiration from trees); cloud labelled condensation; rain arrows labelled precipitation; streams and groundwater arrows returning water to the sea (collection/runoff).
Evaporation (liquid→vapour, driven by sun) → condensation (vapour→cloud droplets) → precipitation (rain/snow) → collection in rivers, lakes, groundwater → cycle repeats. Transpiration is water loss from plant leaves.

#### Weather
Weather is the day-to-day condition of the atmosphere; climate is the long-term pattern. Elements and instruments: temperature (thermometer), rainfall (rain gauge), wind speed (anemometer), wind direction (wind vane), air pressure (barometer), humidity (hygrometer). A rain gauge is read in millimetres.

#### Pollution and conservation
Pollution is harmful contamination of air, water or land.
- Air: smoke, vehicle exhaust, burning waste → breathing problems, acid rain.
- Water: sewage, oil, chemicals, plastic → disease, death of aquatic life.
- Land: refuse dumping, plastic, chemicals → disease vectors, poor soil.
Control: proper waste disposal and recycling, treating sewage/effluent, clean energy, tree planting, laws and public education, reduce–reuse–recycle. Conservation protects resources for the future: afforestation, wildlife protection, careful water use, renewable energy (solar, wind, hydro).

#### Summary points
- Loam is best for farming; humus improves soil.
- Water cycle: evaporation → condensation → precipitation → collection.
- Weather = short term; climate = long term; know instrument names.
- Pollution control starts with waste, water and burning habits.

#### Practice exercises
1. Best soil for farming and why. 2. Name the water-cycle stage forming clouds. 3. Instrument for rainfall; for wind speed. 4. Two effects of water pollution.

**Answers:** 1. Loam — holds water/nutrients yet drains. 2. Condensation. 3. Rain gauge; anemometer. 4. Any two: water-borne disease, death of fish/aquatic life, unsafe drinking water, foul smell.'),
(10, 'Revision: BECE-foundation mixed practice', '["10", "Revision: BECE-foundation mixed practice", "All strands"]', '### Week 10 — Revision: BECE-foundation mixed practice
- Subtopics: mixed definitions, diagram labels, calculations and practical-safety items from Weeks 1–9. No new topic.', '**TOPIC:** Mixed revision of Weeks 1–9. No new topic.

#### Revision map
| Area | Weeks | Core check |
|---|---|---|
| Measurement/safety | 1 | SI units, instruments, hazard symbols |
| Matter/mixtures | 2–3 | Particles, states, separation choice |
| Living things | 4–6 | MRS GREN, cells, food chains, body systems |
| Energy/electricity | 7–8 | Transfers, V = IR, circuits, magnets |
| Earth/environment | 9 | Soil, water cycle, weather, pollution |

#### Mixed practice (with answers)
1. SI unit of mass: **kilogram (kg)**.
2. Density of mass 90 g, volume 30 cm³: **3 g/cm³**.
3. Change gas→liquid: **condensation**.
4. Separate iron filings from sand: **magnet**.
5. Two plant-only cell parts: **cell wall, chloroplast** (large vacuole also accepted).
6. Photosynthesis products: **glucose and oxygen**.
7. Food chain arrow points to the **eater/consumer**.
8. Gas exchange sacs: **alveoli**.
9. Heat transfer in fluids: **convection**.
10. V = IR with I = 4 A, R = 3 Ω: **12 V**.
11. Like magnetic poles **repel**.
12. Cloud formation stage: **condensation**.

#### Summary points
- Definitions exact, units stated, diagrams labelled.
- Practical safety and correct instrument choice are examinable content.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'intermediate-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 9, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS Islamic Studies curriculum in this run; re-check against the official document and the school''s approved textbook before printing.\n> 2. Qur''an quotations are given by reference and short meaning (paraphrase), not as a substitute for the mushaf. Verify every Arabic word, transliteration and surah/verse reference with a qualified Islamic Studies/Arabic teacher before printing. Memorisation must be checked from the mushaf.\n> 3. Hadith are summarised by theme with source named (e.g. Bukhari/Muslim); verify exact wording/grading in the approved textbook — do not present a paraphrase as the Prophet''s exact words.\n> 4. Fiqh details (wudu/salah) follow the widely taught basics; where schools of fiqh differ in detail, teach the school community''s practice and note that valid differences exist. Do not declare other valid practice wrong.\n> 5. Arabic transliteration here is a reading aid only; correct pronunciation (makhraj) must be taught orally by the teacher.\n> 6. Confirm which surahs the school requires for memorisation this term and whether Arabic script writing is examined."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Al-Qur''an: guidance; Surah Al-Ikhlas & Al-Falaq', '["1", "Al-Qur''an: guidance; Surah Al-Ikhlas & Al-Falaq", "State what the Qur''an is; recite/explain two short surahs", "Recitation; meaning discussion", "Mushaf, surah chart"]', '- **Week 1 — Al-Qur''an:** Revelation to Prophet Muhammad ﷺ via Jibril; final book; Surah Al-Ikhlas (112) and Al-Falaq (113) meaning/memorisation. Activities: recitation, discussion.', 'TOPIC: Al-Qur''an: guidance; Surah Al-Ikhlas (112) and Al-Falaq (113)

Meaning: Al-Qur''an is the word of Allah revealed to Prophet Muhammad ﷺ through Angel Jibril (Gabriel), over about 23 years, in Arabic. It is the final revealed book and the Muslim''s main source of guidance for belief, worship and character. A surah is a chapter; an ayah is a verse. There are 114 surahs.

Facts about the Qur''an:
1. First revealed in Cave Hira near Makkah; the first word revealed was "Iqra" — Read/Recite/Recite (Surah Al-''Alaq 96:1).
2. Revealed in Makkah and Madinah; Makki and Madani surahs are both part of the one Qur''an.
3. Preserved in the mushaf (written copy) and in memorisation (hifz). Handle the mushaf with respect and clean hands.
4. Muslims recite it in salah, especially Surah Al-Fatihah in every rak''ah.
5. Tajwid is the set of rules for correct Qur''an recitation (sounds, lengths, assimilation); the teacher models it orally.

Surah Al-Ikhlas (112) — sincerity / oneness of Allah:
1. Meaning in brief: Allah is One; Allah is Eternal, the One all depend on; He neither begets nor is begotten; nothing is like Him. (Paraphrase of 112:1–4 — verify from mushaf/approved translation.)
2. Transliteration aid: Qul huwallahu ahad. Allahus-samad. Lam yalid wa lam yulad. Wa lam yakul-lahu kufuwan ahad. [Recitation aid only — yakul- is assimilation of yakun lahu; verify with teacher/mushaf.]
3. Lesson: Tawhid — worship Allah alone; He has no partner, child or equal.

Surah Al-Falaq (113) — seeking refuge:
1. Meaning in brief: Seek refuge with the Lord of the daybreak from the evil of what He created, the darkness when it settles, those who blow on knots, and the envier when he envies. (Paraphrase of 113:1–5.)
2. Transliteration aid: Qul a''udhu bi rabbil-falaq… [Full text from mushaf; teacher to complete and check.]
3. Lesson: Allah alone protects; a Muslim seeks His refuge from harm and envy, and does not envy others.

| Item | Fact |
|---|---|
| Revealed to | Prophet Muhammad ﷺ |
| Through | Angel Jibril |
| Language | Arabic |
| Surahs | 114 |
| Al-Ikhlas | Surah 112 — Allah is One |
| Al-Falaq | Surah 113 — seeking refuge |

Summary: The Qur''an is Allah''s final guidance revealed to Prophet Muhammad ﷺ through Jibril. Al-Ikhlas teaches Allah''s oneness; Al-Falaq teaches seeking Allah''s protection.

Practice:
1. To whom was the Qur''an revealed, and through whom?
2. What was the first word revealed, and what does it mean?
3. State the main lesson of Surah Al-Ikhlas.
4. From what does Surah Al-Falaq teach us to seek refuge? Name two.
5. How should a mushaf be handled?

Answers:
1. Prophet Muhammad ﷺ, through Angel Jibril.
2. "Iqra" — Read/Recite (Al-''Alaq 96:1).
3. Tawhid: Allah is One, Eternal, with no partner/child/equal; worship Him alone.
4. Any two: evil of created things, darkness, blowing on knots (sorcery), the envier''s envy.
5. With respect and clean hands; kept in a clean, high place.'),
(2, 'Hadith: intention and cleanliness', '["2", "Hadith: intention and cleanliness", "Explain two hadith themes and apply them", "Discussion; examples", "Hadith chart"]', '- **Week 2 — Hadith:** Meaning of hadith/Sunnah; intention (niyyah); cleanliness. Activities: discussion, application examples.', 'TOPIC: Hadith: intention (niyyah) and cleanliness (taharah)

Meaning: Hadith are reports of what Prophet Muhammad ﷺ said, did or approved. His example as a whole is the Sunnah. Hadith explain and show how to apply the Qur''an. A paraphrase must never be presented as his exact words.

Hadith 1 — Intention:
1. Theme: "Actions are but by intentions, and every person shall have only that which he intended." (Well-known hadith reported in Bukhari and Muslim — verify exact wording in approved textbook.)
2. Niyyah is the intention in the heart before an action; it is not required to be spoken aloud.
3. Example: Two students help a classmate — one for Allah''s sake, one to be praised. The action looks the same; the reward differs by intention.
4. Lesson: Begin good actions with a sincere intention for Allah; avoid showing off (riya).

Hadith 2 — Cleanliness:
1. Theme: "Purification (at-tuhur) is half of faith…" (Reported in Muslim — verify wording/context in approved textbook.)
2. Cleanliness covers body, clothes, place of prayer, home/school environment and heart (free of envy/hatred).
3. Examples: wudu before salah, washing hands, keeping the classroom and toilet clean, removing harm from the path.
4. Lesson: A Muslim is clean inside and outside; cleanliness is worship, not only habit.

How to use a hadith:
1. Learn its theme and source; check exact wording in the approved book.
2. Ask: what action does it teach me today?
3. Practise one small step daily; character grows by habit.

Summary: Hadith/Sunnah show the Prophet''s ﷺ example. Intention gives actions their value; purity is half of faith, covering body, place and heart.

Practice:
1. Define hadith and Sunnah.
2. Where is niyyah made?
3. Give an example of showing off (riya) to avoid.
4. Name three areas cleanliness covers.
5. Why must a paraphrase not be quoted as exact words?

Answers:
1. Hadith: reports of the Prophet''s ﷺ words/actions/approvals; Sunnah: his example as a whole.
2. In the heart, before the action.
3. Example: praying/giving only so people praise you. Accept sensible examples.
4. Any three: body, clothes, prayer place, environment, heart.
5. Because exact wording must be verified; a paraphrase may change meaning.'),
(3, 'Seerah I: birth and early life of the Prophet ﷺ', '["3", "Seerah I: birth and early life of the Prophet ﷺ", "Retell early life in order", "Timeline work", "Timeline chart"]', '- **Week 3 — Seerah I:** Year of the Elephant context, birth, Halimah, parents/grandfather/uncle, honesty (Al-Amin), marriage to Khadijah (RA). Activities: timeline.', 'TOPIC: Seerah I: birth and early life

Meaning: Seerah is the biography/life story of Prophet Muhammad ﷺ. Studying it teaches his character and how Islam began. Dates below follow the commonly taught outline; verify details in the approved textbook.

Early life in order:
1. Born in Makkah in the Year of the Elephant (about 570 CE), into the tribe of Quraysh, clan of Banu Hashim. His father Abdullah died before his birth; his mother was Aminah.
2. As a baby he was nursed briefly by Thuwaybah, then in the desert by Halimah As-Sa''diyyah, as was the custom; he returned to his mother as a young child.
3. His mother Aminah died when he was about six; his grandfather Abd al-Muttalib cared for him, then died about two years later.
4. His uncle Abu Talib then raised him; he travelled with him on trade journeys and learnt honesty in business.
5. In Makkah he was known as Al-Amin (the Trustworthy) for his honesty and good character, even before prophethood.
6. At about 25 he married Khadijah bint Khuwaylid (RA), a respected merchant who had employed him for trade; she supported him greatly later.

Character lessons:
1. Honesty before position: people trusted him with their property before he was a Prophet.
2. Patience in hardship: orphaned young, he grew with gratitude and good manners.
3. Hard work: he herded sheep as a youth and traded as a young man; no work that is halal is beneath dignity.
4. Loyalty: he remembered kindness (Halimah, Abu Talib, Khadijah) with gratitude.

| Stage | Key person/point |
|---|---|
| Birth, Makkah | Father Abdullah (died before birth); mother Aminah |
| Infancy | Halimah As-Sa''diyyah (nurse) |
| About 6–8 years | Aminah dies; grandfather Abd al-Muttalib |
| Youth | Uncle Abu Talib; trade journeys; Al-Amin |
| About 25 | Marriage to Khadijah (RA) |

Summary: Prophet Muhammad ﷺ was born in Makkah, orphaned young, raised by his grandfather then uncle Abu Talib, known as Al-Amin for honesty, and married Khadijah (RA) at about 25.

Practice:
1. Where and in what year-context was the Prophet ﷺ born?
2. Who nursed him as a baby?
3. Who raised him after his grandfather died?
4. What does Al-Amin mean, and why was he called it?
5. Name two character lessons from his early life.

Answers:
1. Makkah, Year of the Elephant (about 570 CE).
2. Halimah As-Sa''diyyah.
3. His uncle Abu Talib.
4. The Trustworthy — for his honesty and reliability.
5. Any two: honesty, patience, hard work, loyalty/gratitude.'),
(4, 'Seerah II: revelation and Makkah period', '["4", "Seerah II: revelation and Makkah period", "Explain first revelation; early da''wah and patience", "Story retelling", "Timeline chart"]', '- **Week 4 — Seerah II:** Cave Hira, first revelation (Al-''Alaq 1–5), Khadijah''s support, early believers, persecution and patience. Activities: retelling.', 'TOPIC: Seerah II: revelation and Makkah period

Meaning: At about 40, Prophet Muhammad ﷺ received the first revelation in Cave Hira. The Makkah period (about 13 years) taught tawhid, prayer and patience under persecution, before the Hijrah to Madinah.

First revelation:
1. He used to retreat to Cave Hira to reflect; Angel Jibril came with the first verses of Surah Al-''Alaq (96:1–5): "Read, in the name of your Lord who created…" (paraphrase — verify from mushaf).
2. He returned home trembling; Khadijah (RA) comforted and believed in him — the first believer — and took him to her cousin Waraqah ibn Nawfal, who recognised the revelation.
3. Revelation then continued over about 23 years in Makkah and Madinah.

Early da''wah and patience:
1. He first called close family/friends quietly; early believers included Khadijah (RA), Abu Bakr (RA), Ali ibn Abi Talib (RA) and Zayd ibn Harithah (RA). [Verify order/list in approved textbook.]
2. When he called publicly, many Quraysh leaders opposed him because tawhid challenged idol worship and their power.
3. Believers faced mockery, boycott and physical harm; some migrated to Abyssinia (Habashah) for safety under its just king. [Outline only at JSS1.]
4. Lessons: speak truth kindly, be patient, never return evil with evil, trust Allah.

Key terms:
1. Da''wah: calling people to Islam with wisdom and good manners.
2. Tawhid: oneness of Allah — the central Makkah message.
3. Hijrah: migration; the Prophet''s ﷺ migration to Madinah (622 CE); the Hijri calendar counts from it and was formally instituted later under Umar (RA). (Detailed Madinah period is later work.)

Summary: First revelation came in Cave Hira at about 40 (Al-''Alaq 1–5); Khadijah (RA) believed first. The Makkah years taught tawhid and patience under persecution.

Practice:
1. Where did the first revelation come, and at about what age?
2. Which surah''s first verses were revealed first?
3. Who was the first believer?
4. Why did Quraysh leaders oppose the message? Give one reason.
5. Define da''wah and tawhid.

Answers:
1. Cave Hira near Makkah; about 40 years old.
2. Surah Al-''Alaq (96), verses 1–5.
3. Khadijah (RA).
4. Tawhid challenged idol worship/their power and customs. Accept either.
5. Da''wah: calling to Islam with wisdom/good manners. Tawhid: oneness of Allah.'),
(5, 'Fiqh: Taharah and Wudu', '["5", "Fiqh: Taharah and Wudu", "Perform/list wudu in order; state what breaks it", "Demonstration (teacher-led)", "Wudu chart"]', '- **Week 5 — Taharah/Wudu:** Purity, steps in order, nullifiers, tayammum mention. Activities: teacher demonstration, sequencing.', 'TOPIC: Fiqh: taharah (purity) and wudu (ablution)

Meaning: Fiqh is understanding of Islamic rules for worship and daily life. Taharah is purity — removing impurity and being in a state fit for salah. Wudu is the washing of specific parts with water, with intention, before salah.

Steps of wudu in order (widely taught basics — teacher demonstrates; valid fiqh differences in detail exist):
1. Make intention (niyyah) in the heart; say Bismillah (in the name of Allah).
2. Wash hands up to the wrists (3 times).
3. Rinse mouth (3 times); sniff water into nose and blow out (3 times).
4. Wash face (3 times).
5. Wash arms up to and including elbows (3 times), right then left.
6. Wipe head once (masah), including ears as taught.
7. Wash feet up to and including ankles (3 times), right then left, between toes.
8. Keep order, do not waste water, and ensure water reaches every required part (no barrier such as thick paint preventing water — teacher to explain school position).

What breaks wudu (nullifiers — basics):
1. Anything exiting from front/back passages (urine, stool, wind).
2. Deep sleep in which one loses awareness (detail as taught).
3. Loss of consciousness.
4. Other nullifiers differ by school of fiqh — learn the approved textbook list; do not argue over valid differences.

Tayammum (brief mention):
1. Dry ablution with clean earth/dust when water is unavailable or harmful due to illness, as taught in the approved textbook.
2. It is a mercy/concession; details and conditions are taught by the teacher.

Summary: Taharah prepares a Muslim for salah. Wudu washes hands, mouth, nose, face, arms, wipes the head, and washes feet — in order, without waste. Know its nullifiers from the approved text.

Practice:
1. Define taharah and wudu.
2. List wudu steps in order.
3. Name two nullifiers of wudu.
4. Why must water reach every required part?
5. When is tayammum used?

Answers:
1. Taharah: purity/state fit for salah. Wudu: washing specific parts with water with intention before salah.
2. Intention/Bismillah; hands; mouth; nose; face; arms to elbows; wipe head/ears; feet to ankles (right before left where applicable).
3. Any two from notes/approved list.
4. Otherwise that part is not washed and wudu is incomplete.
5. When water is unavailable or harmful (e.g. illness), per approved teaching.'),
(6, 'Fiqh: Salah — times, conditions, movements', '["6", "Fiqh: Salah — times, conditions, movements", "Name 5 prayers/times; list conditions and rak''ah basics", "Chart work; sequencing", "Salah chart"]', '- **Week 6 — Salah:** Five daily prayers and times, conditions, adhan/iqamah, rak''ah movements in outline. Activities: chart/sequencing.', 'TOPIC: Fiqh: salah (the five daily prayers)

Meaning: Salah is the formal prayer, the second pillar of Islam, performed five times daily. It connects the Muslim to Allah, disciplines the day, and restrains from wrongdoing. Adhan is the call to prayer; iqamah is the call to stand for prayer in congregation.

The five prayers:
1. Fajr — dawn, before sunrise (2 rak''ahs obligatory).
2. Dhuhr — after the sun passes its highest point (zawal) (4 rak''ahs).
3. ''Asr — afternoon (4 rak''ahs).
4. Maghrib — just after sunset (3 rak''ahs).
5. ''Isha — night, after twilight disappears (4 rak''ahs).
A rak''ah is one unit/cycle of prayer.

Conditions of salah (basics):
1. Islam, sanity and having reached an age of understanding (details as taught).
2. Taharah: wudu (or tayammum where valid), clean body/clothes/place.
3. Covering the ''awrah appropriately; facing qiblah (direction of the Ka''bah in Makkah).
4. Prayer time has entered; intention (niyyah) for that prayer.

Movements in outline (teacher demonstrates; learn exact words/actions orally):
1. Takbirat al-ihram: raise hands, say Allahu Akbar (Allah is Greatest) to begin.
2. Standing (qiyam): recite Al-Fatihah, and another surah/verses in the first two rak''ahs.
3. Bowing (ruku''), then standing straight.
4. Prostration (sujud) twice, with sitting between.
5. Sitting for tashahhud; ending with taslim (As-salamu alaykum wa rahmatullah) to right and left.
6. Pray with calmness (tuma''ninah), not rushing; congregation (jama''ah) in the mosque is strongly emphasised, especially for men/boys; exact grading as taught in the approved textbook/madhhab. [Vet wording.]

| Prayer | Time | Obligatory rak''ahs |
|---|---|---|
| Fajr | Dawn | 2 |
| Dhuhr | After midday | 4 |
| ''Asr | Afternoon | 4 |
| Maghrib | After sunset | 3 |
| ''Isha | Night | 4 |

Summary: Salah is five daily prayers — Fajr 2, Dhuhr 4, ''Asr 4, Maghrib 3, ''Isha 4 rak''ahs — with purity, qiblah, correct time and calm movements from takbir to taslim.

Practice:
1. Name the five prayers with rak''ah numbers.
2. Define adhan and iqamah.
3. List four conditions of salah.
4. Put in order: sujud, takbir, ruku'', taslim, qiyam, tashahhud.
5. What is qiblah?

Answers:
1. Fajr 2, Dhuhr 4, ''Asr 4, Maghrib 3, ''Isha 4.
2. Adhan: call to prayer. Iqamah: call to stand for congregational prayer.
3. Any four from notes.
4. Takbir → qiyam → ruku'' → sujud → tashahhud → taslim.
5. Direction of the Ka''bah in Makkah, faced in prayer.'),
(7, 'Akhlaq: honesty, kindness, parents', '["7", "Akhlaq: honesty, kindness, parents", "Give examples and practise in school life", "Discussion; scenarios", "Scenario cards"]', '- **Week 7 — Akhlaq:** Sidq (truthfulness), kindness/mercy, dutifulness to parents, good speech. Activities: scenarios.', 'TOPIC: Akhlaq: honesty, kindness, parents

Meaning: Akhlaq is Islamic character/manners. Faith shows in behaviour: sidq (truthfulness), rahmah (mercy/kindness) and birr al-walidayn (dutifulness to parents). The Prophet ﷺ is the best example of character.

Honesty (sidq):
1. Speak truth even when it is hard; never lie to escape punishment.
2. Keep trusts (amanah): return borrowed items, keep secrets entrusted to you, do your own exam work.
3. Honesty in trade/study: no cheating, no false measure, admit mistakes and correct them.

Kindness and mercy (rahmah):
1. Kind speech: greet with salam, avoid insult/mockery/backbiting (ghibah).
2. Help others: share, assist a struggling classmate, remove harm from the path.
3. Kindness to animals and environment: feed/water animals, do not waste or litter.
4. Forgive and reconcile quickly; do not keep hatred in the heart.

Dutifulness to parents (birr al-walidayn):
1. Obey parents in what is good; speak to them gently, never say "uff" in annoyance (Al-Isra 17:23).
2. Help at home, pray (du''a) for them, keep family ties (silat ar-rahim).
3. Respect teachers and elders as an extension of good manners.

Summary: Akhlaq makes faith visible: truthfulness and trust, kind speech and help, and gentle dutifulness to parents, teachers and elders.

Practice:
1. Define akhlaq, sidq and amanah.
2. Give two school examples of honesty.
3. What is ghibah, and why avoid it?
4. Name three ways to show dutifulness to parents.
5. Give one kindness to animals/environment.

Answers:
1. Akhlaq: Islamic character. Sidq: truthfulness. Amanah: trust kept faithfully.
2. Example: own exam work; admit a mistake/return borrowed item. Accept sensible examples.
3. Backbiting — speaking ill of someone absent; it harms brotherhood/heart and is prohibited.
4. Any three: obey in good, gentle speech, help at home, du''a for them, keep family ties.
5. Example: give water to an animal; do not litter/waste. Accept sensible examples.'),
(8, 'Arabic: letters, joined forms, key words', '["8", "Arabic: letters, joined forms, key words", "Read/write letters; read key Islamic words", "Letter practice", "Arabic alphabet chart"]', '- **Week 8 — Arabic:** 28 letters review, joined forms (initial/medial/final), vowels fatha/kasra/damma, key words. Activities: reading/writing practice.', 'TOPIC: Arabic letters, joined forms, key words

Meaning: Arabic is the language of the Qur''an. It is written right to left and has 28 letters. Most letters join to the next letter; each letter has forms depending on position: initial (beginning), medial (middle), final (end) and isolated (alone). Transliteration below is a reading aid only — pronunciation is learnt orally.

Letters and sounds (review):
1. Alif ا, Ba ب, Ta ت, Tha ث, Jim ج, Ḥa ح, Kha خ, Dal د, Dhal ذ, Ra ر, Zay ز, Sin س, Shin ش, Sad ص, Dad ض, Ṭa ط, Ẓa ظ, ''Ayn ع, Ghayn غ, Fa ف, Qaf ق, Kaf ك, Lam ل, Mim م, Nun ن, Ha ه, Waw و, Ya ي.
2. Letters that do not join to the following letter: Alif ا, Dal د, Dhal ذ, Ra ر, Zay ز, Waw و. (They join to the letter before them, but break the join after them.)
3. Short vowels: fatha (ـَ, "a"), kasra (ـِ, "i"), damma (ـُ, "u"). Example: بَ ba, بِ bi, بُ bu.
4. Sukun (ـْ) shows no vowel; shaddah (ـّ) doubles the letter. [Teacher demonstrates.]

Key words (read right to left; verify script in approved textbook):
1. Allah — الله (Allah). Bismillah — بسم الله (in the name of Allah).
2. Qur''an — قرآن. Salah — صلاة (prayer). Masjid — مسجد (mosque).
3. Kitab — كتاب (book). Madrasah — مدرسة (school). Salam — سلام (peace).
4. Prophet''s name Muhammad — محمد ﷺ. [Copy script exactly from approved text; do not improvise letterforms.]

Reading practice rules:
1. Start from the right; identify each letter''s position form.
2. Sound the vowel with its letter; do not add extra vowels.
3. Read slowly and accurately before reading fast.

Summary: Arabic has 28 letters written right to left, with joined forms and short vowels fatha/kasra/damma. Six letters do not join forward. Key words must be copied and pronounced as taught.

Practice:
1. How many Arabic letters are there, and which direction is Arabic written?
2. Name the three short vowels with sounds.
3. Which letters do not join to the following letter? Name three.
4. Read/write the transliteration for: كتاب, مسجد, سلام.
5. Why is transliteration only an aid?

Answers:
1. 28 letters; right to left.
2. Fatha "a", kasra "i", damma "u".
3. Any three of: alif, dal, dhal, ra, zay, waw.
4. Kitab (book); masjid (mosque); salam (peace).
5. It cannot show exact Arabic sounds (makhraj); pronunciation must be learnt orally from the teacher/mushaf.'),
(9, 'Pillars of Islam and Iman', '["9", "Pillars of Islam and Iman", "List/explain 5 pillars of Islam and 6 of Iman", "Matching; recitation", "Pillars chart"]', '- **Week 9 — Pillars:** Islam (shahadah, salah, zakah, sawm, hajj); Iman (Allah, angels, books, messengers, Last Day, qadar). Activities: matching.', 'TOPIC: Pillars of Islam and Iman

Meaning: The pillars of Islam are five acts of worship every Muslim performs. The pillars of Iman (faith) are six beliefs every Muslim holds in the heart. Together they summarise Islam: belief (iman) and action (islam), with ihsan (excellence) in worship. [Hadith of Jibril outline — verify in approved textbook.]

Five pillars of Islam:
1. Shahadah: testifying La ilaha illa Allah, Muhammadur-Rasulullah — none worthy of worship but Allah, and Muhammad ﷺ is His Messenger.
2. Salah: five daily prayers.
3. Zakah: obligatory charity from qualifying wealth to eligible recipients (details/rates later; do not calculate at JSS1 unless textbook requires).
4. Sawm: fasting Ramadan from dawn to sunset for those able; exemptions exist for illness/travel etc. as taught.
5. Hajj: pilgrimage to Makkah once in a lifetime for those physically/financially able.

Six pillars of Iman:
1. Belief in Allah (His oneness, names/attributes as taught).
2. Belief in His angels (mala''ikah), e.g. Jibril (revelation).
3. Belief in His revealed books (kutub), e.g. Qur''an (final), Tawrah, Zabur, Injil as originally revealed.
4. Belief in His messengers (rusul), e.g. Ibrahim, Musa, ''Isa and Muhammad ﷺ, the final Messenger. (Peace be upon them.)
5. Belief in the Last Day (al-Yawm al-Akhir): resurrection, judgement, Paradise/Hell.
6. Belief in qadar: divine decree — good and bad occur by Allah''s knowledge/will; humans remain responsible for choices. [Teach simply; avoid deep theological dispute.]

| Islam (action) | Iman (belief) |
|---|---|
| Shahadah, Salah, Zakah, Sawm, Hajj | Allah, Angels, Books, Messengers, Last Day, Qadar |

Summary: Islam stands on five pillars of action; Iman on six pillars of belief. A Muslim believes in the heart and acts with the body, with excellence (ihsan).

Practice:
1. List the five pillars of Islam in order.
2. List the six pillars of Iman.
3. Write the shahadah in transliteration and meaning.
4. Which pillar is fasting, and in which month?
5. Name one angel, one book and one messenger.

Answers:
1. Shahadah, salah, zakah, sawm, hajj.
2. Allah, angels, books, messengers, Last Day, qadar.
3. La ilaha illa Allah, Muhammadur-Rasulullah — none worthy of worship but Allah; Muhammad ﷺ is His Messenger.
4. Sawm; Ramadan.
5. Example: Jibril; Qur''an; Muhammad ﷺ (accept correct examples).'),
(10, 'Revision', '["10", "Revision", "Show term learning; BECE-style practice", "Mixed practice", "All term materials"]', '- **Week 10 — Revision:** No new topic; mixed revision and BECE-style practice.', 'TOPIC: Revision

Meaning: Revision goes over the term''s learning to prepare for examination. No new topic this week. Answer from the Qur''an/Sunnah themes as taught, with references where asked.

Revision topics:
1. Qur''an: revelation, Al-Ikhlas (112), Al-Falaq (113) — lessons and memorisation check from mushaf.
2. Hadith: intention and cleanliness — theme, source, application.
3. Seerah: early life (Al-Amin, Khadijah RA) and first revelation/Makkah patience.
4. Fiqh: wudu steps/nullifiers; salah times/rak''ahs/conditions/movements.
5. Akhlaq: honesty, kindness, parents.
6. Arabic: 28 letters, joined forms, vowels, key words. Pillars of Islam/Iman.

Examination readiness:
1. Read each question twice; answer what is asked (list/explain/give example).
2. For memorisation, recite exactly as in the mushaf; for hadith, state theme/source unless exact wording is required and verified.
3. Write Arabic carefully right to left; check letter forms.

Summary: The term covered Qur''an, hadith, seerah, wudu/salah, akhlaq, Arabic basics and the pillars of Islam and Iman.

Practice (mixed):
1. State the lesson of Al-Ikhlas and Al-Falaq (one sentence each).
2. List wudu steps in order. (Note: intention is a condition; mouth/nose rinsing and Bismillah are sunnah; obligatory washing/wiping is face, arms, head, feet — as taught.)
3. Give rak''ah numbers for Maghrib and Fajr.
4. List pillars of Iman.
5. Who was Al-Amin, and why?

Answers:
1. Al-Ikhlas: Allah is One, worship Him alone. Al-Falaq: seek Allah''s refuge from harm/envy.
2. Intention/Bismillah; hands; mouth; nose; face; arms; wipe head/ears; feet.
3. Maghrib 3; Fajr 2.
4. Allah, angels, books, messengers, Last Day, qadar.
5. Prophet Muhammad ﷺ, for his honesty/trustworthiness before prophethood.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'livestock-farming', 'Livestock Farming', 'agriculture', 10, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS trade subjects, the state scheme and the school timetable; confirm Livestock Farming is the offered trade subject and what practical facilities/partner farms exist.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references are added.\n- **Animal health ceiling:** recognition, hygiene, prevention and reporting only. No drug doses, injection technique, chemical mixing or home treatment instructions are given; treatment, vaccination and dipping are for veterinary/trained adults. Feed examples are awareness only — exact rations follow current veterinary/nutritionist guidance and feed labels.\n- **Zoonosis and hygiene:** diseases can pass between animals and humans (e.g. rabies, anthrax, brucellosis, avian influenza, salmonella). Handwashing, safe milk/meat/egg handling, reporting sick/dead animals and never eating dead/sick animals are non-negotiable rules.\n- **Cultural/religious sensitivity:** pig production is taught as knowledge; practical involvement follows school policy and family faith. No student is compelled to handle any animal against faith/health grounds — observation/recording roles are provided.\n- **Welfare and environment:** humane handling, space, water, shade and clean housing are required; manure and waste water must not pollute wells, streams or neighbours'' premises.\n- Week 10 is revision/practical demonstration only — no new topic."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Meaning and importance of livestock farming', '["1", "Meaning and importance of livestock farming", "Define livestock farming, classify farm animals and explain its importance to Nigeria", "Animal classification chart; local livestock survey discussion", "Animal pictures/charts, map of Nigeria"]', '- **Week 1 — Meaning and importance of livestock farming:** Livestock meaning, ruminants, non-ruminants (monogastrics), poultry, products, employment, food security, manure, draught, cultural roles, challenges. Activities: Animal classification chart; local livestock survey discussion. Resources: Animal pictures/charts, map of Nigeria.', 'TOPIC: Meaning and importance of livestock farming

Meaning: Livestock are farm animals kept and reared by humans for food, income and other products. Livestock farming (animal husbandry) is the science and practice of breeding, feeding, housing and caring for these animals for profit and food.

Classification of farm animals:
1. Ruminants chew the cud and have a four-compartment stomach: cattle, sheep and goats; they digest grasses and roughages well.
2. Non-ruminants (monogastrics) have a single stomach: pigs, rabbits, horses/donkeys (donkeys/horses are hindgut fermenters, taught simply as non-ruminants at this level) and humans.
3. Poultry are domesticated birds kept for eggs and meat: chickens, ducks, guinea fowl, turkeys and pigeons.
4. Other livestock include snails, grasscutters (cane rats), bees (apiculture) and fish (aquaculture/fisheries, usually a separate trade subject).

Importance of livestock farming:
1. Food: meat, milk and eggs supply protein that builds the body, especially for children and pregnant women.
2. Income and employment: farmers, feed sellers, veterinary workers, transporters, processors and marketers earn from the livestock value chain.
3. Farm support: manure fertilises crops, draught animals plough and carry loads, and crop residues feed animals — crop and livestock farming support each other.
4. Other products: hides/skin for leather, wool, feathers, bones and horns for crafts/industry; animals also serve savings, ceremonies and status in many communities.

Challenges and opportunities:
1. Challenges include disease outbreaks, high feed cost, poor breeds, inadequate veterinary services, theft, drought and poor roads/markets.
2. Opportunities grow with Nigeria''s large population demanding eggs, milk and meat; small stock (poultry, rabbits, snails, goats) suit beginners with little land/capital.
3. Success needs knowledge before investment: start small, learn records and hygiene, and grow from profit.
4. Animal welfare and neighbourliness matter: well-fed, housed animals in clean surroundings earn more and cause fewer disputes.

**Labelled diagram (draw and label):** A labelled classification tree: LIVESTOCK at the top, branches RUMINANTS (cow, sheep, goat), NON-RUMINANTS (pig, rabbit, donkey), POULTRY (chicken, duck, guinea fowl), OTHERS (snail, grasscutter, bee), each with a small labelled sketch and main product underneath.

| Group | Examples | Main products |
|---|---|---|
| Ruminants | Cattle, sheep, goats | Meat, milk, hides, manure |
| Non-ruminants | Pigs, rabbits | Meat, manure |
| Poultry | Chickens, ducks, guinea fowl | Eggs, meat, feathers, manure |
| Others | Snails, grasscutters, bees | Meat, honey, wax |

Summary: Livestock farming rears animals for food, income, manure, draught and products; animals classify as ruminants, non-ruminants, poultry and others; knowledge, hygiene and small beginnings overcome challenges.

Practice:
1. Define livestock farming.
2. Classify: goat, pig, chicken, snail.
3. Give four importances of livestock farming.
4. Name three challenges and one way to reduce risk as a beginner.

Answers:
1. Rearing farm animals for food, income and other products, with breeding, feeding, housing and care.
2. Ruminant; non-ruminant; poultry; other livestock.
3. Any four: protein food, income/employment, manure, draught, hides/wool, savings/ceremonies.
4. Disease, feed cost, poor breeds/services/theft/drought (any three); start small and learn records/hygiene first.'),
(2, 'Poultry I: types, breeds and systems of rearing', '["2", "Poultry I: types, breeds and systems of rearing", "Identify poultry types/breeds and compare extensive, semi-intensive and intensive systems", "Breed picture study; housing-system comparison chart", "Poultry pictures/charts, housing diagrams"]', '- **Week 2 — Poultry I: types, breeds and systems of rearing:** Layers, broilers, dual-purpose and local chickens, ducks/guinea fowl awareness, free-range, deep litter, battery cage, housing requirements and welfare. Activities: Breed picture study; housing-system comparison chart. Resources: Poultry pictures/charts, housing diagrams.', 'TOPIC: Poultry I: types, breeds and systems of rearing

Meaning: Poultry farming is the rearing of domesticated birds, mainly chickens, for eggs and meat. A breed is a group of animals of the same species with similar inherited characteristics; a strain/hybrid is bred for a specific purpose such as fast growth or many eggs.

Types and breeds of chickens:
1. Layers are bred to lay many eggs: e.g. Isa Brown, Lohmann Brown and White Leghorn types; they are light-bodied and begin laying at about 18–20 weeks when well fed.
2. Broilers are bred for fast meat growth: e.g. Arbor Acres and Cobb strains, reaching market weight in about 6–8 weeks under good feeding and care.
3. Dual-purpose breeds give reasonable eggs and meat, e.g. Rhode Island Red; local (indigenous) chickens are hardy, good scavengers and mothers, but grow and lay slowly.
4. Ducks lay large eggs and forage well where water exists; guinea fowl are hardy, alert ''watch birds'' valued for meat, but are noisy and seasonal layers.

Systems of rearing:
1. Extensive (free-range): birds roam and scavenge with little housing/feed provided — low cost, but losses to predators, disease and theft are high and egg collection is poor.
2. Semi-intensive: birds have a house and fenced run, receive supplementary feed and water, and scavenge part of the day — a balance for smallholders.
3. Intensive: birds are fully housed and fed — deep litter (birds on wood-shaving/litter floor) for broilers and layers, or battery cages (wire cages in rows) mainly for layers in large farms.
4. Intensive systems give control of feed, eggs and disease but need capital, good ventilation and strict hygiene; overcrowding in any system causes stress, pecking and disease.

Housing requirements:
1. A poultry house needs dry floor, good ventilation without draughts, protection from rain, predators and thieves, and enough space per bird for the system used.
2. Provide feeders, drinkers, perches (where suitable) and nest boxes for layers in a quiet, darkened corner so eggs are clean and unbroken.
3. Site houses away from wells/streams and neighbours'' windows, on well-drained ground, with easy access for feed and egg collection.
4. Clean and disinfect houses between batches (adults handle disinfectants); rest the house before new birds arrive.

**Labelled diagram (draw and label):** Three labelled housing panels: FREE-RANGE (birds roaming, small shelter), DEEP LITTER (house with litter floor, feeders, drinkers, nest boxes, ventilation openings), BATTERY CAGE (rows of wire cages with feed trough and egg roll-out). Labels show space, feeding and egg collection in each system.

| System | Feeding | Advantage | Disadvantage |
|---|---|---|---|
| Extensive/free-range | Scavenging | Low cost | Predator/disease losses |
| Semi-intensive | Scavenge + supplement | Balanced cost/control | Needs fencing/run |
| Intensive deep litter | Full feeding | Control, many birds | Capital, hygiene demand |
| Battery cage | Full feeding | Clean eggs, records easy | High capital, welfare concern |

Summary: Layers lay, broilers grow fast, dual-purpose and local birds balance hardiness and output; systems range from free-range to intensive, each trading cost against control, losses and welfare.

Practice:
1. Distinguish layers, broilers and dual-purpose chickens with one example each.
2. Compare extensive and intensive systems in two points each.
3. List four poultry-house requirements.
4. Why are nest boxes placed in a quiet dark corner?

Answers:
1. Layers—many eggs (Isa Brown); broilers—fast meat (Arbor Acres/Cobb); dual-purpose—eggs and meat (Rhode Island Red).
2. Extensive: low cost, scavenging, high losses. Intensive: full feeding/housing, control, high capital/hygiene need.
3. Any four: dry floor, ventilation, predator/rain protection, space, feeders/drinkers, nest boxes, drained site.
4. Hens lay calmly there; eggs stay clean and unbroken and are easy to collect.'),
(3, 'Poultry II: feeding, egg production and brooding awareness', '["3", "Poultry II: feeding, egg production and brooding awareness", "Explain poultry feeding by age/purpose, egg handling and safe brooding principles", "Feed-sample identification; egg grading/handling practice with clean eggs", "Feed samples (sealed), clean eggs, egg trays, charts"]', '- **Week 3 — Poultry II: feeding, egg production and brooding awareness:** Chick, grower, layer and broiler feeds, nutrients, clean water, grit/calcium, egg collection/storage, brooding heat and hygiene awareness, records. Activities: Feed-sample identification; egg grading/handling practice with clean eggs. Resources: Feed samples (sealed), clean eggs, egg trays, charts.', 'TOPIC: Poultry II: feeding, egg production and brooding awareness

Meaning: Feeding is supplying animals with nutrients in the right amount and balance for maintenance, growth, egg production or fattening. Brooding is caring for day-old chicks with warmth, feed, water and protection until they can regulate their own body temperature.

Feeding by stage and purpose:
1. Chicks eat chick starter (high protein for growth), growers eat grower feed, layers eat layer feed with extra calcium for shells, and broilers eat broiler starter then finisher for fast growth.
2. A balanced ration contains energy (maize), protein (soya, groundnut cake, fish meal), vitamins/minerals, and clean water at all times; mouldy feed is poisonous and must never be fed.
3. Layers need calcium (oyster shell/limestone grit) for strong shells; insoluble grit helps the gizzard grind feed in free-range birds.
4. Feed little and often for chicks, keep feeders at about the birds'' back height and adjust as they grow, and avoid waste: spilled feed attracts rats and wastes money.

Egg production and handling:
1. Collect eggs at least twice daily with clean hands; dirty, cracked or floor eggs are separated and never mixed with clean table eggs.
2. Store eggs pointed end down in trays, in a cool clean place away from strong smells; sell oldest first (first in, first out).
3. Wash hands after handling eggs; raw/undercooked eggs can carry salmonella — cook eggs thoroughly and never eat raw egg.
4. Falling egg production signals problems: poor feed/water, disease, parasites, heat, fright or old age — record daily eggs to notice changes early.

Brooding awareness and safety:
1. Day-old chicks need a warm, draught-free brooding area with heat reduced gradually as feathers grow — about 3–4 weeks for broilers and 4–6 weeks for layer-type chicks; exact temperatures follow hatchery/veterinary guidance.
2. Chicks huddling under heat = too cold; panting and moving far from heat = too hot; evenly spread, eating and drinking = comfortable.
3. Provide clean water (never hot), chick feed on flat trays at first, dry litter and protection from rats, cats and cold rain.
4. Only adults handle heaters, lamps and electrical fittings; keep litter away from heat sources to prevent fire, and wash hands before/after handling chicks.

**Labelled diagram (draw and label):** A labelled brooding pen diagram: circular guard, heat source in centre with warm zone, feed trays and drinkers around, litter floor, chicks evenly spread labelled COMFORTABLE; side insets show HUDDLING = TOO COLD and PANTING/FAR FROM HEAT = TOO HOT. Beside it an egg tray labelled POINTED END DOWN, COLLECT TWICE DAILY.

| Stage | Feed | Purpose |
|---|---|---|
| Chick (0–8 wks approx.) | Chick starter | Growth, feathering |
| Grower | Grower feed | Frame growth before lay |
| Layer | Layer feed + calcium | Egg production, strong shells |
| Broiler | Starter then finisher | Fast meat growth |

Summary: Feed matches stage and purpose, water is constant, calcium builds shells; eggs are collected clean, stored pointed-down and cooked thoroughly; brooding balances warmth, feed, water and fire safety.

Practice:
1. Match chick, layer and broiler to their feeds.
2. Why must mouldy feed never be fed?
3. Give three egg-handling rules.
4. Chicks huddle tightly under the heater. What does it mean and what is done?

Answers:
1. Chick starter; layer feed with calcium; broiler starter/finisher.
2. Mould toxins poison birds and reduce growth/laying, and can kill.
3. Any three: clean hands, collect twice daily, separate cracked/dirty, store pointed-down cool, sell oldest first, cook thoroughly.
4. Too cold; an adult increases/adjusts heat and checks draughts.'),
(4, 'Small livestock: rabbits, snails and grasscutters', '["4", "Small livestock: rabbits, snails and grasscutters", "Describe rabbit, snail and grasscutter rearing, housing and hygiene", "Hutch/pen design drawing; feed-plant identification", "Housing diagrams, feed plant pictures"]', '- **Week 4 — Small livestock: rabbits, snails and grasscutters:** Rabbit breeds and hutches, snail species and pens, grasscutter awareness, feeding, breeding awareness, hygiene, predators, market. Activities: Hutch/pen design drawing; feed-plant identification. Resources: Housing diagrams, feed plant pictures.', 'TOPIC: Small livestock: rabbits, snails and grasscutters

Meaning: Small livestock are smaller farm animals that need little land and capital, making them suitable for beginners, schools and households. They include rabbits, snails and grasscutters (cane rats).

Rabbits:
1. Common breeds include New Zealand White and Californian (meat), Chinchilla and local crosses; rabbits are prolific, producing litters of kits several times a year when well managed.
2. Housing is a raised hutch with wire-mesh floor (droppings fall through), a nesting box for kindling (giving birth), shade, ventilation and protection from dogs, cats and rain.
3. Feed is mainly grasses, legume leaves (e.g. centrosema, stylo), kitchen vegetable wastes that are safe and clean, plus concentrate pellets where available and clean water always.
4. Handle rabbits by supporting the body and hindquarters, never by the ears; wash hands after handling and keep hutches clean to prevent coccidiosis and mange.

Snails:
1. Giant African land snails (Achatina/Archachatina species) are reared in shaded pens, trenches, baskets or tyre stacks with moist loamy soil, leaf litter and hiding places.
2. Snails feed at night on leaves (cocoyam, pawpaw, plantain), fruits and calcium sources (crushed shell/bone) for shell growth; they need moisture and shade and aestivate (sleep) in dry heat.
3. Collect breeding stock legally and sustainably; never strip wild populations, and keep pens covered against predators and escape.
4. Wash hands after handling snails; snails can carry parasites, so cook snail meat thoroughly and never eat raw snail.

Grasscutters and enterprise notes:
1. Grasscutters (cane rats) are large rodents reared in strong concrete/wire pens in family groups; they eat grasses (elephant grass, guinea grass), sugarcane and concentrates.
2. They are shy and can bite when frightened: only trained adults handle breeding stock, with gloves and calm technique; students observe and record.
3. Small livestock manure fertilises gardens; urine/manure must be managed so it does not smell, breed flies or pollute water.
4. Start with few animals, learn feeding/breeding/health, keep records of births, deaths, feed cost and sales, and expand from proven profit.

**Labelled diagram (draw and label):** Three labelled housing diagrams: (1) raised rabbit hutch with wire floor, nest box, feeder, drinker, droppings pit below; (2) snail pen with shaded soil, leaf litter, hiding pots, mesh cover, calcium dish; (3) grasscutter pen with strong walls, feeding trough, hiding shelter. Each labelled SHADE, WATER, CLEANING ACCESS.

| Animal | Housing | Main feed |
|---|---|---|
| Rabbit | Raised wire-floor hutch | Grasses, legume leaves, pellets |
| Snail | Shaded moist pen | Leaves, fruits, calcium |
| Grasscutter | Strong pen, family group | Grasses, sugarcane, concentrate |

Summary: Rabbits, snails and grasscutters suit small beginnings; each needs species-correct housing, shade, water, hygiene and gentle handling, with records proving profit before expansion.

Practice:
1. Why is a rabbit hutch raised with a wire floor?
2. What do snails need for shell growth and activity?
3. Give two handling/hygiene rules for small livestock.
4. Why start small?

Answers:
1. Droppings fall through, keeping rabbits dry/clean and reducing disease; predators are kept away.
2. Calcium source; moisture and shade (they feed at night).
3. Any two: support rabbit body never ears, wash hands, cook snail thoroughly, adults handle grasscutters, clean housing.
4. To learn feeding/breeding/health and prove profit before risking large capital.'),
(5, 'Goats and sheep: breeds, housing and management', '["5", "Goats and sheep: breeds, housing and management", "Identify Nigerian goat/sheep breeds and explain housing, feeding and routine management", "Breed identification; housing plan drawing", "Breed pictures, housing diagrams"]', '- **Week 5 — Goats and sheep: breeds, housing and management:** West African Dwarf, Red Sokoto, Sahel goats; West African Dwarf, Yankasa, Uda, Balami sheep; browsing vs grazing, housing, hoof care, identification, breeding awareness. Activities: Breed identification; housing plan drawing. Resources: Breed pictures, housing diagrams.', 'TOPIC: Goats and sheep: breeds, housing and management

Meaning: Goats and sheep are small ruminants kept for meat, milk (mainly goats), skins, manure and income. Goats are browsers that prefer leaves and shrubs; sheep are grazers that prefer short grasses.

Nigerian breeds:
1. West African Dwarf goat of the humid south is small, hardy and relatively trypanosome-tolerant; Red Sokoto (Maradi) goat of the north is valued for meat and red skin (morocco leather); Sahel goat is tall, long-legged and adapted to dry areas.
2. West African Dwarf sheep of the south is small and hardy; Yankasa is the common northern sheep; Uda and Balami are large northern breeds, Balami being among the largest Nigerian sheep.
3. Choose breeds suited to climate, feed and disease conditions of the area; exotic breeds need higher feeding/health care and may fail under village conditions.
4. Breeding males (buck/ram) and females (doe/ewe) are selected for health, growth, mothering ability and freedom from defects; avoid mating close relatives repeatedly (inbreeding).

Housing and routine management:
1. Housing needs a dry, ventilated shelter with raised/slatted floor in wet areas, a fenced yard, shade, feed/water troughs and separation pens for sick, pregnant and young animals.
2. Goats climb and escape: fences must be strong and high enough; sheep flock together and are moved calmly with a leader, never by beating. Rams and bucks can butt: students observe from outside the fence and never stand in front of a ram/buck or enter a pen without an adult.
3. Routine care includes daily water/feed checks, hoof trimming by trained persons, deworming/vaccination only by veterinary/trained adults, and identification by ear tags/notching done humanely by trained adults.
4. Kids/lambs need colostrum (first milk) soon after birth for immunity, warmth and protection; weak newborns and difficult births are reported to adults/veterinary workers at once.

Feeding and grazing care:
1. Feed is grasses, legume forage, browse leaves, crop residues and small concentrate supplements for pregnant/lactating/growing animals, plus mineral lick and clean water.
2. Rotate grazing areas to let pasture regrow and break parasite life cycles; avoid grazing wet, heavily dunged areas where worm larvae thrive.
3. Tethering, where used, must allow shade, water and movement without strangling or sun exposure; free-roaming animals that destroy crops cause conflict and loss.
4. Wash hands after handling animals/manure; raw milk must be boiled/pasteurised before drinking.

**Labelled diagram (draw and label):** A labelled small-ruminant house plan: raised slatted floor, roof with overhang, ventilation gaps, fenced yard, feed trough, water trough, mineral lick, separate pen labelled SICK/PREGNANT, gate. Beside it goat browsing leaves labelled BROWSER and sheep grazing grass labelled GRAZER.

| Animal | Breed | Region/trait |
|---|---|---|
| Goat | West African Dwarf | South, small, hardy |
| Goat | Red Sokoto | North, meat and red skin |
| Goat | Sahel | Dry north, tall |
| Sheep | Yankasa | North, common |
| Sheep | Balami | North, very large |
| Sheep | Uda | North, large |
| Sheep | West African Dwarf | South, small, hardy |

Summary: Goats browse, sheep graze; Nigerian breeds suit different climates; dry housing, fencing, colostrum, rotation and adult-only health care keep small ruminants productive.

Practice:
1. Distinguish browsing and grazing with the animal for each.
2. Name two goat and two sheep Nigerian breeds with regions.
3. Why do newborn kids/lambs need colostrum quickly?
4. Give three housing requirements for goats/sheep.

Answers:
1. Goats browse leaves/shrubs; sheep graze short grasses.
2. Any valid from table.
3. It gives immunity, energy and warmth for survival.
4. Any three: dry ventilated shelter, raised floor in wet areas, strong fence, shade, troughs, separation pen.'),
(6, 'Cattle and pigs: breeds, products and management awareness', '["6", "Cattle and pigs: breeds, products and management awareness", "Identify Nigerian cattle/pig breeds, products and basic management, respecting cultural rules", "Breed/product chart; dairy hygiene discussion", "Breed pictures/charts"]', '- **Week 6 — Cattle and pigs: breeds, products and management awareness:** White Fulani, Sokoto Gudali, Muturu, Ndama cattle; milk/meat/draught; Large White, Landrace, Duroc pigs; housing, feeding, milk hygiene, cultural sensitivity. Activities: Breed/product chart; dairy hygiene discussion. Resources: Breed pictures/charts.', 'TOPIC: Cattle and pigs: breeds, products and management awareness

Meaning: Cattle are large ruminants kept for milk, meat, draught power, hides and manure. Pigs are fast-growing non-ruminants kept for pork where culturally and religiously acceptable.

Cattle breeds and products:
1. White Fulani (Bunaji) is the common zebu of the north, used for milk, meat and draught; Sokoto Gudali is a large beef/milk zebu; Muturu is a small humpless southern breed, hardy in tsetse areas; Ndama is trypanosome-tolerant and used in crossbreeding.
2. Products include milk, beef, hides, manure and draught power for ploughing/transport; cattle are also savings and status in pastoral communities.
3. Dairy hygiene: wash hands and udder, milk into clean covered containers, boil/pasteurise milk before drinking, and cool/store safely — raw milk can carry brucellosis and tuberculosis.
4. Cattle need large space, abundant forage/water, shade, fencing/herding and veterinary care; they are dangerous when frightened — students observe from behind fences, never approach bulls or cows with calves.

Pigs: knowledge with respect:
1. Common pig breeds are Large White and Landrace (white, prolific mothers) and Duroc (red, hardy, good meat); local pigs are hardy but slower growing.
2. Pigs are fed concentrates, kitchen wastes that are properly cooked (never raw swill containing meat, which spreads disease), forage and clean water; housing needs dry sleeping area, shade, wallow/cooling where suitable and strong fencing.
3. Pork is forbidden (haram) for Muslims and some others avoid it; pig keeping is therefore a school/family policy decision — knowledge is learnt by all, practical handling only where acceptable.
4. Pig manure and waste water smell strongly and pollute if unmanaged; siting away from homes/wells and composting manure are essential.

Management awareness:
1. Identification, weighing/condition scoring, breeding records and health calendars are kept by trained adults; students learn to read records and observe calmly.
2. Transport animals humanely with space, ventilation, water/rest on long journeys and no beating; slaughter is adult, regulated work — students do not slaughter animals.
3. Report sick animals, abortions, sudden deaths or mouth/foot sores to veterinary authorities immediately and keep people/animals away until advised.
4. Never buy animals of unknown health origin without veterinary advice; quarantine new animals before mixing with the herd/flock.

**Labelled diagram (draw and label):** Two labelled panels: (1) cow diagram labelled HUMP (zebu), UDDER, HORNS, with products MILK, BEEF, HIDE, MANURE, DRAUGHT around it and a milk-hygiene strip WASH HANDS/UDDER → CLEAN CONTAINER → BOIL/PASTEURISE; (2) pig pen plan labelled DRY SLEEPING AREA, FEED/WATER, SHADE, STRONG FENCE, MANURE COMPOST away from well.

| Animal | Breed | Use/trait |
|---|---|---|
| Cattle | White Fulani (Bunaji) | Milk, meat, draught, north |
| Cattle | Sokoto Gudali | Large beef/milk zebu, north |
| Cattle | Muturu | Small southern, hardy |
| Cattle | Ndama | Trypanosome-tolerant |
| Pig | Large White/Landrace | Prolific mothers |
| Pig | Duroc | Hardy, meat quality |

Summary: Cattle give milk, meat, draught, hides and manure; pigs grow fast where acceptable; milk hygiene, fencing, quarantine and reporting protect people and animals.

Practice:
1. Name three cattle products and two Nigerian breeds.
2. Why boil/pasteurise milk?
3. Why must raw meat swill never be fed to pigs?
4. What is quarantine for new animals?

Answers:
1. Milk, beef, hides, manure, draught (any three); any two breeds from table.
2. Raw milk can carry brucellosis/tuberculosis and other germs.
3. It spreads serious pig diseases; swill must be properly cooked and only where allowed.
4. Keeping them separate for observation/veterinary checks before mixing, to prevent disease introduction.'),
(7, 'Feeds and feeding: roughages, concentrates, pasture and water', '["7", "Feeds and feeding: roughages, concentrates, pasture and water", "Classify feeds, explain pasture/forage and plan simple feeding with clean water", "Feed classification with sealed samples/pictures; pasture plant identification", "Sealed feed samples, pasture pictures/charts"]', '- **Week 7 — Feeds and feeding: roughages, concentrates, pasture and water:** Roughages vs concentrates, energy/protein feeds, minerals/vitamins, grasses and legumes, hay/silage awareness, feed storage, water, feed conversion awareness, toxic feeds. Activities: Feed classification with sealed samples/pictures; pasture plant identification. Resources: Sealed feed samples, pasture pictures/charts.', 'TOPIC: Feeds and feeding: roughages, concentrates, pasture and water

Meaning: Feed is any material eaten by animals to supply nutrients. A ration is the amount of feed given to an animal in 24 hours; a balanced ration supplies energy, protein, minerals, vitamins and water in correct proportions.

Feed classification:
1. Roughages are bulky, fibrous feeds: grasses, legume forage, hay, silage, crop residues (stover, haulms); ruminants digest them well, poultry/pigs only in small amounts.
2. Concentrates are nutrient-dense feeds: energy concentrates (maize, sorghum, cassava products properly processed) and protein concentrates (soya, groundnut cake, cottonseed cake, fish meal).
3. Minerals (calcium, phosphorus, salt, trace elements) and vitamins are needed in small amounts; mineral licks/blocks supplement grazing animals.
4. Water is the most important nutrient: clean, cool water must be available always; animals eat less and produce less when water is dirty, hot or scarce.

Pasture and forage:
1. Pasture is land grown with grasses/legumes for grazing; good grasses include guinea grass, elephant (Napier) grass and Rhodes grass; legumes include centrosema, stylo and cowpea.
2. Legumes add protein and fix nitrogen in soil; grass–legume mixtures give better feed than grass alone.
3. Rotational grazing moves animals between paddocks so pasture rests, regrows and parasite larvae die off; overgrazing destroys pasture and exposes soil to erosion.
4. Hay is grass/legume cut and dried for dry-season feeding; silage is green forage preserved by fermentation in airtight pits/bags — both are adult-managed processes students observe.

Feeding practice and dangers:
1. Feed according to age, size, pregnancy/lactation and production; sudden feed changes cause digestive upset — introduce new feeds gradually under adult guidance.
2. Store feed dry, off the floor, in covered containers away from rats, chemicals and mould; mouldy, chemical-contaminated or rotten feed must never be fed.
3. Some plants/feeds are toxic: e.g. raw cassava peel in quantity (cyanide), mouldy groundnut (aflatoxin), poisonous weeds; urea and chemical additives are adult-only and dangerous if misused — students never handle them.
4. Feed conversion awareness: profit depends on how efficiently feed becomes eggs/meat/milk; wasting feed or overfeeding fat animals wastes money.

**Labelled diagram (draw and label):** A labelled feed-classification chart: FEEDS branching to ROUGHAGES (grass, hay, silage, residues) and CONCENTRATES (energy: maize; protein: soya/groundnut), with MINERALS/VITAMINS and WATER as separate essential boxes. Beside it a rotational-grazing diagram of four paddocks, animals in Paddock 1, others labelled RESTING/REGROWING.

| Feed class | Examples | Main nutrient |
|---|---|---|
| Roughage | Grass, hay, silage, stover | Fibre, bulk |
| Energy concentrate | Maize, sorghum | Energy |
| Protein concentrate | Soya, groundnut cake, fish meal | Protein |
| Mineral supplement | Salt lick, bone meal, oyster shell | Minerals |
| Water | Clean drinking water | All body processes |

Summary: Roughages feed ruminants, concentrates supply dense energy/protein, minerals and water complete the ration; pasture rotation, hay/silage and safe storage carry animals through seasons; toxic/mouldy feeds are never used.

Practice:
1. Classify maize, hay, soya and salt lick.
2. Why mix legumes with grasses in pasture?
3. What is rotational grazing and one benefit?
4. Name two dangerous feeds and the rule.

Answers:
1. Energy concentrate; roughage; protein concentrate; mineral supplement.
2. Legumes add protein and fix nitrogen, improving feed and soil.
3. Moving animals between paddocks; pasture regrows and/or parasite larvae die off.
4. Mouldy feed, raw cassava peel in quantity, poisonous weeds, chemical-contaminated feed (any two); never feed them, adults handle additives.'),
(8, 'Animal health: diseases, hygiene, biosecurity and zoonosis', '["8", "Animal health: diseases, hygiene, biosecurity and zoonosis", "Recognise signs of ill health, practise hygiene/biosecurity and report diseases correctly", "Health-sign observation chart; handwashing and footbath-awareness demonstration by adults", "Health posters, soap/water, footbath tray/disinfectant (adult-prepared), record book"]', '- **Week 8 — Animal health: diseases, hygiene, biosecurity and zoonosis:** Signs of health/ill health, poultry diseases (Newcastle, Gumboro, coccidiosis), PPR, foot-and-mouth awareness, parasites, vaccination/deworming by professionals, biosecurity, zoonosis and food safety. Activities: Health-sign observation chart; handwashing and footbath-awareness demonstration by adults. Resources: Health posters, soap/water, footbath tray/disinfectant (adult-prepared), record book.', 'TOPIC: Animal health: diseases, hygiene, biosecurity and zoonosis

Meaning: Animal health is the state of animals being free from disease and able to grow and produce normally. Biosecurity is the set of practices that prevent disease entering or spreading within a farm. A zoonosis is a disease that passes between animals and humans.

Signs of health and ill health:
1. Healthy animals are alert, eat/drink well, move freely, have bright eyes, smooth coat/feathers, normal droppings and steady growth/production.
2. Ill-health signs include dullness, isolation, loss of appetite, drooping wings/head, coughing/sneezing, diarrhoea, swollen joints/eyes, falling egg/milk production and sudden deaths.
3. Observe daily and record changes; early reporting saves animals and money — hiding disease spreads it.
4. Never touch, slaughter, sell or eat sick/dead animals; isolate sick animals where adults direct, wash hands, and call veterinary help.

Important diseases and parasites (awareness only):
1. Poultry: Newcastle disease (respiratory/nervous signs, high deaths) and Gumboro/infectious bursal disease (young chicks, immune damage) are prevented mainly by vaccination; coccidiosis (bloody droppings, poor growth) is prevented mainly by dry litter and hygiene. Keep all poultry houses clean and dry.
2. Goats/sheep: peste des petits ruminants (PPR) causes fever, mouth sores, diarrhoea and deaths; vaccination by veterinary teams is the main prevention.
3. Cloven-hoofed animals (cattle, sheep, goats and pigs): foot-and-mouth disease causes mouth/foot sores and drooling — report immediately, restrict movement and follow veterinary authority instructions; anthrax causes sudden death and is dangerous to humans — never open or touch a carcass suspected of anthrax, report at once.
4. Parasites: worms inside (poor growth, diarrhoea, anaemia) and ticks/lice/mites outside (itching, blood loss, disease spread); control is by adult/veterinary deworming, dipping/spraying, pasture rotation and clean housing — students never mix or apply chemicals.

Biosecurity, zoonosis and food safety:
1. Biosecurity: quarantine new animals, limit visitors, clean/disinfect equipment and houses between batches (adults handle chemicals), use a footbath or disinfectant mat at the farm gate (adults prepare and refresh it; students walk through only as directed), control rats/wild birds, dispose of dead animals as veterinary officers direct — never throw carcasses into streams/bush near homes.
2. Zoonoses include rabies (dog/cat bites — wash wound with soap/water and seek medical care immediately), brucellosis (raw milk, aborted materials), salmonella (eggs/poultry) and avian influenza (sick/dead birds — do not touch, report).
3. Food safety: cook meat/eggs thoroughly, boil/pasteurise milk, wash hands/utensils, separate raw meat from cooked food, and buy meat from inspected sources.
4. Vaccination and deworming calendars are planned with veterinary workers; records of dates, animals treated and withdrawal periods for milk/meat/eggs are kept by adults and obeyed.

**Labelled diagram (draw and label):** A labelled biosecurity farm gate diagram: QUARANTINE PEN for new animals, VISITOR LIMIT sign, CLEAN EQUIPMENT store, RAT/WILD-BIRD CONTROL, DEAD-ANIMAL REPORTING point, handwashing station labelled WASH HANDS; red arrows show disease kept OUT, green arrows show healthy animals/products moving safely.

| Disease | Animals | Key prevention |
|---|---|---|
| Newcastle | Poultry | Vaccination, hygiene |
| Gumboro (IBD) | Young chickens | Vaccination, clean houses |
| Coccidiosis | Poultry/rabbits | Dry litter, hygiene |
| PPR | Goats/sheep | Vaccination |
| Foot-and-mouth | Cattle etc. | Report, movement control |
| Rabies | Dogs/cats/humans | Vaccinate dogs, wound care + hospital |

Summary: Daily observation, hygiene, quarantine, vaccination by professionals and immediate reporting prevent disease; zoonosis rules — handwashing, safe milk/meat/eggs, never touching sick/dead animals — protect human health.

Practice:
1. List four signs of ill health in farm animals.
2. Match Newcastle, PPR and foot-and-mouth to animal groups.
3. What must never be done with sick/dead animals?
4. A dog bites a student. Immediate actions?

Answers:
1. Any four: dullness, appetite loss, isolation, coughing, diarrhoea, drooping, production drop, sudden deaths.
2. Poultry; goats/sheep; cattle (cloven-hoofed animals).
3. Never touch unnecessarily, slaughter, sell or eat them; report and follow veterinary direction.
4. Wash wound thoroughly with soap and running water and seek medical care immediately; report the dog to adults/authorities.'),
(9, 'Farm records, housing sanitation, manure and marketing', '["9", "Farm records, housing sanitation, manure and marketing", "Keep simple livestock records, manage manure safely and explain marketing and costing", "Record-book practice; simple enterprise costing exercise", "Record books, calculators, sample receipts (mock)"]', '- **Week 9 — Farm records, housing sanitation, manure and marketing:** Production/health/financial records, housing cleaning routine, manure composting and environmental care, costing, pricing, marketing channels, cooperative awareness. Activities: Record-book practice; simple enterprise costing exercise. Resources: Record books, calculators, sample receipts (mock).', 'TOPIC: Farm records, housing sanitation, manure and marketing

Meaning: Farm records are written accounts of animals, production, health, feed, expenses and sales. Marketing is all activities that move products from farm to buyer at a fair price, including grading, packaging, transport and selling.

Records that matter:
1. Animal records: births/hatching, purchases, deaths, sales, identification numbers, breeding dates and parentage.
2. Production records: daily eggs, milk litres, weights/growth, feed used; health records: vaccination/deworming dates and treatments by professionals.
3. Financial records: date, item, quantity, cost/income and balance; receipts are kept in a file/envelope in date order.
4. Records reveal truth: which animals lay/grow well, where money leaks, and whether the enterprise truly profits; memory alone deceives.

Housing sanitation and manure:
1. Clean houses regularly: remove wet litter/dung, repair leaks/fences, keep drainage flowing away from wells/streams, and rest/disinfect between batches under adult direction.
2. Manure is valuable fertiliser when composted: heap with dry bedding, cover, keep moist, turn by adults with gloves/tools, and use when dark, crumbly and odourless; fresh manure on vegetables eaten raw is unsafe.
3. Wash hands, boots and tools after manure work; cover cuts; keep manure heaps away from homes, wells and children''s play areas to reduce flies and germs.
4. Waste water and chemicals must never enter streams/wells; neighbours deserve clean air and water — good sanitation is good business.

Costing and marketing:
1. Cost per product = all expenses (animals, feed, housing share, health, transport, labour) divided by quantity produced; price must exceed cost for profit.
2. Example: 100 eggs cost ₦12,000 to produce in a period; cost per egg = ₦120; selling at ₦150 per egg gives ₦30 profit per egg before other charges. [Prices are teaching examples only — check current local prices.]
3. Grade and package neatly (clean egg trays, labelled weight/date), sell oldest stock first, and agree prices/weights honestly with buyers.
4. Marketing channels include farm-gate sales, local markets, shops, institutions and cooperatives; cooperatives help small farmers buy feed cheaper and sell stronger together.

**Labelled diagram (draw and label):** A labelled record-book page with columns DATE, ANIMAL/ITEM, IN, OUT, BALANCE and a health-record strip VACCINATION/DEWORMING DATES; beside it a manure-compost heap diagram labelled DRY BEDDING, COVER, MOIST, TURN (adult, gloves), FINISHED COMPOST, sited away from WELL and STREAM.

| Record | What is entered | Use |
|---|---|---|
| Animal | Births, deaths, sales, IDs | Track stock and breeding |
| Production | Eggs, milk, weights, feed | Measure performance |
| Health | Vaccination/deworming dates | Plan prevention |
| Financial | Costs, income, balance | Prove profit/loss |

Summary: Records prove performance and profit; sanitation and composted manure protect health and environment; costing before pricing and honest, graded marketing earn fair income.

Practice:
1. Name four record types and one use each.
2. 100 eggs cost ₦15,000 to produce. Cost per egg? Profit per egg at ₦200?
3. Give three manure-safety rules.
4. Why grade/package products neatly?

Answers:
1. Animal, production, health, financial — uses as in table.
2. ₦150 per egg; ₦50 profit per egg (teaching example).
3. Any three: compost before use, gloves/tools, wash hands/boots, away from wells/homes, no fresh manure on raw-eaten vegetables.
4. Buyers trust quality, pay fair prices and return; neat packaging reduces breakage/loss.'),
(10, 'Revision and practical demonstration', '["10", "Revision and practical demonstration", "Revise and demonstrate the term''s livestock knowledge, hygiene and record skills", "Practical demonstration stations; written revision", "Charts, record books, sealed feed samples, soap/water"]', '- **Week 10 — Revision and practical demonstration:** Revision of Weeks 1–9: classification, poultry, small livestock, goats/sheep, cattle/pigs, feeds, health/biosecurity, records/marketing. No new topic. Activities: Practical demonstration stations; written revision. Resources: Charts, record books, sealed feed samples, soap/water.', 'TOPIC: Revision and practical demonstration

Meaning: Revision is revisiting learnt work to fix it firmly in memory and show skills correctly under assessment conditions. In livestock farming, revision proves knowledge, hygiene discipline and honest records.

Knowledge revision:
1. Classification and importance; poultry types/systems/feeding/eggs/brooding; rabbits/snails/grasscutters; goat/sheep breeds and management.
2. Cattle/pig breeds and products with cultural respect; feeds (roughage/concentrate/pasture/water) and toxic-feed dangers.
3. Health: ill-health signs, Newcastle/Gumboro/coccidiosis, PPR, foot-and-mouth, parasites, biosecurity and zoonosis rules.
4. Records, sanitation, compost, costing and marketing with teaching-example prices checked against current local prices.

Practical demonstration:
1. Demonstrate handwashing, calm animal observation from safe positions, egg handling with clean eggs, feed identification from sealed samples/pictures and record-book entries.
2. Draw and label diagrams from memory: classification tree, poultry housing systems, brooding pen, hutch/snail pen, small-ruminant house, feed chart, biosecurity gate, compost heap.
3. Explain what students must never do: touch sick/dead animals, give injections/medicines/chemicals, handle sharp tools/disinfectants, eat raw eggs/milk/meat, or enter pens with dangerous animals.
4. Show costing calculations neatly with units (₦, eggs, litres, kg) and state assumptions.

Assessment readiness:
1. Marks reward correct knowledge, labelled diagrams, hygiene/safety discipline, neat records and honest calculations.
2. Written revision: definitions, breed/system/disease matching, feed classification, prevention tables and short explanations.
3. Bring record book, writing materials and closed shoes for practical areas; report illness, cuts or allergies before farm work.
4. After assessment, set one livestock skill target for next term, e.g. perfect egg records or pasture-plant identification.

**Labelled diagram (draw and label):** A labelled revision station map: CLASSIFICATION, POULTRY, SMALL LIVESTOCK, GOATS/SHEEP, CATTLE/PIGS, FEEDS, HEALTH/BIOSECURITY, RECORDS/MARKETING, with a central HANDWASHING station and safety sign NEVER TOUCH SICK/DEAD ANIMALS — REPORT.

| Area | Weeks | Show it by |
|---|---|---|
| Foundations/poultry | 1–3 | Classification, systems, eggs |
| Small/large stock | 4–6 | Breeds, housing, products |
| Feeds/health | 7–8 | Feed chart, prevention |
| Enterprise | 9 | Records, costing, compost |

Summary: Week 10 revises Weeks 1–9 through demonstration stations and written practice. No new topic is introduced.

Practice:
1. Classify goat, pig, chicken, rabbit and give one product each.
2. Compare deep litter and free-range systems.
3. State four biosecurity/zoonosis rules.
4. 30 eggs cost ₦4,500 to produce; selling price ₦200 each. Cost and profit per egg?

Answers:
1. Ruminant—meat/milk; non-ruminant—pork; poultry—eggs/meat; non-ruminant/small livestock—meat/manure.
2. Deep litter: housed, full feeding, control, capital/hygiene. Free-range: scavenging, low cost, higher losses.
3. Any four: quarantine, handwashing, report sick/dead, never eat sick/dead, boil milk/cook eggs-meat, limit visitors, safe carcass disposal by direction.
4. Cost ₦150; profit ₦50 per egg (teaching example).')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'livestock-farming' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'mathematics', 'Mathematics', 'mathematics', 2, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** Second Term progression is assumed after First Term foundations (whole numbers, place value, factors/multiples, basic fractions, directed-number introduction). If First Term coverage differed, re-sequence Weeks 1 and 9 before use.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing.\n- π is taken as 22/7 where radius is a multiple of 7, otherwise 3.142. Money examples use naira (₦).\n- Week 10 is revision only; no new topic.\n- BECE foundation: show working step by step, state units, and check reasonableness of every answer.\n- Content-only subject notes in plain language."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Fractions: operations with mixed numbers', '["1", "Fractions: operations with mixed numbers", "Number"]', '### Week 1 — Fractions: operations with mixed numbers
- Subtopics: equivalent fractions; lowest terms; improper ↔ mixed; add/subtract with unlike denominators; multiply; divide (invert and multiply); fraction of a quantity; order of operations with fractions.', '**TOPIC:** Adding, subtracting, multiplying and dividing fractions and mixed numbers.

#### Meaning
A fraction a/b means a parts out of b equal parts. The **numerator** (top) counts parts taken; the **denominator** (bottom) shows the size of each part. A **mixed number** combines a whole number and a fraction, e.g. 2⅓. An **improper fraction** has numerator ≥ denominator, e.g. 7/3.

#### Key conversions
- Mixed → improper: multiply whole by denominator, add numerator, keep denominator. 2⅓ = (2×3+1)/3 = 7/3.
- Improper → mixed: divide numerator by denominator. 17/5 = 3 remainder 2 → 3⅖.
- Lowest terms: divide top and bottom by their HCF. 12/18 = 2/3 (divide by 6).

#### Addition and subtraction
Denominators must be equal first. Use the LCM as common denominator.

**Worked example 1:** 2/3 + 3/4.
LCM of 3 and 4 is 12. 2/3 = 8/12; 3/4 = 9/12. Sum = 17/12 = **1⁵⁄₁₂**.

**Worked example 2:** 3½ − 1⅔.
3½ = 7/2 = 21/6. 1⅔ = 5/3 = 10/6. Difference = 11/6 = **1⁵⁄₆**.

#### Multiplication and division
Multiply numerators, multiply denominators; cancel common factors first where possible.
**Example 3:** 4/5 × 15/8 = (4×15)/(5×8) = 60/40 = **1½** (cancel: 4 with 8 → 1/2; 15 with 5 → 3/1; product 3/2).
Division: invert the second fraction and multiply (“keep, change, flip”).
**Example 4:** 5/6 ÷ 2/3 = 5/6 × 3/2 = 15/12 = **1¼**.
Fraction of a quantity: ⅜ of 64 = 64 ÷ 8 × 3 = **24**.
**Worked example 5 (order of operations):** 2/3 + 1/2 × 4/5. Multiplication first: 1/2 × 4/5 = 2/5. Then 2/3 + 2/5 = 10/15 + 6/15 = 16/15 = **1¹⁄₁₅**.

#### Summary points
- Add/subtract: common denominator first.
- Multiply: straight across, cancel first.
- Divide: invert second fraction, then multiply.
- Always simplify and convert improper answers to mixed numbers where suitable.

#### Practice exercises
1. 5/6 + 1/4 2. 2¼ − ⅔ 3. ⅔ × 9/10 4. 3/4 ÷ 3/8 5. ⅖ of 85

**Answers:** 1. 13/12 = 1¹⁄₁₂. 2. 19/12 = 1⁷⁄₁₂. 3. 18/30 = 3/5. 4. 3/4 × 8/3 = 2. 5. 34.'),
(2, 'Decimals, percentages, profit/loss and simple interest', '["2", "Decimals, percentages, profit/loss and simple interest", "Number"]', '### Week 2 — Decimals, percentages, profit/loss and simple interest
- Subtopics: decimal place value and operations; fraction–decimal–percentage conversion; percentage of a quantity; percentage increase/decrease; cost price, selling price, profit/loss percentage; discount; simple interest I = PRT/100.', '**TOPIC:** Decimal operations, percentages in money, and simple interest.

#### Meaning
A decimal expresses parts of a whole in tenths, hundredths, thousandths: 3.475 = 3 + 0.4 + 0.07 + 0.005. **Per cent** means “out of 100”: 35% = 35/100 = 0.35.

#### Conversion table
| Fraction | Decimal | Percentage |
|---|---|---|
| ½ | 0.5 | 50% |
| ¼ | 0.25 | 25% |
| ¾ | 0.75 | 75% |
| ⅕ | 0.2 | 20% |
| ⅛ | 0.125 | 12.5% |
| 1/10 | 0.1 | 10% |

Decimal ×/÷ by 10, 100, 1000 moves the point: 4.6 × 100 = 460; 73 ÷ 1000 = 0.073. Align decimal points for addition/subtraction: 5.25 + 3.8 = 9.05.

#### Percentage of a quantity; increase and decrease
**Example 1:** 15% of ₦24,000 = 15/100 × 24,000 = **₦3,600**.
**Example 2:** A price of ₦8,000 rises by 10%. Increase = ₦800; new price = **₦8,800**. (Or 110% of 8,000 = 8,800.)
Discount: 20% off ₦5,000 → discount ₦1,000, pay **₦4,000**.
**Example 2b (decrease):** A ₦5,000 price falls by 15%: decrease = ₦750; new price = **₦4,250**.

#### Profit and loss
Profit = selling price − cost price. Percentage profit is always on **cost price** unless stated otherwise.
**Example 3:** Bought for ₦3,600, sold for ₦4,500. Profit = ₦900. % profit = 900/3600 × 100 = **25%**.

#### Simple interest
I = PRT/100, where P = principal, R = rate % per year, T = time in years. Amount A = P + I.
**Example 4:** ₦50,000 at 8% for 2 years: I = 50,000 × 8 × 2 / 100 = **₦8,000**. Amount = **₦58,000**.

#### Summary points
- % means /100; convert freely between fraction, decimal, percentage.
- Percentage change is measured on the original value.
- Profit/loss % is on cost price.
- I = PRT/100; convert months to years (6 months = ½ year).
- Round answers to the accuracy asked (e.g. 1 decimal place or 2 significant figures); estimate first to check reasonableness.

#### Practice exercises
1. 0.375 as fraction and percentage. 2. 30% of 450. 3. Cost ₦12,000, sold ₦10,800: loss and % loss. 4. Simple interest on ₦20,000 at 5% for 3 years.

**Answers:** 1. 3/8; 37.5%. 2. 135. 3. Loss ₦1,200; 10%. 4. ₦3,000.'),
(3, 'Ratio, proportion, rate and scale', '["3", "Ratio, proportion, rate and scale", "Number"]', '### Week 3 — Ratio, proportion, rate and scale
- Subtopics: simplifying ratios; sharing in a ratio; direct proportion and unit rate; speed; map scale; inverse proportion awareness.', '**TOPIC:** Comparing quantities and scaling them fairly.

#### Meaning
A **ratio** compares quantities of the same kind, written a:b. Ratios have no units and are simplified by the HCF: 12:18 = 2:3 (divide both by 6). **Proportion** states two ratios are equal. A **rate** compares different kinds, e.g. speed in km/h.

#### Sharing in a ratio
**Example 1:** Share ₦84,000 in ratio 3:4:5.
Total parts = 12. One part = 84,000 ÷ 12 = ₦7,000. Shares: 3×7,000 = **₦21,000**; 4×7,000 = **₦28,000**; 5×7,000 = **₦35,000**. Check sum: 84,000 ✓.

#### Direct proportion and unit rate
**Example 2:** 4 books cost ₦2,000. One book = ₦500. Seven books = 7 × 500 = **₦3,500**.
Speed = distance ÷ time. **Example 3:** 180 km in 3 hours → **60 km/h**. Distance = speed × time; time = distance ÷ speed.

#### Map scale
Scale 1: 50,000 means 1 cm on map = 50,000 cm = 500 m in reality. Map distance 4 cm → real distance 4 × 500 m = **2,000 m = 2 km**. Always convert to the same unit before using a scale.

#### Inverse proportion (awareness)
When one quantity increases and the other decreases in step — more workers, fewer days for the same job: 4 workers take 6 days (24 worker-days); 8 workers take 24 ÷ 8 = **3 days**, assuming equal work rate.

#### Summary points
- Simplify ratios; keep order (a:b is not b:a).
- Sharing: total parts → value of one part → each share; check the sum.
- Unit rate method solves most proportion problems.
- Scale: convert units first.

#### Practice exercises
1. Simplify 45:60. 2. Share 360 in ratio 5:7. 3. A car travels 240 km in 4 h; find speed, and distance in 2½ h at that speed. 4. Scale 1 cm: 5 km; map distance 3.5 cm = ?

**Answers:** 1. 3:4. 2. 150 and 210. 3. 60 km/h; 150 km. 4. 17.5 km.'),
(4, 'Algebraic expressions: simplification and substitution', '["4", "Algebraic expressions: simplification and substitution", "Algebra"]', '### Week 4 — Algebraic expressions: simplification and substitution
- Subtopics: variables, terms, coefficients, constants; like terms; expanding brackets; factorising by common factor (introduction); substitution; forming expressions from words.', '**TOPIC:** Using letters for numbers and simplifying expressions.

#### Meaning
A **variable** is a letter standing for a number (x, a, n). A **term** is a number, variable, or product of them (3x, −5, xy). The **coefficient** is the number multiplying the variable (in 3x, coefficient 3). A **constant** is a term without a variable. **Like terms** have identical variables and powers: 3x and 5x are like; 3x and 3y, or 3x and 3x², are not.

Note: 3x means 3 × x; xy means x × y; x² means x × x.

#### Simplifying
Collect like terms: 4a + 3b − a + 2b = (4a − a) + (3b + 2b) = **3a + 5b**.
Expanding brackets: multiply every term inside by the term outside.
**Example 1:** 3(x + 4) = 3x + 12.
**Example 2:** 3(x + 4) − 2(x − 5) = 3x + 12 − 2x + 10 = **x + 22**. (Careful: −2 × −5 = +10.)
Factorising (reverse, common factor): 6x + 9 = **3(2x + 3)**.

#### Substitution
Replace the letter with its value, using brackets.
**Example 3:** If x = 4, find 3x² − 2x + 1 = 3(16) − 8 + 1 = 48 − 8 + 1 = **41**.
**Example 4:** If a = 5, b = 2, ab + a/b = 10 + 2.5 = **12.5**.

#### Forming expressions
| Words | Expression |
|---|---|
| A number increased by 7 | x + 7 |
| Five less than a number | x − 5 |
| Three times a number, then add 2 | 3x + 2 |
| Perimeter of rectangle length l, width w | 2(l + w) |
| Cost of n pens at ₦150 each | 150n naira |

#### Summary points
- Only like terms combine.
- Expand brackets term by term; watch signs.
- Substitute with brackets, then follow order of operations.
- “Less than” reverses order: 5 less than x is x − 5.

#### Practice exercises
1. Simplify 7p − 3q + 2p + q. 2. Expand 5(2y − 3). 3. Factorise 8m + 12. 4. If x = 3, evaluate 2x² + 5x − 4.

**Answers:** 1. 9p − 2q. 2. 10y − 15. 3. 4(2m + 3). 4. 18 + 15 − 4 = 29.'),
(5, 'Simple equations and word problems', '["5", "Simple equations and word problems", "Algebra"]', '### Week 5 — Simple equations and word problems
- Subtopics: balance method; one-step and two-step equations; equations with brackets; unknowns on both sides (simple); translating word problems; checking by substitution.', '**TOPIC:** Finding unknown values by keeping both sides balanced.

#### Meaning
An **equation** states two expressions are equal, e.g. 4x + 5 = 37. Solving means finding x. Whatever is done to one side must be done to the other (balance method); inverse operations undo each other (+ ↔ −, × ↔ ÷).

#### Worked examples
**Example 1 (two-step):** 4x + 5 = 37 → 4x = 37 − 5 = 32 → x = 32 ÷ 4 = **8**. Check: 4(8) + 5 = 37 ✓.
**Example 2 (brackets):** 3(x − 2) = 15 → 3x − 6 = 15 → 3x = 21 → x = **7**. Check: 3(5) = 15 ✓.
**Example 3 (both sides):** 5x + 3 = 2x + 18 → 5x − 2x = 18 − 3 → 3x = 15 → x = **5**. Check: LHS 28, RHS 28 ✓.
**Example 4 (fraction):** x/3 + 4 = 9 → x/3 = 5 → x = **15**.

#### Word problems
1. Let the unknown be x. 2. Translate words to an equation. 3. Solve. 4. Answer in words with units; check sense.
**Example 5:** A number increased by 9, then doubled, gives 50. 2(x + 9) = 50 → x + 9 = 25 → x = **16**. Check: (16+9)×2 = 50 ✓.
**Example 6:** Three identical books and a ₦200 pen cost ₦1,700. 3x + 200 = 1,700 → 3x = 1,500 → each book **₦500**.

#### Summary points
- Undo in reverse order: addition/subtraction first, then multiplication/division.
- Collect x terms on one side, numbers on the other.
- Always check by substitution.

#### Practice exercises
1. x + 13 = 29 2. 6x − 7 = 35 3. 2(x + 4) = 26 4. 7x = 3x + 24 5. Five times a number minus 3 is 42; find the number.

**Answers:** 1. 16. 2. 7. 3. 9. 4. 6. 5. 9 (5x = 45).'),
(6, 'Geometry: angles, triangles and polygons', '["6", "Geometry: angles, triangles and polygons", "Geometry"]', '### Week 6 — Geometry: angles, triangles and polygons
- Subtopics: angle types; angles on a straight line, around a point, vertically opposite; parallel lines and transversal angles; triangle angle sum and types; quadrilateral and polygon interior angles; labelled diagram descriptions.', '**TOPIC:** Angle facts and properties of triangles and polygons.

#### Meaning
An angle measures turn, in degrees (°). Types: acute (less than 90°), right (=90°), obtuse (greater than 90° but less than 180°), straight (=180°), reflex (greater than 180° but less than 360°).

**Labelled diagram description 1 (straight line):** Points A—O—B on a straight horizontal line, ray OC rising from O. Angles AOC and COB sit side by side on the line; together they make 180°.
**Labelled diagram description 2 (parallel lines):** Two horizontal parallel lines cut by a sloping transversal. Corresponding angles (same corner position at each line) are equal; alternate angles (Z-shape, inside) are equal; co-interior angles (C-shape, inside, same side) sum to 180°.

#### Angle facts
| Fact | Rule |
|---|---|
| On a straight line | Sum = 180° |
| Around a point | Sum = 360° |
| Vertically opposite | Equal |
| In a triangle | Sum = 180° |
| Quadrilateral interior | Sum = 360° |
| Polygon, n sides | Sum = (n − 2) × 180° |

**Example 1:** Angles on a straight line are 65° and x: x = 180 − 65 = **115°**.
**Example 2:** Triangle angles 50°, 60°, x: x = 180 − 110 = **70°**.
**Example 3:** Interior angle sum of a hexagon (6 sides): (6−2)×180 = **720°**. Each angle of a regular hexagon: 720 ÷ 6 = **120°**.
**Example 4 (parallel lines):** A transversal cuts parallel lines; a corresponding angle is 68°, so its pair y = **68°** (corresponding angles equal); the co-interior angle = 180 − 68 = **112°**.
**Example 5:** Exterior angle of a regular pentagon: 360 ÷ 5 = **72°**; interior = 180 − 72 = **108°**.

#### Triangles and quadrilaterals
Triangles by sides: equilateral (3 equal sides, angles 60° each), isosceles (2 equal sides, base angles equal), scalene (all different). By angles: acute, right-angled, obtuse.
Quadrilaterals: square (4 equal sides, 4 right angles), rectangle (opposite sides equal, 4 right angles), parallelogram (opposite sides parallel/equal, opposite angles equal), rhombus (4 equal sides, opposite angles equal), trapezium (one pair of parallel sides), kite (two pairs of adjacent equal sides).

#### Summary points
- State the angle fact used beside each step.
- Parallel-line angles: corresponding equal, alternate equal, co-interior supplementary.
- Polygon sum = (n−2)×180°; regular exterior = 360°÷n.

#### Practice exercises
1. Angles around a point: 90°, 120°, 80°, x. Find x. 2. Isosceles triangle, vertex angle 40°; find base angles. 3. Interior sum of an octagon. 4. Each interior angle of a regular pentagon.

**Answers:** 1. 70°. 2. (180−40)÷2 = 70° each. 3. 6×180 = 1,080°. 4. 108°.'),
(7, 'Mensuration: perimeter, area and volume', '["7", "Mensuration: perimeter, area and volume", "Mensuration"]', '### Week 7 — Mensuration: perimeter, area and volume
- Subtopics: perimeter; area of rectangle, square, triangle, parallelogram, trapezium, circle; circumference; composite shapes; volume of cuboid and cylinder; unit conversion.', '**TOPIC:** Measuring lengths around shapes, surfaces, and space occupied.

#### Meaning
**Perimeter** is total distance around a shape (cm, m). **Area** is surface covered (cm², m²). **Volume** is space occupied (cm³, m³; 1 litre = 1,000 cm³).

**Labelled diagram description (trapezium):** Two horizontal parallel sides, top a and bottom b, vertical dashed height h between them. Area = ½(a + b)h.
**Labelled diagram description (circle):** Centre O, radius r from O to edge, diameter d = 2r across through O, circumference C around the edge.

#### Formula table
| Shape | Perimeter/Circumference | Area/Volume |
|---|---|---|
| Rectangle l × w | 2(l + w) | Area = l × w |
| Square s | 4s | Area = s² |
| Triangle base b, height h | Sum of sides | Area = ½bh |
| Parallelogram base b, height h | Sum of all four sides | Area = bh |
| Trapezium parallel a, b, height h | Sum of all four sides | Area = ½(a+b)h |
| Circle radius r | C = 2πr | Area = πr² |
| Cuboid l × w × h | — | Volume = lwh |
| Cylinder radius r, height h | — | Volume = πr²h |

#### Worked examples
**Example 1:** Rectangle 12 cm × 7 cm: perimeter = 2(19) = **38 cm**; area = **84 cm²**.
**Example 2:** Triangle base 12 cm, height 9 cm: area = ½ × 12 × 9 = **54 cm²**.
**Example 3:** Circle radius 7 cm (π = 22/7): C = 2 × 22/7 × 7 = **44 cm**; area = 22/7 × 49 = **154 cm²**.
**Example 4:** Cuboid 8 × 5 × 4 cm: volume = **160 cm³**.
**Example 5:** Cylinder r = 7 cm, h = 10 cm: volume = 22/7 × 49 × 10 = **1,540 cm³ = 1.54 litres**.
**Example 6 (composite):** L-shape = 8×3 rectangle + 4×2 rectangle: area = 24 + 8 = **32 square units**. Split, calculate, add.
Unit conversion: 1 m = 100 cm; 1 m² = 10,000 cm²; 1 km = 1,000 m. Convert before calculating when units are mixed.

#### Summary points
- Height in area formulas is perpendicular height.
- State units: cm, cm², cm³ are different measures.
- Composite shapes: split into known shapes.

#### Practice exercises
1. Square side 9 cm: perimeter and area. 2. Trapezium a=6, b=10, h=4 cm: area. 3. Circle diameter 14 cm: circumference and area (π=22/7). 4. Cuboid 10×6×5 cm: volume.

**Answers:** 1. 36 cm; 81 cm². 2. ½×16×4 = 32 cm². 3. r=7: 44 cm; 154 cm². 4. 300 cm³.'),
(8, 'Statistics: tables, charts and averages', '["8", "Statistics: tables, charts and averages", "Statistics"]', '### Week 8 — Statistics: tables, charts and averages
- Subtopics: tally and frequency tables; bar charts; pie charts (angle = fraction × 360°); mean, median, mode, range; reading and interpreting data.', '**TOPIC:** Collecting, displaying and summarising data.

#### Meaning
**Data** are collected facts. A **frequency table** shows how often each value occurs (tally marks in groups of five). Charts display data so patterns can be seen.

#### Averages and spread
| Measure | Meaning | Method |
|---|---|---|
| Mean | Fair share | Total ÷ number of values |
| Median | Middle value | Order first; middle (or mean of two middles) |
| Mode | Most frequent | Highest frequency |
| Range | Spread | Highest − lowest |

**Example 1:** Scores 6, 8, 8, 10, 13. Mean = 45 ÷ 5 = **9**. Median = **8**. Mode = **8**. Range = 13 − 6 = **7**.
**Example 2:** Even count 2, 4, 7, 9: median = (4+7)/2 = **5.5**.

#### Bar charts
Equal-width bars, gaps between bars, labelled axes, scale starting at zero. Height represents frequency. A scale of 1 cm = 5 pupils: a 4 cm bar shows 20 pupils.

#### Pie charts
The circle is 360°. Sector angle = (frequency ÷ total) × 360°.
**Example 3:** In a class of 60, 15 chose football: angle = 15/60 × 360 = **90°** (a quarter circle).
Frequency table example — favourite fruit, 30 pupils: mango 12, orange 9, banana 6, pineapple 3. Pie angles: mango 12/30×360 = 144°; orange 108°; banana 72°; pineapple 36°. Check sum: 360° ✓.

#### Interpreting honestly
Ask: What is the scale? Does it start at zero? What is the sample size? A chart can mislead with a cut axis or unequal bar widths.

#### Summary points
- Order data before finding the median.
- Mean uses every value; mode may not exist or may be multiple.
- Pie angles must sum to 360°.

#### Practice exercises
Data: 5, 7, 7, 9, 12. 1. Mean. 2. Median. 3. Mode. 4. Range. 5. In a survey of 40 pupils, 10 chose red; pie angle?

**Answers:** 1. 40÷5 = 8. 2. 7. 3. 7. 4. 7. 5. 90°.'),
(9, 'Directed numbers, squares, square roots and coordinates', '["9", "Directed numbers, squares, square roots and coordinates", "Number / Geometry"]', '### Week 9 — Directed numbers, squares, square roots and coordinates
- Subtopics: number line; adding/subtracting/multiplying/dividing signed numbers; squares and square roots; Cartesian plane, ordered pairs, plotting points.', '**TOPIC:** Positive and negative numbers, powers, and positions on a grid.

#### Meaning
**Directed numbers** have sign: +5 (gain, above zero) and −5 (loss, below zero). On a number line, values increase to the right.
**Labelled diagram description (number line):** Horizontal line, zero at centre, positives to the right (+1, +2, +3…), negatives to the left (−1, −2, −3…), equal spacing.

#### Operations
- Adding: same signs add and keep sign; different signs subtract smaller from larger, keep sign of larger. −7 + 4 = **−3**; −7 + (−2) = **−9**.
- Subtracting: change to adding the opposite. 5 − (−3) = 5 + 3 = **8**; −4 − 6 = **−10**.
- Multiply/divide: same signs → positive; different signs → negative. (−6) × (−4) = **24**; (−18) ÷ 3 = **−6**; 5 × (−7) = **−35**.
Temperature example: 3°C falling by 8 degrees → 3 − 8 = **−5°C**.

#### Squares and square roots
Square: multiply a number by itself. 9² = 81; 12² = 144; 15² = 225; 20² = 400; 25² = 625.
Square root reverses squaring: √81 = 9; √144 = 12; √625 = 25. Estimate between squares: √50 lies between √49 = 7 and √64 = 8, closer to 7 (about 7.1).

#### Coordinates
**Labelled diagram description (Cartesian plane):** Horizontal x-axis, vertical y-axis, crossing at origin (0,0). Point (3, 2): move 3 right, then 2 up. Point (−2, 4): 2 left, 4 up. Order is always (x, y) — “along the corridor, up the stairs”.
Quadrants: (+,+), (−,+), (−,−), (+,−) going anticlockwise from top right.

#### Summary points
- Subtracting a negative is adding a positive.
- Same signs multiply/divide to positive; different signs to negative.
- Coordinates are (x, y), x first.

#### Practice exercises
1. −9 + 5 2. 7 − (−6) 3. (−8) × 4 4. √196 5. 13² 6. Quadrant of (−3, −5).

**Answers:** 1. −4. 2. 13. 3. −32. 4. 14. 5. 169. 6. Third quadrant (−,−).'),
(10, 'Revision: BECE-foundation mixed practice', '["10", "Revision: BECE-foundation mixed practice", "All strands"]', '### Week 10 — Revision: BECE-foundation mixed practice
- Subtopics: mixed number, algebra, geometry, mensuration and statistics problems from Weeks 1–9. No new topic.', '**TOPIC:** Mixed revision of Weeks 1–9. No new topic.

#### Revision map
| Area | Weeks | Core check |
|---|---|---|
| Fractions/decimals/% | 1–2 | Common denominator; % on original/cost |
| Ratio/rate/scale | 3 | One-part value; units |
| Algebra | 4–5 | Like terms; balance; check |
| Geometry/mensuration | 6–7 | Angle facts; formula + units |
| Statistics | 8 | Mean/median/mode; pie 360° |
| Directed numbers/coordinates | 9 | Sign rules; (x, y) |

#### Mixed practice (with answers)
1. ⅚ − ¼ = 10/12 − 3/12 = **7/12**.
2. 25% of ₦16,000 = **₦4,000**.
3. Share 45 in ratio 4:5 → **20 and 25**.
4. Simplify 3(x+2) + 2x = **5x + 6**.
5. Solve 2x − 9 = 21 → **x = 15**.
6. Triangle angles 90° and 35° → third = **55°**.
7. Rectangle 15 m × 6 m area = **90 m²**.
8. Mean of 12, 15, 18 = 45 ÷ 3 = **15**.
9. (−5) × (−9) = **45**.
10. Simple interest: ₦10,000 at 10% for 2 years = **₦2,000**.
11. (2/3 + 1/2) × 3/7 = 7/6 × 3/7 = **1/2**.

#### Summary points
- Show working; state units; check by substitution or estimation.
- Percentage base, ratio order, coordinate order and sign rules are the common error points.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS PHE, the state scheme, available facilities/equipment and the school timetable; game choices (e.g. volleyball vs basketball) should follow what the school can actually equip and supervise safely.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references are added.\n- **Health sensitivity:** puberty/menstruation and drug-education content is factual, age-appropriate and non-graphic; follow school policy and parental guidance, separate grouping where the school requires it, and refer personal questions to a trusted adult/school nurse. No student is asked to disclose personal health details in class.\n- **Medical safety:** fitness testing is for personal improvement, never public ranking/shaming; adapt activities for disability and medical conditions; stop exercise and seek help for chest pain, severe breathlessness, fainting or injury.\n- **Rules ceilings:** basic laws/rules only at JSS 1 — exact dimensions, net heights and officiating detail follow current federation rules if the school competes; this compass does not replace a rule book.\n- Week 10 is revision/practical challenge only — no new topic.\n- Confirm 112 and the state/local emergency numbers with the school before printing, and verify the current official subject title for PHE in the live NERDC portal (recent curriculum revisions have used related naming)."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Physical fitness: components, FITT and safe exercise', '["1", "Physical fitness: components, FITT and safe exercise", "Explain fitness components, apply FITT and warm up/cool down safely", "Warm-up/cool-down routine; simple personal fitness checks", "Open space, cones, stopwatch, mats, water"]', '- **Week 1 — Physical fitness: components, FITT and safe exercise:** Health-related and skill-related fitness, FITT principle, pulse, warm-up, cool-down, overload, progression, rest and recovery. Activities: Warm-up/cool-down routine; simple personal fitness checks. Resources: Open space, cones, stopwatch, mats, water.', 'TOPIC: Physical fitness: components, FITT and safe exercise

Meaning: Physical fitness is the ability of the body to carry out daily work and sport with energy, without undue tiredness, and with reserve for emergencies. Fitness is built gradually and lost when training stops.

Components of fitness:
1. Health-related components: cardiovascular endurance (heart/lungs keep going), muscular strength (maximum force), muscular endurance (repeating effort), flexibility (range of joint movement) and body composition (proportion of fat to lean tissue).
2. Skill-related components: agility (changing direction quickly), balance, coordination, power (strength with speed), speed and reaction time.
3. A footballer needs endurance, speed and agility; a gymnast needs flexibility, balance and strength — every sport mixes components differently.
4. Fitness is personal: compare yourself with your own past performance, never mock another student''s body or result.

The FITT principle and training rules:
1. FITT: Frequency (how often), Intensity (how hard), Time (how long) and Type (which activity) — change one element at a time.
2. Overload: the body improves only when asked to do slightly more than it is used to; progression: increase gradually, about small steps weekly, never sudden jumps.
3. Specificity: train the component you want to improve — running improves endurance, stretching improves flexibility.
4. Rest and sleep are part of training; muscles repair and grow stronger during recovery, and training through pain causes injury.

Warm-up, pulse and cool-down:
1. Warm up 5–10 minutes: gentle jogging/skipping, mobility circles, then stretches for muscles to be used; warm muscles stretch and work more safely.
2. Pulse is the heartbeat felt at the wrist (use two fingers, not the thumb) or at the side of the neck (press gently on one side only, never both sides at once); count beats in 15 seconds and multiply by four for beats per minute; pulse rises with exercise and falls with rest.
3. Cool down with slow walking and gentle stretching until breathing and pulse return near normal; do not sit down suddenly after hard exercise.
4. Stop and tell the teacher at once for chest pain, dizziness, wheezing, sharp pain or feeling faint; drink water before, during breaks and after exercise, especially in heat.

**Labelled diagram (draw and label):** A labelled fitness wheel: centre PHYSICAL FITNESS, inner ring HEALTH-RELATED (cardiovascular endurance, muscular strength, muscular endurance, flexibility, body composition), outer ring SKILL-RELATED (agility, balance, coordination, power, speed, reaction time). Beside it a pulse graph: REST → WARM-UP → EXERCISE → COOL-DOWN with rising then falling line.

| Component | Meaning | Simple check/activity |
|---|---|---|
| Cardiovascular endurance | Heart/lungs sustain activity | Steady run/walk test |
| Muscular endurance | Repeat effort many times | Curl-ups (knees bent, hands across chest) or press-ups in 1 minute |
| Flexibility | Joint range of movement | Sit-and-reach |
| Agility | Change direction quickly | Shuttle run |
| Balance | Stay steady | One-leg stand |

Summary: Fitness has health-related and skill-related components; FITT, overload, progression, specificity and rest govern improvement; warm-up, pulse awareness and cool-down keep exercise safe.

Practice:
1. List the five health-related fitness components.
2. What does FITT stand for?
3. Pulse count is 30 beats in 15 seconds. Beats per minute?
4. Why must progression be gradual?

Answers:
1. Cardiovascular endurance, muscular strength, muscular endurance, flexibility, body composition.
2. Frequency, Intensity, Time, Type.
3. 30 × 4 = 120 beats per minute.
4. Sudden increases overload tissues and cause injury; gradual steps let the body adapt.'),
(2, 'Athletics I: track events — sprints, middle distance and relays', '["2", "Athletics I: track events — sprints, middle distance and relays", "Perform sprint start and running technique, pace a middle-distance run and exchange a relay baton safely", "Start practice, sprint and relay practice, paced run", "Marked track/field, batons, whistle, stopwatch, cones"]', '- **Week 2 — Athletics I: track events — sprints, middle distance and relays:** Athletics meaning, sprint phases and crouch start commands, running technique, middle-distance pacing, relay changeover, track safety and officiating basics. Activities: Start practice, sprint and relay practice, paced run. Resources: Marked track/field, batons, whistle, stopwatch, cones.', 'TOPIC: Athletics I: track events — sprints, middle distance and relays

Meaning: Athletics is the sport of running, jumping and throwing events, often called the mother of sports because its skills underlie most other games. Track events are races run on a measured track or marked course.

Sprints and the start:
1. Sprints are short fast races (e.g. 100 m, 200 m, 400 m) run at or near maximum speed; lanes keep runners apart and each stays in their lane.
2. Crouch start commands: ''On your marks'' (hands behind line, knee down), ''Set'' (hips rise, still), then the gun (at school, the starter''s clap or whistle) — moving before the signal is a false start.
3. Sprint technique: drive out low, gradually rise upright, pump arms cheek-to-pocket, land on the forefoot, relax shoulders and run through the finish line, not to it.
4. Warm up thoroughly before sprinting; cold muscles tear easily, and sprinting on a wet or stony surface causes falls.

Middle distance and pacing:
1. Middle-distance races (e.g. 800 m, 1500 m) need speed with endurance; pacing means spreading effort so the finish is strong, not collapsing after a fast start.
2. Run tall and relaxed, breathe rhythmically, keep arms compact, and increase effort gradually over the final lap.
3. Tactics include staying in contact with the group, avoiding being boxed in, and timing the final sprint.
4. Students with asthma or medical conditions follow their plan and may walk/run intervals instead of continuous racing.

Relays:
1. A relay team of four runners each runs one leg carrying a baton; the baton must be exchanged inside the marked changeover zone.
2. The outgoing runner starts moving before receiving, looks forward and reaches back with a steady hand; the incoming runner calls and places the baton firmly — practice slowly first.
3. Dropping the baton: the runner who dropped it picks it up; the team must not obstruct others.
4. Relay success is teamwork: the fastest team with poor exchanges loses to a slower team with smooth exchanges.

**Labelled diagram (draw and label):** A labelled sprint-start sequence of three figures: ON YOUR MARKS (knee down, hands behind line), SET (hips raised), GO (driving out low). Beside it a relay changeover diagram: incoming runner with baton, outgoing runner reaching back, both inside a marked CHANGEOVER ZONE.

| Event type | Examples | Main demand |
|---|---|---|
| Sprint | 100 m, 200 m, 400 m | Maximum speed |
| Middle distance | 800 m, 1500 m | Speed + endurance, pacing |
| Relay | 4 × 100 m, 4 × 400 m | Speed + baton exchange |

Summary: Sprints demand explosive start and technique, middle distance demands pacing, relays demand practised baton exchanges in the zone — all on a checked surface after warm-up.

Practice:
1. State the three sprint start commands in order.
2. What is pacing?
3. Where must the baton be exchanged?
4. Who picks up a dropped baton?

Answers:
1. ''On your marks'', ''Set'', then the gun/starter''s signal (go).
2. Spreading effort evenly so the finish stays strong.
3. Inside the marked changeover zone.
4. The runner who dropped it.'),
(3, 'Athletics II: field events — jumps and throws', '["3", "Athletics II: field events — jumps and throws", "Perform long jump and a safe throw with correct phases and strict safety discipline", "Long-jump practice; shot/soft-implement throw practice in marked sector", "Sand pit or mats, measuring tape, shots/soft balls, cones, rake"]', '- **Week 3 — Athletics II: field events — jumps and throws:** Long jump phases, high jump awareness, shot put technique, throwing sector safety, measuring and recording results. Activities: Long-jump practice; shot/soft-implement throw practice in marked sector. Resources: Sand pit or mats, measuring tape, shots/soft balls, cones, rake.', 'TOPIC: Athletics II: field events — jumps and throws

Meaning: Field events are the jumping and throwing events of athletics, measured by distance or height rather than time. Every field event has phases — a planned sequence of movements that must be learnt in order.

Long jump:
1. Phases: approach run (fast, controlled, hitting the take-off board), take-off (one foot, drive knee and arms up), flight (tuck or hang position) and landing (both feet forward into sand, fall forward/sideways, never back onto hands).
2. A foul occurs if the toe crosses the front edge of the take-off board or the jumper walks back through the pit; measurement is from the board edge to the nearest mark in the sand.
3. Check the pit is raked, soft and free of stones/glass before every session; one jumper at a time, others wait behind the runway.
4. High jump awareness: jumpers clear a bar onto thick landing mats, using scissors technique at school level; never jump without proper mats or dive head-first.

Throws: shot put basics:
1. Shot put is a push, not a throw: the shot rests against the neck, the athlete turns/glides across the circle and pushes it out at an upward angle with a strong arm and leg drive.
2. The shot must land inside the marked sector; the athlete leaves the circle from the back half after the shot lands.
3. At JSS level use the correct light shot or a soft medicine ball; carry it cupped in the fingers, never overhead and never dropped on the feet; nobody but the thrower is in or near the circle until told — and never use stones or improvised heavy objects.
4. Javelin and discus are taught only with proper implements, cages/sectors and close supervision, or with foam training implements — never as free play.

Field-event safety and officiating:
1. Nobody stands in the landing sector or pit during a jump/throw; implements are carried back, never thrown back, and only on the official''s signal.
2. Warm up shoulders, legs and trunk before throwing/jumping; stop with sharp pain and report injuries at once.
3. Officials measure fairly, record every attempt, and call fouls honestly; athletes accept decisions respectfully.
4. Spectators stay behind marked lines; a thrown implement can kill — safety discipline is part of the event, not an extra.

**Labelled diagram (draw and label):** Two labelled diagrams: (1) long-jump runway → TAKE-OFF BOARD → flight arc → SAND PIT, phases labelled APPROACH, TAKE-OFF, FLIGHT, LANDING, with measurement line from board to nearest sand mark; (2) throwing circle with SECTOR lines, shot at neck labelled PUSH, and a NO-STANDING zone shaded in the sector.

| Event | Measured by | Foul example |
|---|---|---|
| Long jump | Distance board to nearest mark | Toe over board edge |
| High jump | Height of bar cleared | Knocking bar off |
| Shot put | Distance to landing mark in sector | Shot lands outside sector / leaving circle wrongly |

Summary: Jumps and throws follow phases; long jump is approach–take-off–flight–landing, shot put is a push from the neck; sectors, signals and supervision keep field events safe.

Practice:
1. List the four long-jump phases.
2. Why is shot put called a push?
3. Give three field-event safety rules.
4. From where to where is a long jump measured?

Answers:
1. Approach, take-off, flight, landing.
2. The shot is pushed from the neck with arm/leg drive, not thrown like a ball.
3. Any three: nobody in sector/pit, carry implements back on signal, checked pit, correct implements, spectators behind lines, warm up.
4. From the front edge of the take-off board to the nearest mark made in the sand.'),
(4, 'Ball games I: football — skills, positions and basic laws', '["4", "Ball games I: football — skills, positions and basic laws", "Pass, dribble, control and shoot a football and explain positions and basic laws", "Passing/dribbling circuits; small-sided games", "Footballs, cones, bibs, goals/cone goals, whistle"]', '- **Week 4 — Ball games I: football — skills, positions and basic laws:** Football skills (passing, control, dribbling, shooting, heading caution), positions and formations, basic laws: offside awareness, fouls, throw-in, goal kick, corner, penalty. Activities: Passing/dribbling circuits; small-sided games. Resources: Footballs, cones, bibs, goals/cone goals, whistle.', 'TOPIC: Ball games I: football — skills, positions and basic laws

Meaning: Football (soccer) is an invasion game in which two teams of eleven try to score by kicking the ball into the opponents'' goal while protecting their own. It is Nigeria''s most loved game, played from street corners to the Super Eagles and Super Falcons.

Basic skills:
1. Passing with the inside of the foot is most accurate; lock the ankle, strike the middle of the ball and follow through towards your teammate.
2. Control (trapping) cushions the ball with foot, thigh or chest so it drops close; a first touch away from pressure creates space.
3. Dribbling keeps the ball close with small touches, head up to see teammates and opponents; change pace/direction to beat a defender.
4. Shooting uses the instep for power, body over the ball to keep it low; heading, if taught, uses the forehead with neck firm and is kept limited and age-appropriate — never head a hard, wet or over-inflated ball.

Positions and teamwork:
1. Goalkeeper guards the goal and may handle the ball inside the penalty area; defenders protect the goal, midfielders link defence and attack, forwards create and score goals.
2. A formation such as 4-4-2 describes defenders–midfielders–forwards; whatever the formation, players keep width in attack and compactness in defence.
3. Teamwork beats solo dribbling: pass and move into space, communicate by name, and track back when possession is lost.
4. Respect teammates, opponents and officials; celebrate without mocking, and accept substitutions gracefully.

Basic laws and safety:
1. A goal is scored when the whole ball crosses the goal line between the posts; a match is two halves, and the referee''s decision is final during play.
2. Offside awareness: an attacker generally must have at least two opponents (usually goalkeeper and one defender) between them and the goal when the ball is played to them, in the opponents'' half.
3. Restarts: throw-in (both hands, from behind head, feet on ground) when ball crosses touchline; corner kick or goal kick when it crosses goal line; penalty kick for a foul by defenders inside their penalty area.
4. Dangerous play — high foot near a head, sliding tackle from behind, pushing — is a foul; shin guards, correct boots/trainers, no jewellery and a checked pitch prevent injuries.

**Labelled diagram (draw and label):** A labelled football pitch: halfway line, centre circle, penalty areas, goals, corner arcs; players marked GK, 4 DEFENDERS, 4 MIDFIELDERS, 2 FORWARDS in 4-4-2; arrows show pass-and-move. A small inset shows inside-foot pass: locked ankle, contact point, follow-through.

| Restart | When | Taken from |
|---|---|---|
| Throw-in | Ball over touchline | Where it crossed, both hands |
| Corner kick | Defender last touches over own goal line | Corner arc |
| Goal kick | Attacker last touches over goal line | Goal area |
| Penalty kick | Defensive foul in penalty area | Penalty spot |

Summary: Football skill is passing, control, dribbling and shooting used for the team; positions organise defence, midfield and attack; basic laws and safe play protect players and the game.

Practice:
1. Why is inside-foot passing most accurate?
2. What does 4-4-2 mean?
3. When is a penalty kick awarded?
4. Explain offside in simple words.

Answers:
1. The flat inside surface gives a larger, controlled contact area.
2. Four defenders, four midfielders, two forwards (plus goalkeeper).
3. For a foul by the defending team inside their own penalty area.
4. An attacker in the opponents'' half generally needs at least two opponents between them and the goal when the ball is played to them.'),
(5, 'Ball games II: volleyball and net games', '["5", "Ball games II: volleyball and net games", "Serve, pass and set a volleyball and explain rally scoring and rotation", "Serve/pass/set practice; small-sided volleyball", "Volleyballs (soft training balls), net/rope, court markings, whistle"]', '- **Week 5 — Ball games II: volleyball and net games:** Volleyball skills (underarm serve, forearm pass/dig, overhead set, spike awareness), rotation, rally scoring, faults; net-game comparison with table tennis/badminton awareness. Activities: Serve/pass/set practice; small-sided volleyball. Resources: Volleyballs (soft training balls), net/rope, court markings, whistle.', 'TOPIC: Ball games II: volleyball and net games

Meaning: Volleyball is a net game in which two teams of six, separated by a high net, try to ground the ball on the opponents'' court while preventing it grounding on theirs, using at most three touches per side.

Basic skills:
1. Underarm serve: hold the ball in one hand, swing the other arm like a pendulum and strike with the heel of the hand, aiming over the net into court.
2. Forearm pass (dig): join forearms into a flat platform, knees bent, and lift the ball with the legs towards the setter — do not swing the arms wildly.
3. Overhead set: fingers spread above the forehead, push the ball up softly with fingertips so an attacker can spike (smash) it down; blocking at the net stops spikes.
4. Ball must not be caught or held; touches are brief, and the same player may not touch twice in succession (except after a block).

Scoring, rotation and faults:
1. Rally scoring: every rally wins a point for one team; sets are usually played to 25 points, needing a two-point lead, and a deciding fifth set to 15.
2. When a team wins back the serve (side-out), its players rotate one position clockwise before serving; serving out of rotation is a fault.
3. Faults include serving into the net/out, touching the net, crossing under the net into opponents'' space, and four touches; a ball landing outside the court lines (lines are in) loses the rally.
4. Call ''mine'' loudly to avoid collisions, keep eyes on the ball, and never run under the net chasing a ball into the other court.

Net games compared:
1. Table tennis uses a small ball and bat on a table with a low net; badminton uses a shuttlecock that must not touch the ground and is hit with a racket over a net.
2. All net games share skills: ready position, footwork to the ball/shuttle, placement into space and quick recovery.
3. Choose games the school can equip safely; soft training volleyballs protect young wrists and faces while technique is learnt.
4. Respect officials and opponents, shake hands after matches, and care for nets, bats and balls so equipment lasts.

**Labelled diagram (draw and label):** A labelled volleyball court viewed from above: net across the middle, centre line, attack lines, six player positions numbered for ROTATION with clockwise arrows; beside it three skill figures labelled UNDERARM SERVE, FOREARM PASS (platform), OVERHEAD SET (fingertips).

| Skill | Purpose | Key point |
|---|---|---|
| Serve | Start rally, score directly | Pendulum swing, heel of hand |
| Forearm pass | Receive serve/spike | Flat platform, use legs |
| Set | Prepare attack | Fingertips above forehead |
| Spike | Attack to ground ball | Jump, hit down into court |

Summary: Volleyball is three touches — pass, set, spike — over a net, with rally scoring to 25 and clockwise rotation; communication and net discipline prevent collisions and faults.

Practice:
1. How many touches may a team use before sending the ball over?
2. Explain rally scoring and set target.
3. When does a team rotate, and which way?
4. Name two volleyball faults.

Answers:
1. Three.
2. Every rally scores a point; sets usually to 25 with a two-point lead, deciding fifth set to 15.
3. When it wins back the serve; one position clockwise.
4. Any two: serve into net/out, net touch, four touches, double touch, crossing under net; ball out loses the rally.'),
(6, 'Traditional games, dance-fitness and recreational activities', '["6", "Traditional games, dance-fitness and recreational activities", "Play Nigerian traditional games and explain recreation, leisure and their health value", "Traditional games circuit; dance-fitness routine", "Local game materials as available, music, open space"]', '- **Week 6 — Traditional games, dance-fitness and recreational activities:** Traditional games (e.g. suwe/hopscotch, ten-ten, ayo, langa, wrestling awareness), recreation and leisure, dance-fitness, outdoor safety. Activities: Traditional games circuit; dance-fitness routine. Resources: Local game materials as available, music, open space.', 'TOPIC: Traditional games, dance-fitness and recreational activities

Meaning: Recreation is enjoyable activity done in leisure time to refresh body and mind. Traditional games are games handed down within a community, carrying its language, counting, songs and values.

Nigerian traditional games:
1. Suwe (hopscotch) develops hopping, balance and accuracy throwing a marker into numbered boxes without touching lines.
2. Ten-ten is a rhythmic leg game, often played by girls but open to any student, in pairs or groups to clapping and songs, developing coordination and timing; names and rules vary by community.
3. Ayo (mancala) is a board game of seeds/stones in pits, developing counting and strategy; it is played seated and suits all fitness levels.
4. Langa is a local hopping/chasing game (confirm its local name and rules with elders before teaching); traditional wrestling is taught only with trained supervision, mats and matched partners — never as unsupervised fighting.

Recreation and health:
1. Active recreation — walking, dancing, cycling where safe, swimming where supervised, games — strengthens heart, muscles and bones and reduces stress.
2. Leisure must be balanced with study, sleep and chores; endless screen time without movement harms eyes, posture, sleep and fitness.
3. Dance-fitness combines music, rhythm and aerobic movement; intensity is adjusted by step size and arm movement so everyone can join.
4. Outdoor recreation needs sun/heat care: water, shade breaks, hats where allowed, and never swim alone or in unknown water.

Fair play and inclusion:
1. Agree rules before starting, take turns, accept losing gracefully and congratulate winners — traditional games teach community values as much as skill.
2. Adapt games so students with disability or low fitness have real roles: scorer, caller, ayo player, dance leader; group dance and dance-fitness follow school and religious expectations (single-sex groups or full dress where the school directs), and no student is forced to dance.
3. Care for shared materials and the playing area; leave the field cleaner than you met it.
4. Record games from elders respectfully, with permission, to preserve cultural heritage for younger students.

**Labelled diagram (draw and label):** Three labelled panels: (1) suwe court with numbered boxes and marker, player hopping on one foot; (2) ayo board with two rows of pits and seeds, arrows showing sowing direction; (3) dance-fitness group in formation with music notes, labelled WARM-UP, MAIN ROUTINE, COOL-DOWN.

| Game | Develops | Played how |
|---|---|---|
| Suwe | Balance, hopping, accuracy | Marker + numbered boxes |
| Ten-ten | Rhythm, coordination | Paired leg movements to song/claps |
| Ayo | Counting, strategy | Seeds sown around pits |
| Dance-fitness | Endurance, rhythm | Music-led aerobic steps |

Summary: Traditional games preserve culture while building fitness and thinking skills; active recreation balances study and screens; fair play and inclusion let everyone benefit.

Practice:
1. Name three Nigerian traditional games and one skill each develops.
2. Define recreation and leisure.
3. Give two outdoor recreation safety rules.
4. How can a student who cannot run be included?

Answers:
1. Any three valid, e.g. suwe—balance, ten-ten—coordination, ayo—strategy.
2. Leisure is free time; recreation is enjoyable refreshing activity done in it.
3. Any two: water/shade in heat, never swim alone/unknown water, checked surface, supervision.
4. Real roles such as scorer, caller, ayo player or dance leader; adapted games.'),
(7, 'Health I: personal and environmental health; communicable diseases', '["7", "Health I: personal and environmental health; communicable diseases", "Practise hygiene and explain how communicable diseases spread and are prevented", "Handwashing demonstration; school environment inspection walk", "Soap, water, posters, waste bins"]', '- **Week 7 — Health I: personal and environmental health; communicable diseases:** Personal hygiene, environmental sanitation, water and food safety, disease transmission routes, malaria, cholera/typhoid, tuberculosis, measles, immunisation, non-communicable awareness. Activities: Handwashing demonstration; school environment inspection walk. Resources: Soap, water, posters, waste bins.', 'TOPIC: Health I: personal and environmental health; communicable diseases

Meaning: Health is complete physical, mental and social well-being, not merely absence of disease. A communicable disease is one that spreads from person to person, or through water, food, air, insects or contact.

Personal and environmental health:
1. Bathe daily, brush teeth twice daily, wash hands with soap after toilet, before eating and after handling waste or animals; keep nails short and clothes clean.
2. Environmental sanitation: dispose of refuse in bins, keep drains flowing, clear stagnant water, use toilets properly and never defecate in the open.
3. Safe water: drink treated/boiled/filtered water from covered containers, use a clean cup, and never dip dirty hands into stored water.
4. Food safety: wash hands and raw foods, cook thoroughly, cover cooked food from flies, and reheat leftovers properly; buy food from clean vendors.
5. On school environment inspection walks do not pick waste with bare hands — use gloves, a stick or a bin bag; do not touch broken glass, sharp objects, open drains or stagnant water, and report overflowing toilets, refuse or stagnant water to the teacher.

How diseases spread and prevention:
1. Malaria spreads by female Anopheles mosquito bites: sleep under insecticide-treated nets, clear stagnant water, screen windows and seek testing/treatment early for fever.
2. Cholera and typhoid spread through contaminated water/food and dirty hands: safe water, handwashing, toilets and food hygiene break the chain.
3. Tuberculosis and measles spread through air droplets from coughs/sneezes: cover coughs, ventilate rooms, complete immunisation and seek care for persistent cough.
4. Immunisation trains the body to resist diseases such as measles, polio, tuberculosis and tetanus; keep immunisation cards and complete every dose.

Non-communicable conditions awareness:
1. Hypertension (high blood pressure), diabetes and asthma are not caught from another person; they are managed with medical care, healthy food, activity and avoiding tobacco/alcohol.
2. Sickle cell disease is inherited, not contagious; students with it need water, rest, warmth and prompt care for pain crises — never tease or exclude them.
3. Know your health facts from health workers, not rumours; report illness early to parents/teachers instead of hiding it.
4. A clean school environment is everyone''s duty: prefects, cleaners and every student share responsibility.

**Labelled diagram (draw and label):** A labelled ''chain of infection'' diagram: GERMS → WATER/FOOD, AIR DROPLETS, MOSQUITO, DIRTY HANDS → NEW PERSON, with red break marks labelled SAFE WATER, COVER COUGH, TREATED NET, HANDWASHING WITH SOAP, IMMUNISATION showing where each chain is broken.

| Disease | Spread by | Prevention |
|---|---|---|
| Malaria | Mosquito bite | Treated nets, clear stagnant water |
| Cholera | Contaminated water/food | Safe water, handwashing, toilets |
| Typhoid | Contaminated water/food | Food/water hygiene, handwashing |
| Measles | Air droplets | Immunisation, cover coughs |
| Tuberculosis | Air droplets | Ventilation, early treatment |

Summary: Hygiene, sanitation, safe water/food and immunisation break disease chains; malaria, cholera, typhoid, measles and TB each have a route that prevention blocks; non-communicable conditions need care, not fear.

Practice:
1. Match malaria, cholera and measles to their spread routes.
2. List four critical handwashing times.
3. Why complete immunisation doses?
4. Is sickle cell disease contagious? What does a student with it need?

Answers:
1. Malaria—mosquito; cholera—contaminated water/food; measles—air droplets.
2. After toilet, before eating, after waste/animals, before food preparation (any four valid).
3. Full protection needs every scheduled dose; partial doses may not protect.
4. No, it is inherited; water, rest, warmth and prompt care for pain.'),
(8, 'Health II: nutrition, adolescence and puberty hygiene', '["8", "Health II: nutrition, adolescence and puberty hygiene", "Plan a balanced diet for an adolescent and practise puberty hygiene with confidence", "Balanced-plate planning with local foods; hygiene discussion per school policy", "Food charts/pictures, balanced-plate diagram"]', '- **Week 8 — Health II: nutrition, adolescence and puberty hygiene:** Nutrient classes, balanced diet with Nigerian foods, adolescent needs (iron, calcium, energy), hydration, food hygiene, puberty changes, menstruation hygiene, body respect and trusted adults. Activities: Balanced-plate planning with local foods; hygiene discussion per school policy. Resources: Food charts/pictures, balanced-plate diagram.', 'TOPIC: Health II: nutrition, adolescence and puberty hygiene

Meaning: Nutrition is the process by which food is taken in and used for growth, energy, repair and protection. A balanced diet contains all nutrient classes in the right amounts for age and activity. Adolescence is the stage between childhood and adulthood, beginning with puberty.

Nutrients and the balanced plate:
1. Carbohydrates (yam, rice, garri, bread) give energy; proteins (beans, egg, fish, meat, milk, soya) build and repair the body.
2. Fats and oils give concentrated energy — use in moderation; vitamins and minerals from fruits/vegetables protect against disease; fibre aids digestion and water carries nutrients and cools the body.
3. A balanced plate: about half vegetables/fruits, a quarter starchy food, a quarter protein food, plus water; vary local foods across the week.
4. Deficiency harms growth: too little protein can cause kwashiorkor, too little iron causes anaemia (weak blood, tiredness), too little iodine causes goitre.

Adolescent nutrition and habits:
1. Growing adolescents need extra energy, protein, iron (blood building, especially for girls after menstruation begins) and calcium (bones: milk, fish with bones, leafy greens).
2. Eat breakfast before school for concentration; limit sugary drinks, very salty and fatty snacks; do not skip meals to chase a body shape — bodies grow at different rates and all deserve respect.
3. Drink clean water through the day, more in heat and sport; wash fruits/vegetables and hands before eating.
4. Persistent tiredness, weight loss, or worries about eating/body image should be told to a parent, teacher or health worker — help exists and is confidential.

Puberty and hygiene:
1. Puberty usually begins between about 8 and 14 years (girls often a little earlier than boys): growth spurt, body hair, sweat glands become active, voice deepens in boys, breasts develop and menstruation begins in girls; timing differs for everyone and teasing is wrong.
2. Bathe daily, wash underarms/genital area with water (mild soap externally), wear clean underwear daily, and use deodorant only as parents allow; change out of sweaty sportswear.
3. Menstruation is normal and healthy: use clean pads or a clean cloth that is washed with soap, dried in the sun and ironed, change every few hours, wash hands before/after, wrap and dispose of used pads in bins (never flush where it blocks toilets), and track dates privately.
4. Severe period pain, very heavy bleeding, discharge with itching/odour, or any worry about body changes: tell a trusted adult, school nurse or health worker. Respect others'' privacy, boundaries and ''no'' — nobody may touch your private parts or ask for private photos; tell a trusted adult immediately if this happens.

**Labelled diagram (draw and label):** Two labelled diagrams: (1) balanced plate divided HALF vegetables/fruits, QUARTER starchy foods, QUARTER protein foods, with a glass of WATER beside it and Nigerian food examples in each section; (2) puberty hygiene kit labelled SOAP, CLEAN UNDERWEAR, PADS, WRAPPED DISPOSAL, HANDWASHING.

| Nutrient | Function | Nigerian sources |
|---|---|---|
| Carbohydrate | Energy | Yam, rice, garri, maize |
| Protein | Growth and repair | Beans, egg, fish, soya, milk |
| Iron (mineral) | Blood building | Meat, beans, leafy greens |
| Calcium (mineral) | Bones and teeth | Milk, small fish, greens |
| Vitamins | Protection | Fruits, vegetables |

Summary: Adolescents need balanced local meals with enough energy, protein, iron and calcium; puberty changes are normal, hygiene and menstrual care keep students healthy and confident, and trusted adults help with worries.

Practice:
1. Draw/describe a balanced plate with Nigerian foods.
2. Why do adolescent girls especially need iron?
3. Give three menstruation hygiene rules.
4. What should a student do if asked for private photos or touched inappropriately?

Answers:
1. Half vegetables/fruits, quarter starchy (e.g. yam/rice), quarter protein (e.g. beans/fish), plus water.
2. Menstruation loses blood/iron; iron prevents anaemia.
3. Any three: clean pads/cloth changed regularly, handwashing, wrapped bin disposal, daily bathing/clean underwear.
4. Refuse, leave if possible, and tell a trusted adult immediately.'),
(9, 'Safety, first aid and drug-abuse prevention', '["9", "Safety, first aid and drug-abuse prevention", "Give basic first aid for common sport/school injuries and refuse harmful substances confidently", "First-aid demonstrations on models/partners without real injury; refusal role-play", "First-aid kit, bandages, cold pack, posters"]', '- **Week 9 — Safety, first aid and drug-abuse prevention:** First-aid principles, bleeding, sprains (rest/ice/compression/elevation), heat exhaustion, fainting, asthma awareness, fractures; tobacco, alcohol, cannabis, tramadol/codeine misuse, refusal skills and help routes. Activities: First-aid demonstrations on models/partners without real injury; refusal role-play. Resources: First-aid kit, bandages, cold pack, posters.', 'TOPIC: Safety, first aid and drug-abuse prevention

Meaning: First aid is the immediate help given to an injured or suddenly ill person before professional medical care. Drug abuse is using a substance in a way that harms health, learning and behaviour, including misuse of medicines.

First-aid principles:
1. Stay calm, keep yourself safe, shout for an adult/teacher and send for help; check response and breathing, and do not move a person with suspected neck/back injury unless in danger.
2. Bleeding: press firmly with a clean cloth/gloved hand, raise the part if possible, bandage, and seek care if bleeding is heavy, deep or does not stop.
3. Sprains/strains: Rest the part, Ice with a cold pack through cloth, Compression bandage (not too tight), Elevation above heart level; no heat, massage or ''running it off'' on the day.
4. Fracture: support/immobilise in the position found, do not straighten, keep the person warm and get medical help; burns: cool under clean running water at least 10 minutes, cover loosely, never apply toothpaste, oil or herbs.
5. When practising first aid on a partner: work gently, never press or bandage the neck/throat or eyes, check every bandage is not too tight, apply cold packs only through cloth, and ask before touching a classmate.

Heat, fainting and asthma:
1. Heat exhaustion signs: headache, dizziness, nausea, heavy sweating, weakness — move to shade, loosen clothing, cool with wet cloth/fanning, give small sips of water if fully conscious, and seek help; confusion or hot dry skin is an emergency.
2. Fainting: lay the person flat, raise legs if no injury, loosen tight clothing, keep airway clear, give nothing by mouth until fully recovered.
3. Asthma attack: sit the person upright, help them use their own inhaler as prescribed, loosen clothing, stay calm and seek urgent help if breathing does not ease.
4. Know where the first-aid kit and school nurse/nearest clinic are; record what happened and inform parents. Nigeria emergency number: 112.

Harmful substances and refusal:
1. Tobacco, alcohol, cannabis (igbo, also called weed), and misuse of tramadol, codeine syrup and other drugs damage the brain, lungs, heart, learning and behaviour, and can cause addiction, accidents and death.
2. Medicines are taken only as prescribed/directed by health workers/parents, in the right dose, never shared and never bought from hawkers.
3. Refusal skills: say a firm ''No'', give a short reason or none, suggest another activity, leave the place, and tell a trusted adult; true friends respect refusal.
4. A student already using substances needs help, not shame: tell a trusted adult, school counsellor or health worker early — treatment and support exist.

**Labelled diagram (draw and label):** A labelled first-aid flow chart: CHECK DANGER → SHOUT FOR ADULT → RESPONSE/BREATHING → TREAT (bleeding pressure / R.I.C.E. / cool burn / shade and cool) → SEND FOR MEDICAL HELP. Beside it a sprained ankle diagram labelled REST, ICE (through cloth), COMPRESSION, ELEVATION.

| Emergency | First aid | Do not |
|---|---|---|
| Bleeding | Firm pressure, raise, bandage | Remove soaked cloth layers |
| Sprain | Rest, ice, compression, elevation | Heat or massage same day |
| Burn | Cool running water 10+ minutes | Toothpaste, oil, herbs |
| Heat exhaustion | Shade, cool, sip water | Continue playing in heat |
| Fracture | Immobilise as found | Straighten the limb |

Summary: First aid is calm, safe, immediate help — pressure for bleeding, R.I.C.E. for sprains, cooling for burns/heat, immobilising fractures — followed by medical care; harmful substances are refused firmly and help is sought early.

Practice:
1. What does R.I.C.E. stand for and when is it used?
2. How long should a burn be cooled, and with what?
3. Give three signs of heat exhaustion and the first actions.
4. State a firm refusal and two follow-up steps.

Answers:
1. Rest, Ice, Compression, Elevation — for sprains/strains.
2. At least 10 minutes under clean running water.
3. Any three signs; shade, loosen clothing, cool, sip water if conscious, seek help.
4. E.g. ''No, I don''t do that''; leave the place and tell a trusted adult.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Revise and demonstrate the term''s fitness, athletics, games and health learning", "Practical challenge circuit; written revision", "All term equipment, first-aid kit, water"]', '- **Week 10 — Revision and practical challenge:** Revision of Weeks 1–9: fitness, track, field, football, volleyball, traditional games, communicable diseases, nutrition/puberty, safety/first aid/drugs. No new topic. Activities: Practical challenge circuit; written revision. Resources: All term equipment, first-aid kit, water.', 'TOPIC: Revision and practical challenge

Meaning: Revision is practising learnt skills and knowledge until they are firm and can be shown under assessment conditions. In PHE, revision is both practical performance and health knowledge.

Practical revision:
1. Fitness: components, FITT, warm-up/cool-down, pulse counting; athletics: sprint start, pacing, relay exchange, long-jump phases, shot-put push and sector safety.
2. Games: football passing/control/dribbling/shooting, positions and restarts; volleyball serve/pass/set, rotation and rally scoring; traditional games and fair play.
3. Show skills at controlled speed with correct technique before full speed; technique marks are earned by form, not only by winning.
4. Kit, water, warm-up and injury reporting are part of assessment readiness every practical day.

Health knowledge revision:
1. Disease prevention: malaria, cholera, typhoid, measles, TB routes and prevention; hygiene, sanitation, safe water/food, immunisation.
2. Nutrition and adolescence: balanced plate, iron/calcium needs, puberty hygiene and menstruation care, trusted-adult routes.
3. Safety: bleeding, sprains, burns, heat, fainting, asthma, fractures; harmful substances and refusal skills.
4. Practise labelled diagrams: fitness wheel, sprint start, relay zone, long-jump phases, football pitch, volleyball rotation, chain of infection, balanced plate, R.I.C.E.

Assessment readiness:
1. Practical marks reward technique, effort, teamwork, rules knowledge and safety discipline — dangerous or mocking behaviour loses marks.
2. Written revision: definitions, matching diseases to routes/prevention, FITT, scoring/rotation, first-aid steps in order.
3. Rest, eat breakfast, bring kit and water, inform the teacher of illness/injury before practicals, and support classmates.
4. After assessment, set one fitness target and one health habit for next term.

**Labelled diagram (draw and label):** A labelled revision circuit map with stations: FITNESS, SPRINT/RELAY, LONG JUMP, FOOTBALL SKILLS, VOLLEYBALL SKILLS, TRADITIONAL GAME, plus a theory table labelled DISEASES, NUTRITION, FIRST AID; arrows show rotation and a water/shade rest point.

| Area | Weeks | Show it by |
|---|---|---|
| Fitness | 1 | Warm-up, pulse, FITT answers |
| Athletics | 2–3 | Start, relay, jump, throw |
| Games | 4–6 | Football, volleyball, traditional |
| Health | 7–8 | Disease/nutrition explanations |
| Safety | 9 | First-aid steps, refusal |

Summary: Week 10 revises Weeks 1–9 through a practical challenge and written practice. No new topic is introduced.

Practice:
1. Explain FITT and list health-related fitness components.
2. Describe relay exchange and long-jump phases.
3. Match malaria/cholera/measles to prevention.
4. State R.I.C.E. and a drug-refusal plan.

Answers:
1. Frequency, Intensity, Time, Type; cardiovascular endurance, muscular strength/endurance, flexibility, body composition.
2. Exchange inside zone, outgoing runner reaching back; approach, take-off, flight, landing.
3. Nets/clear water; safe water/handwashing; immunisation/cover coughs.
4. Rest, Ice, Compression, Elevation; firm no, leave, tell trusted adult.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss1', 'yoruba-language', 'Yoruba Language', 'yoruba', 4, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS Yoruba curriculum in this run; re-check against the official document and the school''s approved textbook before printing. Do not label this sequence \"NERDC JSS1 Second Term\" until seen.\n> 2. All Yoruba spelling, tone marks (à, á) and underdots (ẹ, ọ, ṣ) must be vetted by a competent Yoruba teacher before printing. Tone marks change meaning; a missing mark is an error, not a style choice.\n> 3. Proverbs, riddles, oríkì and folktale examples are common oral forms given in short form; vet local wording/variants — oral forms vary by town and family.\n> 4. Greeting posture (dọ̀bálẹ̀ / kúnlẹ̀) and festival details vary locally; teach the school community''s practice and flag alternatives.\n> 5. Punctuation/oral-form terminology (comma, quotation marks, inference, common noun) and agboòrùn tone placement: confirm approved textbook terms/spelling.\n> 6. Confirm periods per week and whether Yoruba is examined internally/BECE-track in this school; adjust composition length to the school standard.", "[FLAG: teach the approved textbook''s forms only and vet before printing.]", "(accept vetted respectful form)"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Àkàyé àti àkótán (Comprehension and summary)', '["1", "Àkàyé àti àkótán (Comprehension and summary)", "Answer literal/inference questions; summarise a passage", "Paired reading; summary writing", "Reader, passage chart"]', '- **Week 1 — Àkàyé àti àkótán:** Longer passage; main idea; literal vs inference; summary rules. Activities: paired reading, summary writing.', 'TOPIC: Àkàyé àti àkótán

Meaning: Àkàyé ni kíkà àyọkà pẹ̀lú òye, dídáhùn ìbéèrè, àti sísọ kókó rẹ̀ ní ọ̀rọ̀ ara ẹni. Comprehension is reading a passage with understanding, answering questions, and retelling its main points in your own words. Àkótán (summary) is the short form of those main points.

Ìbéèrè oríṣiríṣi (Kinds of questions):
1. Ìbéèrè tààrà (literal): ìdáhùn wà kedere nínú àyọkà — ta, kí, níbo, nígbà wo. The answer is stated directly in the passage.
2. Ìbéèrè ìfọkànsínú (inference): o ronú láti inú ohun tí a sọ. You work out what is implied, e.g. feelings or reasons not stated word for word.
3. Ìbéèrè ọ̀rọ̀ (vocabulary): ìtumọ̀ ọ̀rọ̀ kan bí a ṣe lò ó nínú àyọkà. Meaning of a word as used in the passage, not every dictionary meaning.
4. Fi ẹ̀rí hàn: tọ́ka sí ìlà tàbí ọ̀rọ̀ tó ṣe àtìlẹ́yìn fún ìdáhùn rẹ. Point to the line that supports your answer.

Àpẹẹrẹ àyọkà kúkúrú (Short example passage):
1. "Táyọ̀ jí ní kùtùkùtù. Ó fọ̀ aṣọ ilé-ìwé rẹ̀, ó sì ṣètò ìwé rẹ̀. Nígbà tí òjò bẹ̀rẹ̀, ó mú agboòrùn, ó sì rìn lọ sí ilé-ìwé. Olùkọ́ rẹ̀ yìn ín fún ìmúrasílẹ̀ rẹ̀." (Tayo woke early, washed his uniform, arranged his books; when rain started he took an umbrella and walked to school; his teacher praised his preparation.)
2. Literal: Kí ni Táyọ̀ mú nígbà tí òjò bẹ̀rẹ̀? — Agboòrùn. (What did he take? An umbrella.)
3. Inference: Ṣé Táyọ̀ jẹ́ ọmọ tó ní ìmúrasílẹ̀? — Bẹ́ẹ̀ ni; ó fọ̀ aṣọ, ó ṣètò ìwé, ó sì mú agboòrùn. (Yes — evidence from his actions.)

Òfin àkótán (Summary rules):
1. Ka àyọkà náà lẹ́ẹ̀mejì; fa ìlà sí kókó pàtàkì. Read twice; underline main points.
2. Sọ kókó nìkan — má ṣe fi àpẹẹrẹ tàbí èrò ara rẹ kún un. Main points only; no new examples or opinions.
3. Lo ọ̀rọ̀ ara ẹni; má ṣe da àyọkà náà kọ padà. Use your own words.
4. Àkótán gbọ́dọ̀ kúrú ju àyọkà lọ, ṣùgbọ́n ó gbọ́dọ̀ pé. Shorter than the passage, but complete.

| Ìbéèrè | Ibi tí ìdáhùn ti wá |
|---|---|
| Literal (tààrà) | Ìlà kedere nínú àyọkà |
| Inference (ìfọkànsínú) | Ìrònú lórí ohun tí a sọ |
| Vocabulary (ọ̀rọ̀) | Bí a ṣe lo ọ̀rọ̀ náà nínú àyọkà |

Summary: Comprehension tests direct answers, inference and vocabulary in context. A good summary keeps only main points, in your own words, shorter than the passage.

Practice:
1. Kí ni àkótán? (What is a summary?)
2. From the Tayo passage: why did the teacher praise him? Give evidence.
3. Is "Kí ni orúkọ ọmọ náà?" literal or inference?
4. Summarise the Tayo passage in two sentences.
5. Why must you not copy the passage in a summary?

Answers:
1. Sísọ kókó pàtàkì àyọkà ní ọ̀rọ̀ ara ẹni, ní kúkúrú. Main points in your own words, briefly.
2. For his preparation — he washed his uniform, arranged his books and took an umbrella when rain started.
3. Literal — the answer is stated directly.
4. Example: Tayo prepared early for school. When rain started, he took an umbrella, went to school, and his teacher praised him.
5. Copying shows no understanding and is not shorter; summary must be in your own words.'),
(2, 'Lẹ́tà Yorùbá, àmì ohùn àti sísọ ọ̀rọ̀ (Alphabet, tone marks, syllables)', '["2", "Lẹ́tà Yorùbá, àmì ohùn àti sísọ ọ̀rọ̀ (Alphabet, tone marks, syllables)", "Write alphabet with underdots; mark tones; split syllables", "Dictation; tone sorting", "Alphabet chart, word cards"]', '- **Week 2 — Lẹ́tà, àmì ohùn, sílébù:** 25-letter alphabet, ẹ/ọ/ṣ, three tones, open syllables, nasal vowels. Activities: dictation, tone sorting.', 'TOPIC: Lẹ́tà Yorùbá, àmì ohùn àti sísọ ọ̀rọ̀

Meaning: Lẹ́tà ni àmì tí a fi ń kọ ohùn èdè. Àmì ohùn fi bí ohùn ṣe ga tàbí rẹlẹ̀ hàn. Letters are signs for sounds; tone marks show whether the voice is high, mid or low. In Yoruba, tone changes meaning, so marks are part of correct spelling.

Àwọn lẹ́tà Yorùbá (The Yoruba alphabet — 25 letters):
1. a b d e ẹ f g gb h i j k l m n o ọ p r s ṣ t u w y
2. Kò sí c, q, v, x, z nínú èdè Yorùbá àbínibí. There is no c, q, v, x or z in native Yoruba spelling.
3. Gb jẹ́ lẹ́tà kan, kì í ṣe méjì: gbà, gbé, ìgbà. Gb is one letter/sound.
4. Àmì ìsàlẹ̀ (underdot) yí ohùn padà: e/ẹ (èkó, Lagos / ẹ̀kọ́, lesson), o/ọ (orí, head / ọ̀rọ̀, word), s/ṣ (sọ, say / ṣọ́, watch/guard). The underdot changes the sound and the word.

Àmì ohùn mẹ́ta (The three tones):
1. Ohùn òkè (high): àmì ́ — bíi bá, kọ́, ilé. Voice rises/goes high.
2. Ohùn àárín (mid): kò sí àmì — bíi ba, ko, ile (in ordinary writing mid tone is unmarked). Voice stays level.
3. Ohùn ìsàlẹ̀ (low): àmì ̀ — bíi bà, kọ̀, ilẹ̀. Voice goes low.
4. Àpẹẹrẹ ìyàtọ̀: igbá (calabash) / ìgbà (time/season); ọkọ (husband) / ọkọ̀ (vehicle/canoe) / ọ̀kọ̀ (spear). Same letters, different tones, different meanings. [Vet.]

Sílẹ́bù (Syllables):
1. Sílẹ́bù Yorùbá sábà máa ń parí pẹ̀lú fáwẹ́lì: ì-lé, ọ-mọ, à-ṣà. Yoruba syllables usually end in a vowel (open syllables).
2. Fáwẹ́lì méje: a e ẹ i o ọ u. Seven vowels.
3. Fáwẹ́lì imú (nasal vowels) ní n lẹ́yìn: an, ẹn, in, ọ̀n, un — bíi ọkàn (heart), ẹkún (tears). Nasal vowels are written with n after the vowel.
4. Kọ ọ̀rọ̀ bí o ṣe ń gbọ́ ohùn rẹ̀; ṣàyẹ̀wò àmì ohùn àti àmì ìsàlẹ̀. Write as you hear; then check tones and underdots.

| Àmì | Orúkọ | Àpẹẹrẹ |
|---|---|---|
| ́ | Ohùn òkè (high) | bá, ilé, kọ́ |
| (kò sí) | Ohùn àárín (mid) | ba, ile |
| ̀ | Ohùn ìsàlẹ̀ (low) | bà, ilẹ̀ |

Summary: Yoruba has 25 letters including gb, ẹ, ọ, ṣ; seven vowels; and three tones. Tone and underdot errors change words, so both must be written carefully.

Practice:
1. How many letters are in the Yoruba alphabet? List the underdotted ones.
2. Which letters are absent from native Yoruba spelling?
3. Mark the tones: ile (house) — write it correctly.
4. Split into syllables: àṣà, ọmọ, ilé-ìwé.
5. Give one pair of words distinguished only by tone, with meanings.

Answers:
1. 25 letters; underdotted: ẹ, ọ, ṣ.
2. c, q, v, x, z.
3. ilé (mid–high).
4. à-ṣà; ọ-mọ; i-lé-ì-wé.
5. Example: ìgbà (time) / igbá (calabash). Accept any correct vetted pair.'),
(3, 'Orúkọ àti arọ́pò orúkọ (Nouns and pronouns)', '["3", "Orúkọ àti arọ́pò orúkọ (Nouns and pronouns)", "Identify noun types; replace nouns with pronouns", "Word sorting; sentence building", "Word cards"]', '- **Week 3 — Orúkọ àti arọ́pò orúkọ:** Common/proper/abstract nouns; pronouns mo/o/ó/a/ẹ/wọ́n and object forms. Activities: sorting, substitution drills.', 'TOPIC: Orúkọ àti arọ́pò orúkọ

Meaning: Orúkọ ni ọ̀rọ̀ tó ń pe ènìyàn, ibi, ohun tàbí èrò. A noun names a person, place, thing or idea. Arọ́pò orúkọ (pronoun) ni ọ̀rọ̀ tó dúró dípò orúkọ, bíi mo, o, ó. A pronoun stands in place of a noun.

Oríṣiríṣi orúkọ (Kinds of nouns):
1. Orúkọ àpapọ̀ (common): ọmọ, ilé, ọjà, ajá, ìwé. General names.
2. Orúkọ àdáni (proper): Àdébáyọ̀, Ìbàdàn, Èkó, Ọ̀ṣun (river/name in context). Particular names; begin with a capital letter. [Vet examples.]
3. Orúkọ èrò/ìwà (abstract): ìfẹ́ (love), ìwà (character), àlàáfíà (peace), òtítọ́ (truth). Things you cannot touch.
4. Orúkọ ẹ̀yọ àti ọ̀pọ̀: ọmọ kan / àwọn ọmọ; ìwé / àwọn ìwé. Yoruba often marks plural with àwọn before the noun; the noun itself may not change.

Arọ́pò orúkọ (Pronouns):
1. Ẹni kìíní (first person): mo/èmi (I), a/àwa (we).
2. Ẹni kejì (second person): o/ìwọ (you, singular, familiar), ẹ/ẹ̀yin (you, plural or respectful singular).
3. Ẹni kẹta (third person): ó/òun (he/she), wọ́n/àwọn (they).
4. Àpẹẹrẹ: "Àdébáyọ̀ lọ sí ọjà. Ó ra ìwé." Pronoun ó replaces Àdébáyọ̀ in the second sentence.
5. Ọ̀wọ̀: lo ẹ fún àgbà — "Ẹ káàárọ̀, mà." Use respectful ẹ for elders.

| Ẹni (Person) | Ẹ̀yọ (Singular) | Ọ̀pọ̀ (Plural) |
|---|---|---|
| Kìíní (1st) | mo (I) | a (we) |
| Kejì (2nd) | o (you) | ẹ (you) |
| Kẹta (3rd) | ó (he/she) | wọ́n (they) |

Summary: Nouns name persons, places, things and ideas — common, proper and abstract. Pronouns (mo, o, ó, a, ẹ, wọ́n) replace nouns and show respect where needed.

Practice:
1. Underline the nouns: "Ọmọ náà ka ìwé ní ilé."
2. Which is a proper noun: ọjà / Ìbàdàn / ìfẹ́?
3. Replace with a pronoun: "Àwọn ọmọ ń ṣeré. Àwọn ọmọ ń rẹ́rìn-ín."
4. Write the plural of ìwé using àwọn.
5. Which pronoun shows respect to an elder?

Answers:
1. Ọmọ, ìwé, ilé.
2. Ìbàdàn.
3. "Àwọn ọmọ ń ṣeré. Wọ́n ń rẹ́rìn-ín."
4. Àwọn ìwé.
5. Ẹ (ẹ̀yin).'),
(4, 'Ọ̀rọ̀ ìṣe àti àkókò ìṣe (Verbs and tense/aspect)', '["4", "Ọ̀rọ̀ ìṣe àti àkókò ìṣe (Verbs and tense/aspect)", "Use ti / ń / yóò correctly", "Sentence changing", "Sentence strips"]', '- **Week 4 — Ọ̀rọ̀ ìṣe àti àkókò:** Verb identification; past ti, ongoing ń, future yóò; negation kò. Activities: sentence changing.', 'TOPIC: Ọ̀rọ̀ ìṣe àti àkókò ìṣe

Meaning: Ọ̀rọ̀ ìṣe ni ọ̀rọ̀ tó fi ìṣe hàn — bíi lọ, jẹ, kọ, sáré, kà. A verb shows action. Àkókò ìṣe fi ìgbà tí ìṣe ṣẹlẹ̀ hàn: ti (past/completed), ń (ongoing), yóò (future).

Àkókò ìṣe mẹ́ta (Three time markers):
1. Àkókò ìkọjá (past): ti — "Mo ti jẹun." (I have eaten / I ate.) The action is completed.
2. Àkókò ìsinsìnyí (present/ongoing): ń — "Mo ń jẹun." (I am eating.) The action is going on now. Note: ń carries a high tone and is written as a separate marker before the verb in school spelling. [Vet house style: some texts write ń as prefix-like marker.]
3. Àkókò ọjọ́ iwájú (future): yóò — "Mo yóò jẹun." (I will eat.)
4. Láìsí àmì àkókò, ọ̀rọ̀ ìṣe lè túmọ̀ sí ìṣe tó ti ṣẹlẹ̀ tàbí àṣà: "Mo lọ sí ọjà." (I went / I go to market — context decides.) [Vet: teach with context.]

Ìkọ̀sílẹ̀ / ìsẹ̀ (Negation):
1. Ìkọ̀sílẹ̀ (negation): negation forms vary by textbook/person: "Mi ò lọ" / "N kò lọ" are common school forms.
2. "Kì í ṣe" túmọ̀ sí "is not": "Òun kì í ṣe olùkọ́." (He/she is not a teacher.)
3. Má ṣe da àmì àkókò pọ̀: "Mo ti ń lọ" needs a clear meaning (I had been going) — avoid in simple sentences at this level.

Àpẹẹrẹ (Examples):
1. "Ọmọ náà ti kọ iṣẹ́ ilé rẹ̀." (The child has done his/her homework.)
2. "Àwọn akẹ́kọ̀ọ́ ń kàwé." (The students are reading.)
3. "A yóò lọ sí oko lọ́la." (We will go to the farm tomorrow.)
4. Ọ̀rọ̀ àkókò bíi lánàá (yesterday), lónìí (today), lọ́la (tomorrow) ń ṣe àtìlẹ́yìn fún àkókò ìṣe. Time words support the tense marker.

| Àkókò | Àmì | Àpẹẹrẹ |
|---|---|---|
| Ìkọjá (past) | ti | Mo ti jẹun |
| Ìsinsìnyí (ongoing) | ń | Mo ń jẹun |
| Ọjọ́ iwájú (future) | yóò | Mo yóò jẹun |

Summary: Verbs show action. Ti marks completed action, ń ongoing action, yóò future action. Time words (lánàá, lónìí, lọ́la) must agree with the marker.

Practice:
1. Underline the verb: "Ajá náà sáré lọ."
2. Change to future: "Mo ń kọ lẹ́tà."
3. Change to past: "Wọ́n yóò wá lọ́la."
4. Which marker fits "lánàá"? Write a sentence.
5. Translate: "The students are reading."

Answers:
1. Sáré (lọ is also a verb in the chain; accept sáré/lọ with explanation).
2. "Mo yóò kọ lẹ́tà."
3. "Wọ́n ti wá." (Remove lọ́la — it clashes with past.)
4. Ti. Example: "Mo ti lọ sí ọjà lánàá."
5. "Àwọn akẹ́kọ̀ọ́ ń kàwé."'),
(5, 'Gbólóhùn àti àmì ìdánudúró (Sentences and punctuation)', '["5", "Gbólóhùn àti àmì ìdánudúró (Sentences and punctuation)", "Write 4 sentence types with correct marks", "Punctuation practice", "Sentence strips"]', '- **Week 5 — Gbólóhùn àti àmì ìdánudúró:** Statement/question/command/exclamation; . ? ! , and capital letters. Activities: punctuation practice.', 'TOPIC: Gbólóhùn àti àmì ìdánudúró

Meaning: Gbólóhùn ni ọ̀rọ̀ tó pé, tó ní olùṣe àti ìṣe, tó sì ní ìtumọ̀. A sentence is a complete group of words with a doer and an action and full meaning. Àmì ìdánudúró (punctuation) fi ìdúró àti ìmọ̀lára hàn.

Oríṣiríṣi gbólóhùn (Types of sentences):
1. Gbólóhùn ìsọ (statement): "Mo lọ sí ilé-ìwé." Ends with a full stop (àmì ìdúró,.).
2. Gbólóhùn ìbéèrè (question): "Níbo ni o lọ?" Ends with a question mark (àmì ìbéèrè, ?). Question words: ta (who), kí (what), níbo (where), báwo (how), nígbà wo (when), kí ló dé (why).
3. Gbólóhùn àṣẹ (command): "Jókòó sílẹ̀." / "Ẹ jókòó." (respectful/plural). Commands often begin with the verb.
4. Gbólóhùn ìyanu (exclamation): "Ó dára púpọ̀!" Ends with an exclamation mark (àmì ìyanu, !).

Àmì ìdánudúró mìíràn (Other punctuation):
1. Àmì ìdádúró díẹ̀ (comma,,): ya àwọn ohun tó wà nínú àkójọ sọ́tọ̀ — "Mo ra ìwé, ìkọ̀wé àti ìparẹ́." Separates items in a list.
2. Lẹ́tà ńlá (capital letter): bẹ̀rẹ̀ gbólóhùn, orúkọ àdáni àti orúkọ ibi. Begin sentences and proper nouns with capitals: Àdébáyọ̀, Èkó.
3. Àmì ọ̀rọ̀ ẹlòmíràn (quotation marks, " "): fi ọ̀rọ̀ tí ẹnìkan sọ hàn — Olùkọ́ wí pé, "Ẹ kàwé." Shows exact words spoken.
4. Kọ gbólóhùn kúkúrú tó pé ju gígùn tó rú lọ. A short complete sentence is better than a long confused one.

| Gbólóhùn | Àmì ìparí | Àpẹẹrẹ |
|---|---|---|
| Ìsọ (statement) |. | Mo lọ sí ilé-ìwé. |
| Ìbéèrè (question) | ? | Níbo ni o lọ? |
| Àṣẹ (command) |. / ! | Jókòó sílẹ̀. |
| Ìyanu (exclamation) | ! | Ó dára púpọ̀! |

Summary: Statements, questions, commands and exclamations each take their own end mark. Commas separate list items; capitals start sentences and proper nouns.

Practice:
1. Name the sentence type: "Ẹ wá síbí!"
2. Punctuate: "kí ni orúkọ rẹ"
3. Punctuate with a comma list: "Mo ní ìwé ìkọ̀wé àti àpò"
4. Change to a question: "Ó lọ sí ọjà."
5. Why does Èkó begin with a capital letter?

Answers:
1. Command (àṣẹ) — respectful/plural form; exclamation mark for force. Accept command.
2. "Kí ni orúkọ rẹ?"
3. "Mo ní ìwé, ìkọ̀wé àti àpò."
4. Example: "Ṣé ó lọ sí ọjà?" or "Níbo ni ó lọ?"
5. It is a proper noun (name of a place).'),
(6, 'Àròkọ: ìtàn àti àpèjúwe (Composition: narrative & descriptive)', '["6", "Àròkọ: ìtàn àti àpèjúwe (Composition: narrative & descriptive)", "Plan/write 150–200-word composition in paragraphs", "Planning; guided writing", "Word bank"]', '- **Week 6 — Àròkọ ìtàn àti àpèjúwe:** Planning, paragraphs, sequence words, descriptive words. Activities: guided writing, peer reading.', 'TOPIC: Àròkọ: ìtàn àti àpèjúwe

Meaning: Àròkọ ni ìkọ̀wé gígùn lórí kókó kan, tí a pín sí ìpínrọ̀. A composition is longer writing on one topic, divided into paragraphs. Ìtàn (narrative) tells events; àpèjúwe (descriptive) paints a picture with words.

Ìtàn (Narrative composition):
1. Ìbẹ̀rẹ̀: ta, níbo, nígbà wo. Opening: who, where, when.
2. Àárín: ohun tó ṣẹlẹ̀ ní ìtòlẹ́sẹẹsẹ; ìṣòro kan. Middle: events in order; a problem or turning point.
3. Ìparí: bí ó ṣe parí àti ẹ̀kọ́. Ending: how it ended and the lesson/feelings.
4. Ọ̀rọ̀ ìtòlẹ́sẹẹsẹ: ní àkọ́kọ́, lẹ́yìn náà, nígbà náà, ní ìkẹyìn. Sequence words: first, after that, then, finally.
5. Lo àkókò ìkọjá fún ìtàn tó ti ṣẹlẹ̀: ti àti ọ̀rọ̀ ìṣe ìkọjá. Past time for a story already happened.

Àpèjúwe (Descriptive composition):
1. Sọ ohun tí o rí, tí o gbọ́, òórùn tí o gbọ́, àti ìmọ̀lára rẹ. Use sight, sound, smell and feeling.
2. Lo ọ̀rọ̀ àpèjúwe: ńlá, kékeré, gígùn, kúkúrú, dára, mọ́, dídùn. Describing words for size, length, quality.
3. Àpẹẹrẹ: "Ilé-ìwé wa tóbi, ó sì mọ́. Àwọn igi gígùn wà ní àyíká rẹ̀." (Our school is big and clean; tall trees are around it.)
4. Pín sí ìpínrọ̀: ìpínrọ̀ kan, èrò kan. One paragraph, one main idea.

Ètò ìkọ̀wé (Writing plan):
1. Ṣètò (plan): kọ kókó mẹ́ta sí márùn-ún ṣáájú. Jot 3–5 points first.
2. Kọ àkọ́kọ́ (draft) láìdúró fún àṣìṣe kékeré. Draft without stopping for small errors.
3. Ṣàyẹ̀wò (check): àmì ohùn, àmì ìsàlẹ̀, àmì ìdánudúró, ìpínrọ̀. Check tones, underdots, punctuation, paragraphs.
4. Gígùn tó yẹ ní JSS1: ìpínrọ̀ mẹ́ta sí mẹ́rin, ọ̀rọ̀ 150–200. [Confirm school standard.]

Summary: Narrative tells ordered events with a problem and ending; descriptive uses sense and describing words. Plan, draft, then check tones, underdots and punctuation.

Practice:
1. Name the three parts of a narrative composition.
2. Give three sequence words in Yoruba.
3. Improve with a describing word: "Mo rí ajá."
4. Why divide a composition into paragraphs?
5. List three things to check before submitting.

Answers:
1. Ìbẹ̀rẹ̀, àárín, ìparí (beginning, middle, end).
2. Ní àkọ́kọ́, lẹ́yìn náà, ní ìkẹyìn (accept any three correct).
3. Example: "Mo rí ajá kékeré tí ó dára." Accept any sensible describing word.
4. Each paragraph holds one main idea; it makes reading clear.
5. Tone marks, underdots, punctuation (also paragraphing/spelling).'),
(7, 'Lẹ́tà: sí ọ̀rẹ́ àti lẹ́tà ìbéèrè (Friendly and request letters)', '["7", "Lẹ́tà: sí ọ̀rẹ́ àti lẹ́tà ìbéèrè (Friendly and request letters)", "Write both letters with correct layout", "Layout practice; drafting", "Letter frames"]', '- **Week 7 — Lẹ́tà:** Friendly vs request/formal layout, polite language. Activities: drafting both types.', 'TOPIC: Lẹ́tà: sí ọ̀rẹ́ àti lẹ́tà ìbéèrè

Meaning: Lẹ́tà ni ìkọ̀wé tí a fi ń bá ẹni tí kò sí níbẹ̀ sọ̀rọ̀. A letter speaks to someone absent. Lẹ́tà sí ọ̀rẹ́ (friendly) is warm and personal; lẹ́tà ìbéèrè (request/formal) is polite and official. [Vet formal-letter terminology against approved textbook.]

Ẹ̀yà lẹ́tà sí ọ̀rẹ́ (Parts of a friendly letter):
1. Àdírẹ́sì rẹ àti ọjọ́ lókè ọ̀tún. Your address and date at top right.
2. Ìkíni: "Ọ̀rẹ́ mi ọ̀wọ́n," (My dear friend,).
3. Ara lẹ́tà: ìkíni ìbéèrè nípa ìlera, ìròyìn rẹ, ìbéèrè padà. Body: greetings, your news, questions back.
4. Ìparí: "Èmi ni ọ̀rẹ́ rẹ," + orúkọ rẹ. Closing and your name.
5. Èdè rẹ̀ rọrùn, ó sì ní ìfẹ́. Language is relaxed and warm.

Ẹ̀yà lẹ́tà ìbéèrè (Parts of a request/formal letter):
1. Àdírẹ́sì rẹ (lókè ọ̀tún), ọjọ́, àdírẹ́sì ẹni tí o ń kọ sí (lósì). Your address/date, then receiver''s address at left.
2. Ìkíni ọ̀wọ̀: "Olùkọ́ Àgbà," / "Ẹ̀yin Ọ̀gá,". Respectful greeting.
3. Kókó lẹ́tà (heading/subject) ní kúkúrú, bí a bá kọ́ ọ. Short subject heading if taught.
4. Ara: sọ ìbéèrè rẹ pẹ̀lú ọ̀wọ̀, ṣàlàyé ìdí, dúpẹ́. State request politely, give reason, thank.
5. Ìparí ọ̀wọ̀: "Èmi ni tiyín ní ìtẹríba," + orúkọ àti ìfọwọ́sí. Respectful closing, name and signature. [Vet closing formula.]

| Ẹ̀yà | Sí ọ̀rẹ́ | Ìbéèrè (formal) |
|---|---|---|
| Àdírẹ́sì | Tirẹ nìkan | Tirẹ + ti ẹni tí a kọ sí |
| Ìkíni | Ọ̀rẹ́ mi ọ̀wọ́n | Olùkọ́ Àgbà |
| Èdè | Rọrùn, ìfẹ́ | Ọ̀wọ̀, ìtẹríba |
| Ìparí | Èmi ni ọ̀rẹ́ rẹ | Èmi ni tiyín ní ìtẹríba |

Summary: Friendly letters carry one address and warm language; request letters carry two addresses, a subject where taught, and respectful language throughout.

Practice:
1. Which letter needs two addresses?
2. Write a friendly-letter greeting and closing.
3. Write a respectful greeting to a principal.
4. In a request letter, what three things does the body do?
5. Where does the date go in a friendly letter?

Answers:
1. Lẹ́tà ìbéèrè (request/formal).
2. "Ọ̀rẹ́ mi ọ̀wọ́n," … "Èmi ni ọ̀rẹ́ rẹ," + name.
3. Example: "Olùkọ́ Àgbà,".
4. States the request politely, explains the reason, gives thanks.
5. With your address at the top right.'),
(8, 'Òwe, àlọ́ àti oríkì (Proverbs, riddles, praise poetry)', '["8", "Òwe, àlọ́ àti oríkì (Proverbs, riddles, praise poetry)", "Say, explain and use oral forms correctly", "Matching; performance", "Proverb cards"]', '- **Week 8 — Òwe, àlọ́, oríkì:** Meaning, lesson, correct occasion for use; short performance. Activities: matching, recitation.', 'TOPIC: Òwe, àlọ́ àti oríkì

Meaning: Òwe ni ọ̀rọ̀ ọgbọ́n àgbà tó ń kọ́ ẹ̀kọ́ ní kúkúrú. A proverb is a wise saying teaching a lesson briefly. Àlọ́ (riddle) tests thinking; oríkì (praise poetry) honours a person, family or town by naming their qualities and history.

Òwe (Proverbs) — examples [vet local wording]:
1. "Ìwà lẹ̀wà." Good character is beauty — character matters more than looks.
2. "Àgbà kì í wà lọ́jà kí orí ọmọ tuntun wọ́." An elder in the market will not let a newborn''s head bend — elders must guide the young.
3. "Ọmọ tí a kò kọ́ ni yóò gbé ilé tí a kọ́ tà." A child not trained will sell the house that was built — train children well.
4. "Sùúrù ni baba ìwà." Patience is the father of good character. [Vet.]
5. Lo òwe nígbà tó bá yẹ; ṣàlàyé ìtumọ̀ rẹ̀ tí ó bá ṣe pàtàkì. Use a proverb only where it fits; explain if needed.

Àlọ́ (Riddles):
1. Ìbéèrè àlọ́: "Àlọ́ o!" — Ìdáhùn: "Àlọ̀!" Call and response open a riddle session. [Vet spelling of response.]
2. Àpẹẹrẹ: "Kí ni mo ní, tí mo bá fún ọ, ìwọ náà ní, ṣùgbọ́n èmi kò pàdánù rẹ̀?" Ìdáhùn: ìmọ̀ (knowledge). [Vet.]
3. Fetí sí ọ̀rọ̀ àlọ́ dáadáa; ronú ṣáájú ìdáhùn. Listen carefully; think before answering.

Oríkì (Praise poetry):
1. Oríkì ń yin ènìyàn, ìdílé tàbí ìlú; ó ń sọ ìtàn àti ìwà wọn. It praises and records history/qualities.
2. A ń kọ oríkì ní ayẹyẹ, ìgbéyàwó àti ìsọmọlórúkọ. Performed at celebrations, weddings, naming ceremonies.
3. Oríkì ń pa ìtàn ìdílé mọ́, ó sì ń fún ọmọ ní ìdánimọ̀. It preserves family history and identity.
4. Bọ̀wọ̀ fún oríkì ẹlòmíràn; má ṣe fi ṣe ẹ̀fẹ̀. Respect others'' oríkì; never mock it.

Summary: Proverbs teach briefly, riddles train thinking, oríkì praises and preserves identity/history. Each must be used on the right occasion, with correct wording.

Practice:
1. Explain "Ìwà lẹ̀wà" in one sentence.
2. What lesson does "Ọmọ tí a kò kọ́…" teach?
3. Answer the riddle in the notes.
4. Name two occasions for oríkì.
5. Why must a proverb fit the occasion?

Answers:
1. Good character is more valuable than physical beauty.
2. Train children well, or what you built will be wasted/sold.
3. Ìmọ̀ (knowledge).
4. Any two: celebrations, weddings, naming ceremonies.
5. A proverb used wrongly confuses or offends; its lesson must match the situation.'),
(9, 'Àṣà Yorùbá: ìkíni, aṣọ, oúnjẹ, ayẹyẹ (Culture)', '["9", "Àṣà Yorùbá: ìkíni, aṣọ, oúnjẹ, ayẹyẹ (Culture)", "Describe greetings, dress, food, festivals respectfully", "Role play; discussion", "Picture cards"]', '- **Week 9 — Àṣà Yorùbá:** Greetings/respect, aṣọ òkè/àdìrẹ, foods, festivals, values. Activities: role play, discussion.', 'TOPIC: Àṣà Yorùbá: ìkíni, aṣọ, oúnjẹ, ayẹyẹ

Meaning: Àṣà ni ọ̀nà ìgbé ayé àwọn ènìyàn — ìkíni, aṣọ, oúnjẹ, ayẹyẹ àti ìwà. Culture is a people''s way of life: greetings, dress, food, festivals and values. Àṣà ń fún wa ní ìdánimọ̀. Culture gives identity.

Ìkíni àti ọ̀wọ̀ (Greetings and respect):
1. "Ẹ káàárọ̀" (morning), "Ẹ káàsán" (afternoon), "Ẹ káalẹ́" (evening). "Ẹ kú ìrọ̀lẹ́" for late afternoon/evening in some areas. [Vet local forms.]
2. Ọmọkùnrin sábà máa ń dọ̀bálẹ̀, ọmọbìnrin máa ń kúnlẹ̀ nígbà ìkíni àgbà ní àṣà ìbílẹ̀. Traditionally boys prostrate and girls kneel before elders. [Local practice varies — teach school community norm.]
3. "Ẹ ṣé" (thank you), "Ẹ jọ̀wọ́" (please), "Ẹ má bínú" (sorry/excuse me).
4. Ìkíni nípa iṣẹ́/ìpò: "Ẹ kú iṣẹ́" (well done at work), "Ẹ kú ọjọ́ ìbí" (happy birthday).

Aṣọ àti oúnjẹ (Dress and food):
1. Aṣọ òkè (woven cloth), àdìrẹ (tie-dye), aṣọ ẹ̀bí (family/celebration cloth). Agbádá àti fìlà fún ọkùnrin; ìró, bùbá àti gèlè fún obìnrin ní àṣà. [Describe respectfully; dress varies.]
2. Oúnjẹ: àmàlà, ẹ̀bà, iyan (pounded yam), ẹ̀fọ́ rírò, ewédú, gbẹ̀gìrì, àkàrà, mọ́ínmọ́ín. [Vet spellings.]
3. Aṣọ àti oúnjẹ ń fi ìlú àti ayẹyẹ hàn. Dress and food show place and occasion.

Ayẹyẹ àti ìwà (Festivals and values):
1. Ayẹyẹ ìbílẹ̀ bí Òṣun-Òṣogbo, Ẹ̀yọ̀ (Èkó), Ojúde Ọba (Ìjẹ̀bú-Òde) ń pa ìtàn àti ìṣọ̀kan mọ́. Traditional festivals preserve history and unity. [Teach descriptively; participation is a family/faith decision.]
2. Ìwà rere, ọ̀wọ̀ fún àgbà, ìrànlọ́wọ́ àti òtítọ́ ni kókó àṣà. Good character, respect, helpfulness and truthfulness are core values — "Ìwà lẹ̀wà."
3. Pa àṣà mọ́ pẹ̀lú ọ̀wọ̀ fún àṣà ẹlòmíràn. Preserve your culture while respecting others''.

Summary: Yoruba culture shows in time greetings and respectful posture, woven/dyed cloth, foods such as àmàlà and iyan, festivals, and the value of ìwà (good character).

Practice:
1. Give morning, afternoon and evening greetings.
2. Name two traditional cloths.
3. Name three Yoruba foods with correct underdots where needed.
4. Name one festival and its town.
5. State the core value in "Ìwà lẹ̀wà."

Answers:
1. Ẹ káàárọ̀; Ẹ káàsán; Ẹ káalẹ́.
2. Aṣọ òkè, àdìrẹ (accept aṣọ ẹ̀bí).
3. Example: àmàlà, iyan, ewédú (accept any three correct).
4. Example: Òṣun-Òṣogbo — Òṣogbo; Ẹ̀yọ̀ — Èkó; Ojúde Ọba — Ìjẹ̀bú-Òde.
5. Good character (ìwà rere).'),
(10, 'Àtúnyẹ̀wò (Revision)', '["10", "Àtúnyẹ̀wò (Revision)", "Show term learning across all strands", "Mixed practice; mock items", "All term materials"]', '- **Week 10 — Àtúnyẹ̀wò:** No new topic; mixed revision and BECE-style practice.', 'TOPIC: Àtúnyẹ̀wò

Meaning: Àtúnyẹ̀wò ni ṣíṣe àwọn ẹ̀kọ́ tí a ti kọ́ padà láti múra sílẹ̀ fún ìdánwò. Revision is going over lessons already learnt to prepare for examination. No new topic this week.

Àwọn kókó àtúnyẹ̀wò (Revision topics):
1. Àkàyé àti àkótán: literal, inference, vocabulary, summary rules.
2. Lẹ́tà, àmì ohùn, àmì ìsàlẹ̀, sílẹ́bù: 25 letters, ẹ/ọ/ṣ/gb, three tones.
3. Orúkọ, arọ́pò orúkọ, ọ̀rọ̀ ìṣe àti àkókò: ti / ń / yóò.
4. Gbólóhùn àti àmì ìdánudúró:. ? !, and capitals.
5. Àròkọ àti lẹ́tà: narrative/descriptive; friendly/request layout.
6. Òwe, àlọ́, oríkì àti àṣà: meaning, lesson, correct occasion.

Ìmúrasílẹ̀ ìdánwò (Examination readiness):
1. Ka ìbéèrè dáadáa; dáhùn ohun tí a béèrè. Read questions carefully; answer what is asked.
2. Ṣàyẹ̀wò àmì ohùn àti àmì ìsàlẹ̀ ṣáájú ìfíṣẹ́. Check tones and underdots before submitting.
3. Pín àkókò rẹ; má ṣe lo gbogbo àkókò lórí ìbéèrè kan. Share your time; do not spend it all on one question.

Summary: The term covered comprehension/summary, alphabet/tones, nouns/pronouns, verbs/tense, sentences/punctuation, composition, letters, oral forms and culture.

Practice (mixed):
1. Mark tones/underdots: "omo naa lo si ile iwe" (The child went to school).
2. Name the tense marker in "A ń kàwé."
3. Write one proverb and its lesson.
4. Which letter type would you write to request a book from the principal?
5. Punctuate: "níbo ni <orúkọ> lọ"

Answers:
1. "Ọmọ náà lọ sí ilé-ìwé."
2. Ń — ongoing/present.
3. Any correct vetted proverb with matching lesson.
4. Lẹ́tà ìbéèrè (request/formal letter).
5. "Níbo ni <Orúkọ> lọ?" (capital first letter of the name, ? at end)')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss1' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
