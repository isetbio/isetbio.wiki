# Validation and testing

ISETBio uses ISETCam's shared test engine and reporting tools
(`TestSuite`, `TestRunner`, `ieTestReport`). Testing runs through the
current subsystem and repository runners in `validate/`, not the retired
`isetvalidate`/`RemoteDataToolbox`/`UnitTestToolbox` infrastructure this
page used to describe.

```matlab
results = isetbioUnitTest;          % core unit suite
results = isetbioUnitTest('full');  % includes FullOnly tests

results = conesUnitTest;            % focused subsystem examples
results = eyemovementUnitTest;
results = opticalimageUnitTest;
```

Tutorial and sample scripts have their own runners, which discover `t_*`
and `s_*` files. A "sample" is a code sample: a standalone `s_*.m` program
in `samples/`. That directory was called `examples/`, and its runner
`isetbioExampleTest`, until December 2026; those names no longer exist.
"Example" now refers only to the runnable code blocks under an `Examples:`
comment inside a source file, which these runners do not execute.

```matlab
tutorialRun = isetbioTutorialTest;
sampleRun  = isetbioSampleTest;

run = isetbioTutorialTest('selection', 't_cMosaicBasic');
run = isetbioSampleTest('selection', 's_matlabConv2');
```

The script runners also have a core mode, the default, and a full mode:

```matlab
tutorialRun = isetbioTutorialTest('mode', 'full');
run = isetbioTutorialTest('mode', 'full', 'start', 't_cMosaicBasic');
```

Two comment markers in a script's source control whether it runs:

| Marker | Core mode | Full mode | Named with `'selection'` |
| --- | --- | --- | --- |
| `% SkipFile` | skipped | skipped | skipped |
| `% SkipUnlessFull` | skipped | run | run |

Use `% SkipFile` for a script that cannot run unattended: it needs
interaction, software that is not always installed such as ISET3d, or data
that is not available. Use `% SkipUnlessFull` for a script that runs
unattended but is too heavy for every pass; the mRGC tutorials are marked
this way. Skipped scripts are still useful reading material.

Scripts under `data/`, `underDevelopment`, `development`, or `library`
directories are excluded by path and are never run by the runners, whatever
marker they carry and whichever mode is used.

### Figure windows

A whole-suite or `'start'` run does not open any figure or app window, so
you can keep working while it runs. The scripts execute in a second MATLAB
process started with `-noFigureWindows`; its output appears in your command
window and the run record is returned as usual. A `'selection'` run executes
the script in your own session with its figures showing. Pass `'visible'` to
override either default:

```matlab
tutorialRun = isetbioTutorialTest('visible', true);   % suite, figures showing
run = isetbioTutorialTest('selection', 't_cMosaicBasic', 'visible', false);
```

A windowless run leaves no script variables in your workspace, so use a
visible run to debug a script.

### Run records

Runs save `checkpoint.mat`, `progress.log`, and `planned-files.txt` under
a timestamped directory in `local/`. Report a completed or interrupted run
with:

```matlab
ieTestReport(run, 'List', {'failed', 'skipped'});
```

For test authoring conventions (colocated `_tests_` directories,
`test_<subject>.m` naming, focused subsystem runners), see the
`matlab-testing` skill in the ISETBio repository.
