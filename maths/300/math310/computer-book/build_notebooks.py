"""Build the notebooks from the paired Python labs, then execute each one.

Run from the repository root with:
    python maths/300/math310/computer-book/build_notebooks.py --kernel academy-geometry

Notebook execution uses the labs directory, so charts.py imports are local.
Notebook output plots are also saved as SVGs for the Computer Book.
"""
import argparse
from pathlib import Path
import re

import nbformat
from nbclient import NotebookClient


def execute_in_process(notebook, directory):
    """Execute each code cell with real IPython display capture."""
    import os
    import sys
    from IPython.core.interactiveshell import InteractiveShell
    from IPython.utils.capture import capture_output
    from matplotlib_inline.backend_inline import configure_inline_support, flush_figures

    previous = Path.cwd()
    shell = InteractiveShell.instance()
    shell.reset(new_session=True)
    import matplotlib

    matplotlib.use("module://matplotlib_inline.backend_inline", force=True)
    shell.displayhook.write_output_prompt = lambda: None
    configure_inline_support(shell, "module://matplotlib_inline.backend_inline")
    sys.path.insert(0, str(directory))
    os.chdir(directory)
    try:
        count = 0
        for cell in notebook.cells:
            if cell.cell_type != "code":
                continue
            count += 1
            with capture_output(stdout=True, stderr=True, display=True) as captured:
                result = shell.run_cell(cell.source, store_history=True)
                flush_figures()
            if result.error_before_exec or result.error_in_exec:
                raise RuntimeError(captured.stdout + captured.stderr) from (
                    result.error_before_exec or result.error_in_exec
                )
            outputs = []
            if captured.stdout:
                outputs.append(nbformat.v4.new_output(
                    "stream", name="stdout", text=captured.stdout
                ))
            if captured.stderr:
                outputs.append(nbformat.v4.new_output(
                    "stream", name="stderr", text=captured.stderr
                ))
            for rich in captured.outputs:
                outputs.append(nbformat.v4.new_output(
                    "display_data", data=rich.data, metadata=rich.metadata
                ))
            cell.outputs = outputs
            cell.execution_count = count
        notebook.metadata["academy_execution"] = "IPython in process"
    finally:
        os.chdir(previous)
        sys.path.pop(0)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--kernel", default="academy-geometry")
    parser.add_argument(
        "--in-process", action="store_true",
        help="Execute with IPython in this process, without launching a kernel.",
    )
    args = parser.parse_args()
    directory = Path(__file__).resolve().parent
    labs = directory / "labs"
    figures = directory / "figures"
    figures.mkdir(exist_ok=True)
    for source in sorted(labs.glob("[0-9][0-9]_*.py")):
        chunks = re.split(r"^# %% \[([^]]+)\]\n", source.read_text(), flags=re.M)
        notebook = nbformat.v4.new_notebook()
        notebook.metadata.kernelspec = {
            "display_name": "Python (Academy Geometry)",
            "language": "python",
            "name": args.kernel,
        }
        # Request vector notebook output without placing IPython magic in scripts.
        notebook.cells.append(nbformat.v4.new_code_cell(
            "from matplotlib_inline.backend_inline import set_matplotlib_formats\n"
            "set_matplotlib_formats('svg')",
            metadata={"tags": ["plot-format"]},
        ))
        for tag, text in zip(chunks[1::2], chunks[2::2]):
            if tag == "markdown":
                markdown = re.sub(r"^# ?", "", text.strip(), flags=re.M)
                notebook.cells.append(nbformat.v4.new_markdown_cell(markdown))
            else:
                notebook.cells.append(nbformat.v4.new_code_cell(
                    text.strip(), metadata={"tags": [tag]}
                ))
        if args.in_process:
            execute_in_process(notebook, labs)
        else:
            client = NotebookClient(
                notebook, timeout=120, kernel_name=args.kernel,
                resources={"metadata": {"path": str(labs)}},
            )
            client.execute()
        for cell in notebook.cells:
            for output in cell.get("outputs", []):
                svg = output.get("data", {}).get("image/svg+xml")
                if svg:
                    name = f"{source.stem}-{cell.metadata['tags'][0]}.svg"
                    (figures / name).write_text(svg)
        nbformat.write(notebook, source.with_suffix(".ipynb"))
        print(f"Executed {source.name}: {len(notebook.cells)} cells")


if __name__ == "__main__":
    main()
