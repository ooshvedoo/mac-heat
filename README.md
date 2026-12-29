# mac-heat

Zero-`sudo`, read-only macOS heat & CPU anomaly CLI built in [Blood](https://github.com/anomalyco/blood).

## Install

```sh
git clone https://github.com/ooshvedoo/mac-heat.git
cd mac-heat
./install.sh
source ~/.zshrc
```

## Usage

```sh
mac-heat                         # 2s live thermal & CPU anomaly scan
mac-heat --interval 5 --top 10   # 5s window, top 10 groups
mac-heat --json                  # machine-readable JSON output
mac-heat --from-file <snap>      # replay saved snapshot offline
```

## Output

- **Verdict**: `OK`, `ELEVATED`, or `CRITICAL`
- **Signals**: `load1m`, `cores`, `speed_limit` (`pmset`), `mem_pressure`
- **Anomalies**: Grouped by app/binary with `PROCS`, `CPU%`, `RSS(MB)`, `REASONS` (`SUSTAINED_CPU`, `MULTI_PROCESS_GROUP`, `MEM_PRESSURE`, `LOAD_SATURATION`, `THERMAL_THROTTLE`), and a read-only `ps` inspection hint.
