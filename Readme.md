# Processing projects

Collection of personal creative-coding projects written in [Processing](https://processing.org/) (Java mode).

This repository gathers small sketches and larger experiments exploring **mathematics, geometry, physics simulation, generative art and simple games**. Each folder is a standalone Processing sketch (or a group of related sketches) that can be opened and run directly from the Processing IDE.

---

## Processing 

Processing is a graphics library and (IDE) built for the electronic arts, new media art, and visual design communities with the purpose of teaching non-programmers the fundamentals of computer programming in a visual context.

- Website : https://processing.org/
- Wikipedia : https://en.wikipedia.org/wiki/Processing

### Required libraries

Some sketches rely on external libraries, installable from *Sketch → Import Library → Manage Libraries…*:

| Library | Projects |
|---|---|
| **PeasyCam** | 3D Sierpinski fractals (camera orbit) |
| **Video** | `VORONOI/VORONOI_LIVE` (webcam input) |
| **SVG** | `VORONOI/VORONOI_MAP` (vector export) |

Sketches that use images (textures, artworks, sprites) expect them in the same folder as the `.pde` file, as provided in the repository.

---

## Projects

### Mathematics & geometry


- **ENCLOSING_POLYGON** - Computational geometry on random point clouds : 
    - `convex_hull` builds the convex hull 
    - `min_circle_circum_triangle` finds the minimal enclosing circle and a circumscribed triangle.

- **MULTIPLE** - Animated "times table on a circle" : points on a circle are connected to their multiples, producing cardioid-like patterns as the factor varies.

- **PI** - Monte Carlo estimation of π by randomly throwing points into a square and counting those that land inside the inscribed circle.

- **PRIME_NUMBER** - Visualizes prime numbers by highlighting them on a grid of numbered cells.

- **Racine_n_ieme** - Plots the n-th roots of unity in the complex plane, drawn on the unit circle as a regular polygon.

- **SUITEs_FONCTIONs** - Plots sequences of functions (such as *fₙ(x) = 1/nˣ*) to visualize how they converge.

- **Spirale_de_Fibonacci** - Draws the Fibonacci (golden) spiral built from successive squares.

- **STAR_STYLE** - String-art style "star" made by connecting graduated points along the X and Y axes with straight lines.


### Fractals (`FRACTAL/`)

- **Arbre** - Recursive fractal tree whose branching angle can be animated or adjusted with the mouse.

- **Flocon** - Snowflake grown by diffusion-limited aggregation, with six-fold symmetry.

- **Julia** - Renders a Julia set of the complex plane.

- **Koch** - Koch curve and Koch snowflake, refined one generation per mouse click.

- **Mandelbrot** - Mandelbrot set renderer with progressive iterations and zoom.

- **NEWTON** - Newton fractal : coloring the complex plane by the polynomial root that Newton's method converges to.

- **Sierpinski** - Sierpinski triangle and carpet in 2D, plus 3D versions (cube / Menger sponge, pyramid, tetrahedron) viewable with PeasyCam.


### Voronoi & Delaunay (`VORONOI/`)

- **VORONOI_1** - First Voronoi approach: a grid of cells, each linked to its closest seed point.

- **VORONOI_2** - Pixel-based Voronoi / distance field where pixels darken closer to the seeds, with movable points.

- **VORONOI_3** - Delaunay triangulation (Bowyer-Watson algorithm with a super-triangle), used to derive the Voronoi diagram.

- **VORONOI_LIVE** - Real-time Voronoi effect applied to the webcam feed.

- **VORONIZING_ART** - Turns famous artworks (Mona Lisa, The Great Wave, Starry Night) into Voronoi mosaics.

- **VORONOI_MAP** - Delaunay/Voronoi maps built from specific geographic coordinates. (subway station, train station etc.)


### Physics & simulation

- **DOUBLE_PENDULUM** - Simulation of the chaotic motion of a double pendulum from its equations of motion.

- **Tir Balistique** - Computes and draws the ballistic trajectory needed to hit a target from a given launch speed.

- **Wave** - Animated sine wave made of moving dots.


### Space & 3D

- **La_Terre** - Textured 3D Earth and Sun spheres rendered in P3D.

- **Systeme solaire** - 3D solar system with textured planets orbiting the Sun (`Systeme_solaire`) and an Earth-Sun-Moon model (`Terre_Soleil`).


### Generative art & effects

- **Neige** - Particle system of falling, fading snowflakes.

- **bug_art** - Generative "rain" artwork made of random vertical streaks.


### Games

- **Demineur** - A playable Minesweeper 

---

## Results Overview

<div align="center">
  <img src="./VORONOI/VORONIZING_ART/ART/4_19_14_38.jpg" alt="ex1" width="40%"/>
  <img src="./VORONOI/VORONIZING_ART/ART/3_31_20_1.jpg" alt="ex2" width="46.5%"/>
</div>


