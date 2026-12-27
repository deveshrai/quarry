# The parts of Quarry

Quarry is being divided into parts that can be worked on, and used, one at a time.

| Part | Where | What it is | Status |
|---|---|---|---|
| **Quarry** | this repository | The IDE for Android: Qt Creator and Qt with their patches, the toolchain, and the APK | [Released](https://github.com/deveshrai/quarry/releases) |
| **Samples** | [quarry-samples](https://github.com/deveshrai/quarry-samples) | 21 complete apps, 35 projects, and more to come. They build in any Qt | In every Quarry |
| **Facet** | [facet](https://github.com/deveshrai/facet) | An app of its own for editing QML with a live preview, for Android, macOS, Windows and Linux | [Works on the Mac, no release yet](https://github.com/deveshrai/facet/blob/main/docs/PLAN.md) |

## How they fit together

- **Quarry gets the parts, not the other way round.** A part never needs this repository to build or to
  make sense.
- **The newest samples, every time.** `scripts/package-ide-apk.py` runs `scripts/fetch-samples.sh`,
  which gets the latest commit into `samples/quarry`. Work there that isn't pushed is left alone; a
  release refuses to be made from it.
- **Every release says what it had.** The samples' commit is in *Help › Licenses…* and in
  [THIRD-PARTY.md](THIRD-PARTY.md), and `QUARRY_SAMPLES_REF=<commit>` gets those back. To work on a
  sample, change it in `samples/quarry`, which is a clone of its repository, and try it with
  `scripts/package-ide-apk.py --dev`.
- **Each part has its own license.** The IDE is GPL-3.0 because Qt Creator is. The samples are MIT or
  Apache-2.0. See [LICENSING.md](LICENSING.md).

## When something becomes a part

When at least two of these are true: it's useful without the rest, it changes at its own pace, other
people would work on it alone, or it needs another license. Otherwise it stays here: every
repository more is one more to keep in step.

## What could be next

Ideas to plan, not decisions.

| Candidate | Why | What speaks against it |
|---|---|---|
| **Qt for Android, with Quarry's patches** (`patches/qtbase`, `build-qt-android.sh`) | It changes rarely and takes longest to build. Built once and downloaded, it would let someone work on the IDE without building Qt. Many fixes help every Qt app on Android, and could go to Qt itself | Its patches are often made together with the IDE's |
| **The toolchain** (`toolchain-set`, `termux`, `patches/ninja`) | Compilers and tools for any IDE on Android, not only this one | Tied to Quarry's folder on the device: another app would have to be built for its own |
| **Project templates** | Starting points smaller than the samples | None exist yet beyond Qt Creator's own |
| **The test driver** (`scripts/uitest.py` and its part in the IDE) | Drives any Qt Widgets app on Android | Only used here so far |

Qt for Android would be the most useful one to do next.
