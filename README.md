# vodka-better
VODKA BETTER – independent graphics performance and diagnostics project
# VODKA BETTER

\<h3 align="center">A community-driven graphics performance and rendering technology project.\</h3>

\<p align="center">   \<strong>Better frame pacing. Smarter resource management. Deeper performance insights.\</strong> \</p>

\<p align="center">   \<img src="[https://img.shields.io/badge/Project-VODKA%20BETTER-blueviolet?style=for-the-badge](https://img.shields.io/badge/Project-VODKA%20BETTER-blueviolet?style=for-the-badge)" />   \<img src="[https://img.shields.io/badge/Status-Early%20Development-orange?style=for-the-badge](https://img.shields.io/badge/Status-Early%20Development-orange?style=for-the-badge)" />   \<img src="[https://img.shields.io/badge/Platform-Windows-blue?style=for-the-badge](https://img.shields.io/badge/Platform-Windows-blue?style=for-the-badge)" /> \</p>

---

## About

**VODKA BETTER** is an independent community development project focused on graphics performance, rendering technology, frame pacing, resource management, and advanced performance diagnostics.

The project aims to build on publicly available VODKA technology and its documented architecture, while exploring improvements, new tools, and independently developed components.

Our goal is to create a more transparent, maintainable, and capable graphics technology project with a strong focus on real-world performance and stability.

This is not simply about achieving a higher average FPS number. Smooth frame delivery, consistent performance, predictable resource usage, and responsive controls are equally important.

## Project Vision

Modern graphics applications face several challenges:

- Unstable frame times and inconsistent frame delivery.
- Inefficient GPU and memory resource utilization.
- Texture streaming bottlenecks.
- VRAM allocation pressure.
- Input latency and synchronization overhead.
- Difficult-to-understand performance problems.
- Limited visibility into rendering behavior.

VODKA BETTER aims to investigate these areas and develop practical solutions through measurable improvements, careful testing, and maintainable engineering.

## Core Development Areas

### 1. Frame Pacing & Frame-Time Stability

Consistent frame delivery is one of the most important aspects of a smooth rendering experience.

Planned work includes:

- Frame-time analysis.
- Frame pacing diagnostics.
- Frame-time variance monitoring.
- Presentation timing analysis.
- Stutter detection.
- Synchronization diagnostics.
- Low-percentile performance measurements.

**Goal:** Improve consistency, not just peak FPS.

### 2. Texture Streaming & Resource Management

Efficient resource management is essential for modern graphics workloads.

Planned development includes:

- Texture memory monitoring.
- Resource allocation diagnostics.
- Streaming behavior analysis.
- Memory pressure detection.
- Resource lifetime tracking.
- Texture loading performance measurements.
- Detection of inefficient resource usage.

**Goal:** Make resource usage more predictable and easier to diagnose.

### 3. GPU Performance & VRAM Monitoring

Understanding what the GPU is doing is essential when investigating performance problems.

Planned tools include:

- GPU utilization monitoring.
- Dedicated VRAM usage.
- Shared GPU memory monitoring.
- Memory allocation tracking.
- GPU workload diagnostics.
- Frame-time correlation.
- Performance logging.

**Goal:** Provide useful information instead of relying on guesses.

### 4. Input Latency & Responsiveness

A smooth experience should also feel responsive.

Research areas include:

- Input-to-render timing measurements.
- Presentation queue analysis.
- Frame synchronization.
- Latency diagnostics.
- Responsiveness testing.

**Goal:** Understand and reduce avoidable latency where technically possible.

### 5. Frame Generation Technology

Frame Generation is an important area of modern graphics development.

VODKA BETTER intends to investigate supported and officially documented technologies, including:

- NVIDIA DLSS Frame Generation.
- AMD FSR Frame Generation.
- Supported vendor SDK integrations.
- Frame pacing interactions.
- Frame Generation performance telemetry.
- Compatibility and capability detection.

All integrations must respect the relevant SDK licenses, hardware requirements, and distribution conditions.

**Goal:** Build a reliable understanding of Frame Generation technology and its performance characteristics.

### 6. Stability & Reliability

Performance is meaningless if the application is unstable.

Development priorities include:

- Crash diagnostics.
- Logging improvements.
- Error reporting.
- Configuration validation.
- Resource cleanup.
- Reproducible testing.
- Regression testing.

**Goal:** Make stability a core engineering priority.

---

## Technical Direction

The technology stack will be determined by inspecting the existing source code and its actual dependencies.

Potential areas of investigation include:

| Technology     | Purpose                                                  |
| -------------- | -------------------------------------------------------- |
| Rust           | Systems programming and performance-sensitive components |
| Direct3D 12    | Modern Windows graphics API                              |
| Vulkan         | Cross-platform graphics API research                     |
| HLSL           | Shader development                                       |
| CMake          | Native build configuration where appropriate             |
| Git            | Version control                                          |
| GitHub Actions | Automated builds and testing                             |

These are investigation targets, not claims that every technology is already implemented.

## Development Philosophy

VODKA BETTER follows several principles:

**Preserve working technology**

Existing architecture and functioning components should be understood before major changes are made.

**Measure before optimizing**

Every performance improvement should be supported by measurements or reproducible testing.

**Avoid unnecessary rewrites**

A complete rewrite is not automatically better than improving an existing implementation.

**Keep development transparent**

Changes should be documented, reviewed, and traceable through Git history.

**Prioritize stability**

Experimental features should not compromise the reliability of established functionality.

**Respect licensing**

Original project licenses, attribution requirements, third-party SDK licenses, and redistribution restrictions must be respected.

---

## Roadmap

### Phase 1 — Foundation

- [x] Create the VODKA BETTER GitHub repository.
- [x] Establish project identity.
- [ ] Inspect the original VODKA source code.
- [ ] Review upstream architecture and dependencies.
- [ ] Verify license and attribution requirements.
- [ ] Establish development branches.
- [ ] Document build instructions.
- [ ] Establish baseline testing.

### Phase 2 — Diagnostics

- [ ] Frame-time monitoring.
- [ ] GPU utilization monitoring.
- [ ] VRAM monitoring.
- [ ] Resource allocation diagnostics.
- [ ] Logging improvements.
- [ ] Performance report generation.

### Phase 3 — Performance Research

- [ ] Frame pacing analysis.
- [ ] Texture streaming investigation.
- [ ] Memory pressure diagnostics.
- [ ] Input latency measurements.
- [ ] Rendering bottleneck analysis.

### Phase 4 — Advanced Graphics

- [ ] Investigate official Frame Generation SDKs.
- [ ] Evaluate supported rendering technologies.
- [ ] Develop independent diagnostic components.
- [ ] Improve performance telemetry.
- [ ] Expand hardware capability detection.

### Phase 5 — Stability & Release

- [ ] Automated testing.
- [ ] Regression testing.
- [ ] Documentation improvements.
- [ ] Release packaging.
- [ ] Versioned releases.
- [ ] Community feedback.

*Roadmap items are planned goals, not completed or guaranteed features.*

---

## Repository Structure

The repository structure will follow the existing source architecture wherever practical.

A possible organizational structure for new independent components:

```text
vodka-better/
│
├── README.md
├── CHANGELOG.md
├── CONTRIBUTING.md
├── LICENSE
├── .gitignore
│
├── docs/
│   ├── architecture/
│   ├── development/
│   └── performance/
│
├── tools/
│   └── diagnostics/
│
├── tests/
│
└── .github/
    └── workflows/
```

This is a proposed structure. Existing upstream source directories should be preserved rather than moved merely to match this example.

## Performance Testing

Performance improvements should be evaluated using reproducible measurements.

Useful metrics include:

| Metric          | What it tells us                         |
| --------------- | ---------------------------------------- |
| Average FPS     | Overall rendering throughput             |
| 1% Low FPS      | Lower-end frame-rate consistency         |
| 0.1% Low FPS    | Severe frame-time instability            |
| Frame Time      | Time required to produce a frame         |
| VRAM Usage      | Dedicated GPU memory consumption         |
| GPU Utilization | GPU workload level                       |
| Input Latency   | Responsiveness of the rendering pipeline |

Comparisons should use consistent hardware, settings, workloads, and testing conditions.

## Contributing

Contributions and technical discussions are welcome.

Before submitting changes:

1. Understand the existing implementation.
2. Keep changes focused.
3. Document new functionality.
4. Include relevant testing information.
5. Avoid committing generated binaries, private credentials, or copyrighted third-party assets.
6. Clearly identify experimental features.

Please use GitHub Issues for bug reports and feature discussions.

## Licensing & Attribution

VODKA BETTER is an independent community development project.

The original VODKA project and its contributors retain their respective ownership and attribution.

Before incorporating or redistributing upstream code, dependencies, SDKs, or assets, their licenses and applicable conditions must be reviewed.

The license for this repository and any independently developed components will be documented clearly.

## Disclaimer

VODKA BETTER is an independent development project and is not affiliated with, endorsed by, or officially supported by NVIDIA, AMD, Microsoft, or Rockstar Games.

Product names and trademarks belong to their respective owners.

No proprietary game files, copyrighted game assets, or unauthorized binaries are intended to be distributed through this repository.

---

## Project Status

**Current status: Early Development**

The initial focus is source-code inspection, architecture documentation, repository setup, and establishing a reliable development foundation.

No performance improvements or compatibility claims should be considered verified until they have been implemented and tested.

---

\<p align="center">
&#x20; \<strong>VODKA BETTER\</strong>\<br/>
&#x20; \<i>Built with engineering. Improved through testing.\</i>
\</p>
