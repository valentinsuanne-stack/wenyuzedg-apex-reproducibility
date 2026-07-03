# 04. MATLAB Runtime Bridge

## Purpose

The MATLAB Runtime Bridge gives Wenyu runtime awareness:

- start or attach MATLAB session
- execute code
- run script
- run selected section
- interrupt execution
- get runtime state
- list workspace variables
- inspect a variable safely
- capture warnings and errors
- list/export recent figures
- record execution history

## Recommended Location

```text
<ZED_SOURCE_ROOT>/tools/matlab-runtime-bridge/
```

Recommended structure:

```text
matlab-runtime-bridge/
  main.py
  README.md
  config.example.json
  config.local.example.json
  schemas/
  src/
  tests/
  logs/
  runtime-data/
  .wenyu/
```

## Runtime Records

Execution records should be written outside source code when possible:

```text
<WENYU_RUNTIME_ROOT>/.wenyu/runtime/
  sessions/
  executions/
  figures/
  errors/
  experiments/
```

## Required Tool Interface

Expose these operations to ACP or MCP-compatible tools:

```text
matlab_start_session
matlab_get_state
matlab_execute_code
matlab_run_script
matlab_run_section
matlab_interrupt
matlab_list_variables
matlab_inspect_variable
matlab_get_last_error
matlab_get_recent_figures
matlab_get_history
```

## Permission Policy

Auto-safe:

```text
get_state
list_variables
inspect_variable
get_last_error
get_recent_figures
get_history
```

Require confirmation or controlled execution:

```text
execute_code
run_script
run_section
interrupt
restart_session
stop_session
```

Never allow silent destructive behavior:

- deleting user files
- overwriting raw simulation data
- changing key physical parameters without explicit request
- modifying a core Hamiltonian and presenting the output as user-approved science
- ignoring MATLAB warnings

## RuntimeState Schema

```json
{
  "session_id": "string",
  "state": "stopped|starting|ready|busy|idle|interrupted|restarting|error|exited|unavailable",
  "matlab_version": "string|null",
  "process_id": "number|null",
  "started_at": "ISO-8601|null",
  "current_directory": "string|null",
  "active_script": "string|null",
  "last_execution_id": "string|null",
  "busy": "boolean",
  "available": "boolean"
}
```

## VariableSummary Schema

```json
{
  "name": "string",
  "matlab_class": "string",
  "shape": "string",
  "dimensions": [0],
  "num_elements": 0,
  "memory_bytes": 0,
  "is_complex": false,
  "is_sparse": false,
  "is_struct": false,
  "is_cell": false,
  "is_table": false,
  "has_children": false,
  "preview": {},
  "statistics": {},
  "warnings": []
}
```

## Safe Variable Inspection

Do not dump large matrices.

Default policy:

- scalar: full value
- small array: limited preview
- large array: shape, class, statistics, head/tail slices
- complex matrix: real/imag/abs/phase summaries
- sparse matrix: sparsity and nonzero statistics
- struct: limited field tree
- cell: type summary
- table: column names, types, row count, limited preview

Optional diagnostics:

```text
nan_inf
shape
sparsity
symmetry
hermitian
anti_hermitian
normalization
eigenvalue_count
condition_number
range
outliers
approximately_real
approximately_diagonal
```

Expensive diagnostics must be opt-in.

## Smoke Test MATLAB Script

```matlab
a = 1 + 1;
v = 1:10;
z = [1+2i, 3-4i; -2+0.5i, 0];
s = sparse([1 3 5], [2 4 6], [10 20 30], 10, 10);
T = table((1:3)', ["a";"b";"c"], 'VariableNames', {'idx','label'});
figure;
plot(v, v.^2);
title('Wenyu MATLAB smoke figure');
warning('wenyu:smoke', 'smoke warning');
```

Expected:

- state changes to busy then ready/idle
- variables listed
- scalar inspected fully
- vector summarized
- complex matrix summarized
- sparse matrix summarized
- warning recorded
- figure detected
- execution record written

## Failure Mode

If MATLAB Engine API is unavailable, use a CLI fallback:

- temporary `.m` file
- `matlab -batch`
- JSON/MAT output files
- stdout/stderr capture
- warning/error parsing

Do not stop development solely because the Engine API is unavailable.

