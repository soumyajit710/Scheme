# 📬 OutlookSim

An Outlook-style mailbox simulator written in **Scheme (Racket)**, using pure functions, recursion and immutable lists.

![Racket](https://img.shields.io/badge/language-Racket-9F1D20?style=flat-square)
![Functional](https://img.shields.io/badge/paradigm-functional-blue?style=flat-square)
![DrRacket](https://img.shields.io/badge/IDE-DrRacket%209.0-green?style=flat-square)
![Coursework](https://img.shields.io/badge/type-university%20coursework-orange?style=flat-square)

---

## 📖 About

University coursework for **COMP1811 – Paradigms of Programming** (University of Greenwich). The program simulates how an email client manages a mailbox: retrieving, deleting, filtering, sorting, encrypting and adding emails, all without side effects.

> ⚠️ **Students on this module:** please don't copy this. Submitting someone else's work is plagiarism.

## ✨ Features

### Partner A's functions
|---|---|
| `get-email` | Returns the email with a given ID (or `#f`) |
| `del-email` | Moves an email to the `bin` folder by changing its tag |
| `filter-frm` | Finds an email from a given sender |
| `sort-by-frm` | Sorts the mailbox by sender (ascending) using recursive insertion sort, no built-in `sort` |
| `encrypt` | Applies a character cipher to an email body and tags it `conf` |

### Partner B's functions

| Function | What it does |
|---|---|
| `mark` | Marks an email as `read` or `flag` |
| `mv-email` | Moves an email to another folder by changing its tag |
| `find-by-date` | Returns all emails with a given date |
| `sort-by-to` | Sorts the mailbox by recipient (descending) |
| `add-stats` | Adds paragraph and sentence counts to a body |

### Partner A&B's functions
|---|---|
| `add-email` | Adds a new email with an auto-generated ID |

## 🗂️ Email format

```scheme
;; (ID From To Date Subject Tag Body Flag Read)
(1 Ehsan2@gre.ac.uk Sanyaade7@gre.ac.uk (22 2 2025) "Ehsan s1" tag0
   (("Ehsan Sanyaade7." "Message for review 1 22_568.")) #f #t)
```

The **tag** is the folder name, and the **body** is a nested list (paragraphs → sentences).

## 🔐 Cipher used by `encrypt`

| Input | Output |
|---|---|
| Letter | Its alphabet position (`a`=1 … `z`=26) |
| Digit | A letter by offset (`1`=`a`, `2`=`b` …) |
| Space, `.`, other | Unchanged |

```scheme
"Ehsan Sanyaade7."  →  "5819114 19114251145g."
```

## ▶️ How to run

1. Install [DrRacket 9.0](https://racket-lang.org/)
2. Open the `.rkt` file
3. Set the language to **Pretty Big**
4. Click **Run**, and the test calls at the bottom print their results

```scheme
> (get-email 1 mb)
> (sort-by-frm mb)
>(filter-frm 'Yasmine8@gre.ac.uk mb)
>(sort-by-frm mb)
>(encrypt 1 mb)
>(mark 1 'flag mb)
>(mv-email 1 'inbox mb)
>(find-by-date '(3 3 2025) mb)
>(sort-by-to mb)
>(add-stats '(("Body 6")("Sany Ehsan2.")))
>(add-email 'Kim9@gre.ac.uk 'Zia10@gre.ac.uk '(10 2 2026) "Reminder 1!" 'inbox '(("Body msg new.")("Sam." "Zia." "Confirmed meeting")("Teams link to follow")) mb)
```

## 🧠 Concepts practised

- Recursion over nested lists
- Pure functions and immutable data
- Higher-order functions (`map`, `apply`)
- Helper and internal function definitions

## 👤 Author

**Soumyajit Palit**
