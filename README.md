## General Description

The application will have **3 screens**:

1. **Home Screen**: Chain information and button to view branches
2. **Branch List**: TableView with all branches
3. **Branch Detail**: Complete information with integrated map

---

## 2.1 Initial Setup (5 points)

### Requirements
- [ ] Create a new Xcode project called "DonBigotes"
- [ ] Configure the project to use **programmatic UIKit**
- [ ] Configure `SceneDelegate` to start the app programmatically
- [ ] Add the `don_bigotes.json` file to the project
- [ ] Add location permission in `Info.plist`

---

## 2.2 Data Models (15 points)

### Requirements
- [ ] Create the necessary models to decode the JSON
- [ ] All models must conform to `Codable`
- [ ] Correctly handle days that are closed

---

## 2.3 Home Screen (20 points)

### Requirements
- [ ] Create `HomeViewController` programmatically
- [ ] Create `HomeViewModel` to manage data
- [ ] Display:
  - Store logo (image from URL or placeholder)
  - Chain name (large font)
  - Slogan
  - Description (in a scroll view if necessary)
  - "View Branches" button
- [ ] The button must navigate to the branch list

<img width="477" height="907" alt="Captura de pantalla 2026-02-07 a la(s) 1 03 02 p m" src="https://github.com/user-attachments/assets/8cb45ad2-eee5-4bbe-a0d3-4c4e433ba1d0" />

## 2.4 Branch List (20 points)

### Requirements
- [ ] Create `BranchListTableViewController`
- [ ] Create `BranchListViewModel`
- [ ] Each cell must show:
  - Branch name
  - Address
- [ ] When selecting a cell, navigate to the branch detail
- [ ] Navigation must be with **push** (inside a `UINavigationController`)
<img width="477" height="907" alt="Captura de pantalla 2026-02-07 a la(s) 1 03 21 p m" src="https://github.com/user-attachments/assets/45221866-7f4a-4b16-9e69-0ff5798012ec" />

---

## 2.5 Branch Detail with Map (40 points)

### Requirements
- [ ] Create `BranchDetailViewController` programmatically
- [ ] Create `BranchDetailViewModel`
- [ ] The screen must show **in the same view**:
  - Branch name
  - Full address
  - Phone number
  - Opening hours (Monday-Friday, Saturday, Sunday)
  - If a day is closed, show "Closed"
  - List of available services
  - **Map with the branch location**
- [ ] The map must:
  - Show a **pin** at the branch location
  - Have an **appropriate zoom** to clearly see the location
  - **NOT** need to show user location
- [ ] The design must use `UIScrollView` to allow scrolling if content is long
- [ ] The map must have a fixed size (e.g., 300 pts height)
<img width="477" height="907" alt="Captura de pantalla 2026-02-07 a la(s) 1 04 16 p m" src="https://github.com/user-attachments/assets/613d3182-ba2c-4f99-88a1-580a168fd9f3" />

---



## Suggested Project Structure

```
DonBigotes/
├── AppDelegate.swift
├── SceneDelegate.swift
├── Models/
│   ├── Store.swift
│   ├── Branch.swift
│   └── OpeningHours.swift
├── Home/
│   ├── HomeViewController.swift
│   └── HomeViewModel.swift
├── BranchList/
│   ├── BranchListViewController.swift
│   └── BranchListViewModel.swift
├── BranchDetail/
│   ├── BranchDetailViewController.swift
│   └── BranchDetailViewModel.swift
├── Resources/
│   └── don_bigotes.json
└── Info.plist
```

---

## Extra Points (Optional)

- **+10 points**: Add a search bar in the branch list
- **+5 points**: Implement Dark Mode correctly
- **-10 points**: Use of `print` statements

