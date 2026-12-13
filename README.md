<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=F8A5C2&height=160&section=header&text=FlashDeck&fontSize=48&fontColor=ffffff&fontAlignY=36&desc=Build%2C%20study%20and%20share%20flashcard%20decks&descSize=16&descAlignY=58" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/C%23-.NET_Framework_4.7.2-512BD4?style=for-the-badge&logo=dotnet&logoColor=white" />
  <img src="https://img.shields.io/badge/ASP.NET-Web_Forms-5C2D91?style=for-the-badge&logo=dotnet&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL_Server-ADO.NET-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" />
  <img src="https://img.shields.io/badge/JavaScript-SortableJS-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" />
</p>

<p align="center">
  Write your own flashcards, study them as flip cards, share a deck by link, and publish it
  to a moderated community library where other students can upvote it and save a copy.
</p>

---

## 📸 Screenshots

<p align="center">
  <img src="docs/screenshots/home.png" alt="FlashDeck home page" width="880" />
</p>

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/my-decks.jpg" width="420"/><br/><sub>My Decks</sub></td>
    <td align="center"><img src="docs/screenshots/manage-cards.jpg" width="420"/><br/><sub>Manage Cards</sub></td>
  </tr>
</table>

<p align="center"><sub>More screens from my module are in the My part section below, and the rest are in <a href="docs/screenshots">docs/screenshots</a>.</sub></p>

---

## ✨ What it does

<table>
  <tr>
    <td width="33%" valign="top">
      <h3>👀 Visitors</h3>
      <ul>
        <li>Browse the community library and search by tag</li>
        <li>Open a shared deck from a link and study it without an account</li>
      </ul>
    </td>
    <td width="33%" valign="top">
      <h3>🎓 Members</h3>
      <ul>
        <li>Create decks with tags and a cover colour</li>
        <li>Add, edit, reorder and delete cards</li>
        <li>Study mode with flip cards</li>
        <li>Share by link, export to JSON and import it back</li>
        <li>Submit decks to the community, upvote and discuss</li>
      </ul>
    </td>
    <td width="33%" valign="top">
      <h3>🛠️ Administrators</h3>
      <ul>
        <li>Preview pending decks, then approve or reject them</li>
        <li>Manage users: roles, activation and locked accounts</li>
        <li>Hide inappropriate forum posts</li>
      </ul>
    </td>
  </tr>
</table>

---

## 🗂️ My part: deck and card management

I built the three pages where members create and organise their decks: **My Decks**, **Deck Edit** and **Manage Cards**. Every other module reads the data these pages create. Study mode uses the card order set here, and the community library only shows decks submitted from here.

| | Feature | Details |
|:-:|---|---|
| 📊 | **Deck dashboard** | Four statistics (decks, cards written, decks live, upvotes earned) and a grid of decks drawn as stacks of index cards |
| 🔎 | **Find a deck** | Free-text search over title, description and tags, clickable tag chips, status tabs (All, Private, In review, Live, Rejected) and four sort orders |
| 🎨 | **Deck details** | Title, description, up to five tags and a cover colour, with a live preview of the deck tile while you type |
| 🃏 | **Card editor** | Add, edit, delete and filter cards, with a flip-card preview and `Ctrl + Enter` to save |
| ↕️ | **Drag to reorder** | Cards are reordered with SortableJS. An Undo / Save order bar appears, and saving writes each card's new position with an owner check |
| 📥 | **Bulk add** | Paste many `question | answer` lines at once, or rows copied from Excel. Duplicates are skipped and bad lines stay in the box with a reason |
| 📤 | **Community workflow** | Submit for review, cancel a review, or make a live deck private again. A live deck goes back to review when its cards change |
| 🧬 | **Duplicate and delete** | Duplicating keeps the colour and card order; deleting asks for confirmation and cascades to the deck's cards |

### 🛡️ How the data stays safe

- **Owner checks in SQL.** Every card update and delete joins the `Decks` table on the logged-in user's ID, so changing a `deckId` in the URL cannot touch someone else's deck.
- **Validation twice.** Each form is checked in the browser for instant feedback and again on the server, because browser checks can be bypassed. Duplicate titles, duplicate questions and tag rules are checked on the server.
- **Parameterised queries only**, and all user text is HTML-encoded when it is shown.
- **A deck needs at least three cards** before it can be submitted to the community.

### Deck status

```mermaid
stateDiagram-v2
    [*] --> Private: create deck
    Private --> InReview: submit for review
    InReview --> Private: cancel review
    InReview --> Live: admin approves
    InReview --> Rejected: admin rejects
    Rejected --> InReview: edit and resubmit
    Live --> InReview: cards changed
    Live --> Private: make private
```

### Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/my-decks.jpg" width="420"/><br/><sub>My Decks: statistics, search, tags and status tabs</sub></td>
    <td align="center"><img src="docs/screenshots/manage-cards.jpg" width="420"/><br/><sub>Manage Cards: editor, flip preview and card list</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/deck-edit-preview.jpg" width="420"/><br/><sub>Deck Edit with the live tile preview</sub></td>
    <td align="center"><img src="docs/screenshots/reorder-cards.jpg" width="420"/><br/><sub>Drag to reorder, then Undo or Save order</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/bulk-add.jpg" width="420"/><br/><sub>Bulk add: the duplicate is skipped, the bad line stays</sub></td>
    <td align="center"><img src="docs/screenshots/submit-for-review.jpg" width="420"/><br/><sub>Submitted for review</sub></td>
  </tr>
</table>

<p align="center"><img src="docs/screenshots/my-decks-phone.jpg" width="220"/><br/><sub>My Decks on a 390 px phone screen</sub></p>

---

## ⚙️ How it fits together

```mermaid
erDiagram
    USERS ||--o{ DECKS : owns
    DECKS ||--o{ CARDS : contains
    DECKS ||--o{ SHARELINKS : "shared by"
    DECKS ||--o{ THREADS : "discussed in"
    DECKS ||--o{ UPVOTES : receives
    USERS ||--o{ UPVOTES : gives
    DECKS {
        int DeckId PK
        int OwnerId FK
        string Title
        string Tags
        string CoverColour
        string Status
    }
    CARDS {
        int CardId PK
        int DeckId FK
        string Question
        string Answer
        int Position
    }
```

Foreign keys that point at `Decks` use `ON DELETE CASCADE`, so deleting a deck removes its cards, share links, threads and upvotes in one statement.

---

## 🧰 Tech stack

| Layer | Tools |
|---|---|
| **Framework** | ASP.NET Web Forms on .NET Framework 4.7.2, one shared `Site.Master` |
| **Language** | C# |
| **Database** | SQL Server (LocalDB for development) through ADO.NET |
| **Front end** | HTML5, CSS3 with custom properties and media queries, vanilla JavaScript, SortableJS |
| **Security** | Salted PBKDF2 password hashes, login lockout, role and owner checks, parameterised SQL |

---

## 🚀 Run it locally

**Requirements:** Windows, Visual Studio 2022 or later with the *ASP.NET and web development* workload, and SQL Server LocalDB (installed with that workload).

1. Clone the repository and open `Flashdeck.slnx` in Visual Studio.
2. Right-click `App_Data` and choose **Add > New Item > SQL Server Database**. Name it `Database1.mdf`, which matches the connection string in `Web.config`.
3. In **Server Explorer**, open a new query on the database and run `Database/Schema.sql`, then `Database/SeedData.sql`.
4. Press **F5**.

<details>
<summary><b>Demo accounts</b> (local test data only)</summary>

<br/>

| Username | Role | Password |
|---|---|---|
| `admin` | Administrator | `Test1234!` |
| `alice` | Member | `Test1234!` |
| `bob` | Member | `Test1234!` |

</details>

---

## 👥 Team

Built by Group 24 for the Web Applications module at Asia Pacific University.

| Member | Module |
|---|---|
| **Divansshi Mukunthan** ([@Divansshi](https://github.com/Divansshi)) | Deck and card management: My Decks, Deck Edit, Manage Cards, card ordering, submit for review |
| **Tang Yong Heng** ([@Fenghuo33](https://github.com/Fenghuo33)) | Accounts, administration and the shared foundation: register, login and lockout, profiles, admin pages, `Site.Master` and the shared helpers |
| **Yasamin Fatehi** | Study mode, share links, shared deck view, JSON export and import |
| **Suhaib Khan** ([@suhaib2k3](https://github.com/suhaib2k3)) | Community library, deck details, upvotes, discussions and replies |

The group's original repository is [Fenghuo33/FlashDeck-WebApp](https://github.com/Fenghuo33/FlashDeck-WebApp).
