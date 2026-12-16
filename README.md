# Locate an incomplete episode

**Podcast production** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3104) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#locate-an-incomplete-episode)

**Which recording still needs captions?** An editor wants a writing queue for finished recordings. Starting on an episode without audio would waste a writer's afternoon.

Give each episode two boxes. A recording can be ready even when nobody has filled the transcript box.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-locate-an-incomplete-episode.git
cd example-locate-an-incomplete-episode
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | audio | transcript |
| --- | --- | --- |
| E1 | Ready | Ready |
| E2 | Ready | NULL |
| E3 | NULL | Draft |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.episodes` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, audio, transcript
FROM unishop.episodes
ORDER BY id;
```

Compare all three cards. The third has a draft but no final recording. The second has audio alone.

### 2. Answer the question

```sql
SELECT id
FROM unishop.episodes
WHERE audio = 'Ready'
AND transcript IS NULL;
```

Require ready audio and a missing transcript. Episode two is the one that needs a writer.

```json
[
  {
    "id": "E2"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

What about a transcript marked Draft? Add that case if the team also handles unfinished writing.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
