"""Figures: schedule timelines (like Figs. 5-8 of the paper) and sensitivity curves."""
from __future__ import annotations

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

from .data_io import Instance  # noqa: E402

ARR_COLOR, DEP_COLOR, EST_COLOR = "#1b9aaa", "#5b4b9a", "#e8a33d"


def plan_rows(inst: Instance) -> list[dict]:
    """The ETA/ETD plan drawn as a 'schedule' (planned runway, estimated time)."""
    return [dict(flight=f.id, op=f.op, wake=f.wake, runway=f.planned_runway or inst.runways[0], time=f.est)
            for f in inst.flights]


def plot_timelines(inst: Instance, panels: dict[str, list[dict]], path: str | Path, title: str = "") -> Path:
    """One panel per schedule; within a panel one vertical lane per runway; time runs upward."""
    n = len(panels)
    fig, axes = plt.subplots(1, n, figsize=(2.2 + 1.6 * n * len(inst.runways) ** 0.5 * 1.3, 7), sharey=True)
    axes = [axes] if n == 1 else axes
    all_t = [r["time"] for rows in panels.values() for r in rows]
    lo, hi = min(all_t) - 40, max(all_t) + 40
    for ax, (name, rows) in zip(axes, panels.items()):
        is_plan = name.lower().startswith(("eta", "plan"))
        for k, rw in enumerate(inst.runways):
            ax.axvline(k, color=EST_COLOR if is_plan else "#a8d5dc", lw=5, alpha=0.6, zorder=1)
        for r in rows:
            x = inst.runways.index(r["runway"])
            arr = r["op"] == "A"
            dx = -0.08 if arr else 0.08
            color = EST_COLOR if is_plan else (ARR_COLOR if arr else DEP_COLOR)
            ax.plot([x, x + dx], [r["time"]] * 2, color=color, lw=1, zorder=2)
            ax.scatter(x + dx, r["time"], s=140, color=color, marker="o", zorder=3, edgecolor="white")
            ax.text(x + dx, r["time"], r["flight"], color="white", ha="center", va="center", fontsize=6.5,
                    fontweight="bold", zorder=4)
            ax.text(x + dx * 2.2, r["time"], f"({r['wake']}) {r['time']:.0f}", ha="right" if arr else "left",
                    va="center", fontsize=6.5, color=color)
        total = sum(r["time"] - inst.flight(r["flight"]).est for r in rows)
        ax.set_title(name if is_plan else f"{name}\ntotal delay = {total:.0f} s", fontsize=9)
        ax.set_xticks(range(len(inst.runways)), inst.runways)
        ax.set_xlim(-0.8, len(inst.runways) - 0.2)
        ax.set_ylim(lo, hi)
        ax.grid(axis="y", ls=":", alpha=0.6)
        for s in ("top", "right"):
            ax.spines[s].set_visible(False)
    axes[0].set_ylabel("time [s]")
    if title:
        fig.suptitle(title, fontsize=10)
    fig.tight_layout()
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(path, dpi=160)
    plt.close(fig)
    return path


def plot_sweep(df, x: str, ys: list[str], path: str | Path, xlabel: str = "", ylabel: str = "",
               title: str = "", labels: dict | None = None, logy: bool = False,
               bands: dict[str, tuple[str, str]] | None = None) -> Path:
    """Line plot of one or more result columns against a swept parameter.
    bands: {y: (lo_col, hi_col)} draws a shaded min-max band around line y."""
    fig, ax = plt.subplots(figsize=(6, 4))
    for y in ys:
        line, = ax.plot(df[x], df[y], marker="o", label=(labels or {}).get(y, y))
        if bands and y in bands:
            lo, hi = bands[y]
            ax.fill_between(df[x], df[lo], df[hi], color=line.get_color(), alpha=0.15, lw=0)
    ax.set_xlabel(xlabel or x)
    ax.set_ylabel(ylabel)
    if logy:
        ax.set_yscale("log")
    if title:
        ax.set_title(title, fontsize=10)
    ax.grid(ls=":", alpha=0.6)
    if len(ys) > 1:
        ax.legend()
    fig.tight_layout()
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(path, dpi=160)
    plt.close(fig)
    return path
