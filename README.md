# FlatCAM
![Logo](doc/images/logo.svg)

## Description

FlatCAM is a PCB prototyping CAD/CAM application that converts your PCB designs into G-Code for CNC routers. It takes industry-standard Gerber and Excellon files from any PCB design software and generates toolpaths for isolation routing, drilling, and board cutout operations.

Whether you're a hobbyist making one-off prototypes or a small-scale manufacturer, FlatCAM provides the tools to go from PCB design to physical board on your CNC machine.

## Key Concepts

### Supported File Formats

| Format | Extension | Description |
|--------|-----------|-------------|
| **Gerber** | `.gbr`, `.gtl`, `.gbl` | Industry-standard format for PCB copper layers, solder masks, and silkscreen |
| **Excellon** | `.drl`, `.xln` | Standard format for drill hole locations and sizes |
| **G-Code** | `.nc`, `.gcode`, `.cnc` | CNC machine instructions (input and output) |
| **SVG** | `.svg` | Scalable Vector Graphics for custom designs |

### Object Types

FlatCAM works with four main object types:

1. **Gerber Object** - Imported PCB layer data (copper traces, pads, masks)
2. **Excellon Object** - Imported drill data (hole positions and tool sizes)
3. **Geometry Object** - Calculated toolpaths for isolation, cutout, or custom shapes
4. **CNC Job Object** - Final G-Code ready for your CNC machine

## Workflow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Gerber    │────>│  Geometry   │────>│   CNC Job   │────>│   G-Code    │
│   (.gbr)    │     │  (toolpath) │     │  (preview)  │     │   (.nc)     │
└─────────────┘     └─────────────┘     └─────────────┘     └─────────────┘

┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Excellon   │────>│   CNC Job   │────>│   G-Code    │
│   (.drl)    │     │  (drilling) │     │   (.nc)     │
└─────────────┘     └─────────────┘     └─────────────┘
```

### Step-by-Step Process

1. **Import Files** - Load Gerber files for copper layers and Excellon files for drill data
2. **Generate Isolation Geometry** - Create toolpaths that isolate copper traces from the surrounding copper
3. **Generate Drill CNC Job** - Convert drill positions to drilling operations
4. **Configure Parameters** - Set cut depth, feed rate, spindle speed, and tool diameter
5. **Generate CNC Job** - Create the final machining operations with toolpath preview
6. **Export G-Code** - Save machine-ready G-Code files for your CNC router

### Double-Sided PCBs

FlatCAM supports double-sided board manufacturing:
1. Create CNC jobs for top layer, mirrored bottom layer, and alignment holes
2. Mill alignment holes and top layer
3. Flip the board using alignment holes for registration
4. Mill the bottom layer

## Features

- **Isolation Routing** - Generate toolpaths to isolate copper traces
- **Copper Clearing** - Remove copper from non-trace areas with multi-tool support
- **Board Cutout** - Create toolpaths to cut the board outline
- **Drilling** - Convert Excellon drill data to drilling G-Code
- **Double-Sided PCB Support** - Tools for alignment and mirroring
- **Bed Leveling** - Compensate for uneven surfaces
- **Multi-Tool Operations** - Use different tools for roughing and finishing
- **OpenGL Visualization** - Fast, hardware-accelerated preview
- **TCL Scripting** - Automate operations with scripts
- **Project Files** - Save and restore complete project state

## Requirements

- Python 3.10 or higher
- Qt5 libraries (installed automatically with PyQt5)

## Installation

### Ubuntu/Debian

```bash
make setup-ubuntu
make install
make run
```

### macOS

```bash
make setup-macos
make install
make run
```

### Manual Installation

```bash
# Create virtual environment
python3 -m venv venv

# Activate virtual environment
source venv/bin/activate  # Linux/macOS
# or
venv\Scripts\activate     # Windows

# Install dependencies
pip install -r requirements.txt

# Run the application
python FlatCAM.py
```

## Usage

### Running the Application

```bash
make run
# or
./venv/bin/python FlatCAM.py
```

### Running Tests

```bash
make test
# or
QT_QPA_PLATFORM=offscreen ./venv/bin/python -m pytest -v
```

### Makefile Commands

| Command | Description |
|---------|-------------|
| `make install` | Create virtual environment and install dependencies |
| `make run` | Run the FlatCAM application |
| `make test` | Run the test suite |
| `make test-coverage` | Run tests with coverage report |
| `make setup-ubuntu` | Install system dependencies (Ubuntu/Debian) |
| `make setup-macos` | Install system dependencies (macOS) |
| `make clean` | Remove virtual environment and cached files |
| `make help` | Show available commands |

## Project Structure

```
FlatCAM/
├── FlatCAM.py          # Main entry point
├── FlatCAMApp.py       # Main application class
├── FlatCAMObj.py       # Object classes (Gerber, Excellon, Geometry, CNCjob)
├── camlib.py           # CAM library with geometry operations
├── ObjectCollection.py # Object management
├── ObjectUI.py         # User interface for objects
├── VisPyCanvas.py      # OpenGL visualization canvas
├── VisPyVisuals.py     # Visual elements for rendering
├── tclCommands/        # TCL command implementations
├── tests/              # Test suite
├── doc/                # Documentation
└── share/              # Shared resources (icons, etc.)
```

## Screenshots

![copper_clear_1.png](doc/images/copper_clear_1.png)
![copper_clear_2.png](doc/images/copper_clear_cnc_job_1.png)
![copper_clear_3.png](doc/images/copper_clear_cnc_job_2.png)

## Contributing

Contributions are welcome! Please follow the [Conventional Commits](https://www.conventionalcommits.org/) format for commit messages:

- `feat:` - New features (triggers minor version bump)
- `fix:` - Bug fixes (triggers patch version bump)
- `docs:` - Documentation changes
- `refactor:` - Code refactoring
- `test:` - Adding or updating tests

## License

(c) 2014-2015 Juan Pablo Caram

FlatCAM is open source software for preparing CNC jobs for PCB manufacturing.

## Resources

- [FlatCAM Website](http://flatcam.org)
- [FlatCAM Documentation](http://flatcam.org/manual/index.html)
- [FlatCAM Tutorial](https://mischianti.org/2020/02/25/flatcam-pratica-tutorial-introduction-installation-and-import-part-1/)
- [PCB Milling Guide](https://altrish.co.uk/wp-content/uploads/2021/02/flatcam-and-milling-pcbs-2021.pdf)
