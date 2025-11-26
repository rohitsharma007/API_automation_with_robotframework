# JSONPlaceholder Posts API Robot Suite

A simple, clear Robot Framework suite that validates the public API `https://jsonplaceholder.typicode.com/posts`.

## Features
- Verifies list retrieval returns HTTP 200 and 100 posts
- Validates post schema (`userId`, `id`, `title`, `body`)
- Fetches a specific post by id and checks content
- Creates a post and verifies the API echoes payload (id included)
- Ensures IDs in the list are unique
- Negative test: invalid endpoint returns 404

## Tech Stack
- Python 3.9+
- Robot Framework with `RequestsLibrary`

## Project Structure
```
.
├── README.md
├── pytest.ini
├── requirements.txt
└── tests/
    ├── conftest.py       # Shared fixtures (base_url, HTTP session)
    └── test_posts_api.py # Tests for /posts endpoint
```

## Setup
1. Create and activate a virtual environment (recommended):
   - macOS/Linux:
     ```bash
     python3 -m venv .venv
     source .venv/bin/activate
     ```
   - Windows (PowerShell):
     ```powershell
     python -m venv .venv
     .\.venv\Scripts\Activate.ps1
     ```

2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

## Run Tests
Execute the Robot suite and write reports to `reports/`:
```bash
robot -d reports tests/robot/PostsAPI.robot
```

Reports are generated under `reports/` (`log.html`, `report.html`, `output.xml`).

## Project Structure
```
.
├── README.md
├── reports/
│   ├── log.html
│   ├── output.xml
│   └── report.html
├── requirements.txt
└── tests/
    └── robot/
        ├── PostsAPI.robot
        └── resources/
            └── common.resource
```

## Notes
- The API is a public test service. POST requests do not create real data but typically return a JSON body with an `id` (e.g. 101) and echo your payload.
- Network connectivity is required to run the tests.
- Uses `RequestsLibrary` and `Evaluate    json.loads($resp.text)` for parsing.
- Extend to other endpoints (comments, users) or add performance checks.

## Extending
- Add response time assertions (e.g., < 1s) for performance checks.
- Validate more endpoints (comments, users) and relationships (e.g., `/posts/{id}/comments`).
- Add contract/schema tests using `jsonschema`.