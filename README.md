# Unofficial BARAM CFD Container (Xvfb + noVNC)

<img width="1920" height="1016" alt="Screenshot 2026-12-22 at 17 29 26" src="https://github.com/user-attachments/assets/e1788b19-ba9a-4d7c-9d39-fa732bf3303a" />


An independent, community-built `linux/amd64` Docker image packaging **BARAM** (`baramFlow` and `baramMesh`) with an embedded **Xvfb + Mesa (`llvmpipe`) + noVNC** virtual display. Run BARAM's full 3D VTK graphical interface directly in any web browser on Intel macOS, Linux, or Windows without X11/GLX driver crashes.

> **Disclaimer:** This is an **unofficial community image**. It is not affiliated with, approved by, or endorsed by **NEXTFOAM Co., Ltd.** (developer of BARAM®) or **OpenCFD Limited** (producer and distributor of OpenFOAM® and owner of the OPENFOAM® and OpenCFD® trademarks).

---

## Quick Start

Navigate to any local CFD project directory and launch **BaramFlow**:

```bash
docker run -it --rm \
  --shm-size=2g \
  -p 6080:6080 \
  -v "\$(pwd):/workspace" \
  codewithlennylen/baramcfd-unofficial:v26.2.0 flow
```

<img width="1919" height="1064" alt="Screenshot 2026-12-24 at 13 08 04" src="https://github.com/user-attachments/assets/79e948bd-7a55-4770-be3d-a3ab67a667e9" />


To launch **BaramMesh** instead, pass `mesh` at the end:

```bash
docker run -it --rm \
  --shm-size=2g \
  -p 6080:6080 \
  -v "\$(pwd):/workspace" \
  codewithlennylen/baramcfd-unofficial:v26.2.0 mesh
```

1. Open **`http://localhost:6080/vnc.html`** in your browser and click **Connect**.
2. Save or open your simulation cases inside **`/workspace`** so all meshes and results persist directly in your host directory.
3. For post-processing, open the generated `case/baram.foam` file directly in native ParaView on your host machine.

*(Note: `--shm-size=2g` allocates sufficient shared memory for OpenMPI parallel solver runs.)*

---

## Included Components & Versions

* **Base OS:** Ubuntu 22.04 LTS (`x86_64`)
* **BARAM GUI:** `nextfoam/baram` (Python 3.11 + PySide6 + VTK)
* **Solvers:** NextFOAM prebuilt Linux solvers (`26.2.0`) + OpenMPI
* **Display Stack:** `Xvfb` (`1440x900x24` with GLX), Mesa software OpenGL (`llvmpipe`), `fluxbox`, `x11vnc`, and `noVNC` (`6080`)

---

## License & GPLv3 Source Code Notice

This container image distributes free, open-source software licensed under the **GNU General Public License v3.0 (GPL-3.0)**:

* **Build Scripts & Corresponding Source Archive:** `https://github.com/codewithlennylen/baram-docker` *(contains the `Dockerfile`, `start-baram` entrypoint script, and archived/tagged source code corresponding to the bundled binaries as required by GPLv3 Section 6)*.
* **Upstream BARAM GUI Source (GPL-3.0):** https://github.com/nextfoam/baram
* **Upstream NextFOAM Solver Source (GPL-3.0):** https://github.com/nextfoam/nextfoam-cfd
* **Full GPL-3.0 License Text:** `/workspace/baram/LICENSE` inside the container

## Misc: Paraview

- Not included in this Docker image
- The screenshot below is from a native Paraview installation

<img width="1919" height="1064" alt="Screenshot 2026-12-22 at 18 26 35" src="https://github.com/user-attachments/assets/890e1284-ca87-487a-affa-0cbbf1a6afab" />

