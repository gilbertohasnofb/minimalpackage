# minimalpackage

A minimal, working example of how to structure a proper installable Python package, covering the directory structure, packaging metadata, a test suite, and contributing guidelines. It's intended as a clean reference and starting point for setting up new Python projects correctly, rather than a tool with functionality of its own.

## Installation

Install via:

```
~$ python3 -m pip install git+https://github.com/gilbertohasnofb/minimalpackage
```

**IMPORTANT**: Remember to change or remove the `LICENSE` file if you are not happy with sharing your own project with the `MIT License`. In the section `[project]` of `pyproject.toml`, you will also want to rename the project, author, email contact, as well as remove the `license` entry if you deleted the `LICENSE` file as per the comment above.

# Contributing

The contributing guidelines can be found in [CONTRIBUTING.md](docs/CONTRIBUTING.md).
