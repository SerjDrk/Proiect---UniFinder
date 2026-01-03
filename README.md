# UniFinder

Aplicație Flutter pentru găsirea universităților și programelor de studii în Republica Moldova. Include test de orientare profesională (RIASEC), recomandări personalizate, și informații detaliate despre admitere.

## Funcționalități

- **Test RIASEC**: Evaluare pentru orientare profesională cu 60+ întrebări.
- **Recomandări**: Sugestii de programe bazate pe rezultatele testului.
- **Universități și Programe**: Listă completă cu detalii, taxe, cerințe de admitere.
- **Favorite**: Salvare programe preferate.
- **Ghiduri Admitere**: Informații despre procesul de admitere per universitate.

## Tehnologii

- **Flutter**: Framework UI cross-platform.
- **Drift**: ORM pentru SQLite (bază de date locală).
- **Riverpod**: State management.
- **Freezed**: Generare modele imuabile.
- **Go Router**: Navigare.

## Structura Bazei de Date

Baza de date SQLite folosită pentru stocarea locală a datelor. Schema definită cu Drift.

### Tabele Principale

#### Universities
Stochează informații despre universități.

| Coloană          | Tip      | Descriere                          |
|------------------|----------|------------------------------------|
| id               | TEXT    | ID unic (ex: "usm")               |
| name             | TEXT    | Nume universitate                  |
| website          | TEXT    | URL site oficial                   |
| address          | TEXT    | Adresă                             |
| description      | TEXT    | Descriere scurtă                   |
| admissionGuideId | TEXT?   | ID ghid admitere (nullable)        |

**Cheie primară**: id

#### Faculties
Facultățile aparținând universităților.

| Coloană      | Tip      | Descriere                          |
|--------------|----------|------------------------------------|
| id           | TEXT    | ID unic facultate (ex: "usm-fmi") |
| universityId | TEXT    | Referință la Universities.id       |
| name         | TEXT    | Nume facultate                     |

**Cheie primară**: id
**Constrângere străină**: universityId → Universities.id

#### Programs
Programele de studii oferite de universități/facultăți.

| Coloană               | Tip      | Descriere                          |
|-----------------------|----------|------------------------------------|
| id                    | TEXT    | ID unic program (ex: "usm-info")  |
| universityId          | TEXT    | Referință la Universities.id       |
| facultyId             | TEXT    | Referință la Faculties.id          |
| name                  | TEXT    | Nume program                       |
| website               | TEXT    | URL program (poate fi null)        |
| description           | TEXT    | Descriere program                  |
| language              | TEXT    | Limbă (ex: "RO", "EN")             |
| duration              | TEXT    | Durată (ex: "3 ani")               |
| form                  | TEXT    | Formă (ex: "zi", "frecvență")      |
| tuition               | TEXT?   | Taxă școlarizare (nullable)        |
| admissionRequirements | TEXT    | Listă cerințe (JSON serializat)    |
| admissionSteps        | TEXT    | Pași admitere (JSON serializat)    |
| applicationLink       | TEXT    | Link aplicație (poate fi null)     |
| positives             | TEXT    | Aspecte pozitive (JSON)            |
| negatives             | TEXT    | Aspecte negative (JSON)            |
| riasec                | TEXT    | Profil RIASEC (JSON map)           |

**Cheie primară**: id
**Constrângeri străine**:
- universityId → Universities.id
- facultyId → Faculties.id

### Alte Tabele

#### QuestionsTable
Întrebări pentru testul RIASEC.

| Coloană   | Tip      | Descriere                          |
|-----------|----------|------------------------------------|
| id        | TEXT    | ID întrebare                       |
| body      | TEXT    | Text întrebare                     |
| type      | TEXT    | Tip (ex: "likert")                 |
| dimension | TEXT?   | Dimensiune RIASEC (nullable)       |
| weight    | REAL    | Greutate (default 1.0)             |
| options   | TEXT?   | Opțiuni răspuns (JSON, nullable)   |

#### TestResultsTable
Rezultate teste utilizator.

| Coloană    | Tip       | Descriere                          |
|------------|-----------|------------------------------------|
| id         | TEXT     | ID rezultat                        |
| code       | TEXT     | Cod RIASEC (ex: "RIA")             |
| scoresJson | TEXT     | Scoruri detaliate (JSON)           |
| createdAt  | DATETIME | Dată creare                        |

#### UserAnswersTable
Răspunsuri utilizator la întrebări.

| Coloană       | Tip      | Descriere                          |
|---------------|----------|------------------------------------|
| id            | INTEGER | ID auto-increment                  |
| resultId      | TEXT    | Referință la TestResultsTable.id   |
| questionId    | TEXT    | ID întrebare                       |
| value         | REAL    | Valoare răspuns                    |
| selectedOption| TEXT?   | Opțiune selectată (nullable)       |

#### FavoritesTable
Programe favorite utilizator.

| Coloană    | Tip       | Descriere                          |
|------------|-----------|------------------------------------|
| id         | INTEGER  | ID auto-increment                  |
| programId  | TEXT     | Referință la Programs.id           |
| createdAt  | DATETIME | Dată adăugare (default current)    |

#### DraftResponses
Răspunsuri draft pentru test.

| Coloană    | Tip      | Descriere                          |
|------------|----------|------------------------------------|
| questionId | TEXT    | ID întrebare                       |
| value      | TEXT    | Valoare (string pentru tipuri mixte)|
| valueType  | TEXT    | Tip valoare (num|string|bool)      |

#### KeyValues
Stocare cheie-valoare pentru setări/metadata.

| Coloană | Tip   | Descriere                          |
|---------|-------|------------------------------------|
| key     | TEXT | Cheie                              |
| value   | TEXT | Valoare                            |

### Relații

- **Universities** → **Faculties** (1:N): O universitate are multiple facultăți.
- **Universities** → **Programs** (1:N): O universitate oferă multiple programe.
- **Faculties** → **Programs** (1:N): O facultate oferă multiple programe.
- **Programs** → **FavoritesTable** (1:N): Un program poate fi favorit pentru multiple utilizatori.
- **TestResultsTable** → **UserAnswersTable** (1:N): Un rezultat are multiple răspunsuri.

### Seeding Date

Datele sunt încărcate din fișiere JSON la prima lansare sau când versiunea datelor se schimbă.

- **assets/data/universities.json**: Conține universități cu facultăți și programe. Structură:
  ```json
  {
    "universities": [
      {
        "id": "usm",
        "name": "Universitatea de Stat din Moldova",
        "website": "https://usm.md/",
        "address": "Chisinau",
        "description": "Universitate public in Chisinau.",
        "admissionGuideId": "usm",
        "faculties": [
          {"id": "usm-fmi", "name": "Matematica si Informatica"}
        ],
        "programs": [
          {
            "id": "usm-lic-informatica",
            "name": "Informatica",
            "faculty_id": "usm-fmi",
            "language": "RO",
            "duration": "3 ani",
            // ... alte câmpuri
          }
        ]
      }
    ]
  }
  ```
- **assets/data/questions.json**: Întrebări test RIASEC.
- **assets/data/admission_guides.json**: Ghiduri admitere per universitate.

Versiunea datelor e stocată în `KeyValues` cu cheia `data_version`. Dacă versiunea locală < versiunea cod (3), se reimportă datele.

### Conversii Tipuri

- **StringListConverter**: Convertește List<String> ↔ String (join/split cu '|').
- Alte câmpuri JSON sunt serializate ca string.

## Instalare și Rulare

1. **Instalare dependențe**:
   ```bash
   flutter pub get
   ```

2. **Generare cod**:
   ```bash
   flutter pub run build_runner build
   ```

3. **Rulare**:
   ```bash
   flutter run
   ```

## Contribuții

Proiect open-source. Pentru contribuții, deschide issue/PR pe GitHub.

## Licență

MIT License.
