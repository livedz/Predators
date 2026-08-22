# Apex Predators

Apex Predators is an iOS app built with **SwiftUI** that lets users explore dinosaurs featured throughout the Jurassic Park and Jurassic World movies.

The app provides an interactive catalogue of dinosaurs, detailed information about their movie appearances, and a map experience that visualizes dinosaur locations.

## Features

* 🦖 Browse dinosaurs from the Jurassic Park and Jurassic World franchise
* 🔎 Search dinosaurs by name
* 🎬 Filter dinosaurs by movie
* ↕️ Sort and filter the dinosaur list
* 🏷️ Identify dinosaurs by habitat/type, such as land and air
* 📖 View detailed information about individual dinosaurs
* 🎥 Explore memorable movie moments for each dinosaur
* 🎞️ See which Jurassic movies each dinosaur appears in
* 🗺️ View dinosaur locations using Apple Maps
* 📍 Display multiple dinosaurs geographically on an interactive map
* 🛰️ Switch between different map presentations
* 🌙 Dark-mode interface built with SwiftUI

## Screenshots

<p align="center">
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-23 at 00 12 14" src="https://github.com/user-attachments/assets/5eb860a5-0532-44a4-b87c-2fb0eca0b0de" />
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-23 at 00 13 16" src="https://github.com/user-attachments/assets/febd66d5-4f06-4218-b8be-44e55985c076" />
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-23 at 00 13 44" src="https://github.com/user-attachments/assets/8dde10d8-77ae-446c-bf2e-092e3b387b3a" />
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-23 at 00 14 11" src="https://github.com/user-attachments/assets/05cfec77-fece-4cd1-a585-fb04e9f4dbf3" />
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-23 at 00 01 42" src="https://github.com/user-attachments/assets/76871f0f-ef0f-46a1-9120-dfdecb9b1809" />
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-23 at 00 01 10" src="https://github.com/user-attachments/assets/8315c51d-ef99-4f90-9dd8-58a784519ac6" />
<img width="1206" height="2622" alt="Simulator Screenshot - iPhone 17 Pro - 2026-08-23 at 00 01 22" src="https://github.com/user-attachments/assets/8627670e-3064-4af4-aab0-9de39ea8a622" />
</p>

## App Overview

### Dinosaur Catalogue

The main screen presents a searchable list of dinosaurs with their images, names, and type classifications.

Users can quickly browse the collection or search for a specific dinosaur.

### Movie Filtering

Dinosaurs can be filtered based on their appearances throughout the Jurassic franchise, including:

* Jurassic Park
* The Lost World: Jurassic Park
* Jurassic Park III
* Jurassic World
* Jurassic World: Fallen Kingdom
* Jurassic World: Dominion

This makes it easy to explore which dinosaurs appeared in each movie.

### Dinosaur Details

Selecting a dinosaur opens a detailed view containing additional information about the dinosaur.

The detail screen includes its image, movie appearances, location information, and descriptions of memorable moments from the films.

### Movie Appearances

Users can view a dinosaur's appearances across the Jurassic movies directly from its detail screen.

For example, the Velociraptor appears throughout multiple movies in both the Jurassic Park and Jurassic World series.

### Interactive Map

The app integrates **MapKit** to provide an interactive geographical view of dinosaur locations.

Users can:

* View individual dinosaur locations
* Explore multiple dinosaurs on the same map
* Navigate and zoom around the map
* Switch between map presentations
* Open location information from a dinosaur's detail screen

## Technologies

* Swift
* SwiftUI
* MapKit
* Core Location
* Xcode
* XCTest / XCUITest

## Architecture

The project separates application models, views, data, and supporting resources to keep the SwiftUI implementation organized and maintainable.

The interface follows SwiftUI's declarative approach, with model data driving list, detail, filtering, and map presentations.

## Getting Started

### Requirements

* macOS
* Xcode
* iOS Simulator or physical iOS device

### Installation

Clone the repository:

```bash
git clone https://github.com/livedz/Predators.git
```

Open the project in Xcode:

```bash
cd Predators
open Predators.xcodeproj
```

Select an iOS simulator or connected device and press **Run** (`⌘R`).

## What This Project Demonstrates

Apex Predators demonstrates several core iOS development concepts, including:

* Building interfaces with SwiftUI
* List and detail navigation
* Search and dynamic filtering
* Menu-based filtering and sorting
* Working with structured model data
* MapKit integration
* Map annotations
* Location-based UI
* Reusable SwiftUI components
* Dark-mode interface design
* iOS navigation and presentation patterns

## Repository

The source code is available on GitHub:

`livedz/Predators`

## License

This project is intended for educational and portfolio purposes.
