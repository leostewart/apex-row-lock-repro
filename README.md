# Row Lock Repro

This project reproduces `UNABLE_TO_LOCK_ROW` from multiple Apex test classes updating the same current `User` record in static initializers.

## Create a scratch org

```bash
sf org create scratch \
  --target-dev-hub <dev-hub-alias> \
  --definition-file config/project-scratch-def.json \
  --alias <scratch-org-alias> \
  --set-default \
  --duration-days 3 \
  --wait 10
```

## Deploy

```bash
sf project deploy start \
  --target-org <scratch-org-alias> \
  --source-dir force-app \
  --wait 10
```

## Reproduce

```bash
sf apex run test \
  --target-org <scratch-org-alias> \
  --tests RowLockReproAlphaTest \
  --tests RowLockReproBetaTest \
  --tests RowLockReproGammaTest \
  --tests RowLockReproDeltaTest \
  --tests RowLockReproEpsilonTest \
  --tests RowLockReproZetaTest \
  --tests RowLockReproEtaTest \
  --result-format human \
  --wait 30
```

## Observed result

- Test run id: `707QJ00001QDZGM`
- Failure:

```text
System.DmlException: Update failed. First exception on row 0 with id 005QJ00000UkjC9YAJ; first error: UNABLE_TO_LOCK_ROW, unable to obtain exclusive access to this record or 1 records: 005QJ00000UkjC9YAJ: []
Class.RowLockReproEpsilonTest: line 4, column 1
```

## `IsParallel=false`

Adding `@IsTest(IsParallel=false)` to all seven classes did not reliably fix the issue.

- One run passed:
  - `707QJ00001QDsS2`
- The next rerun failed again with the same row-lock error:
  - `707QJ00001QDg1Q`

Example failure after adding `IsParallel=false`:

```text
System.DmlException: Update failed. First exception on row 0 with id 005QJ00000UkjC9YAJ; first error: UNABLE_TO_LOCK_ROW, unable to obtain exclusive access to this record or 1 records: 005QJ00000UkjC9YAJ: []
Class.RowLockReproZetaTest: line 4, column 1
```
