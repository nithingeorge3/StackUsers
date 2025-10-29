# StackUsers
## Requirements
- iOS 17.0+
- Swift 6.0
- Xcode 15+

## How to run
- Clone the repo:
   ```bash
   git clone https://github.com/nithingeorge3/StackUsers.git
       ```
- Open StackUsers.xcodeproj in Xcode 15+.
- Select the StackUsers scheme and run on iOS 17+.
- No API keys required.

## screens
- On launch: Top 20 Stack Overflow users by reputation.
- Each row: profile image, display name and reputation.
- Follow/Unfollow toggle (local only) with persistence across launches
- If offline/server error: empty state with message and Retry.

## Architecture overview
- UIKit + MVVM-C for clear separation, testability, and control over table list UIs.
- Repository (Data layer): networking + DTO -> Domain mapping.
- Service (Domain layer): applies lightweight, deterministic rules(for this home task we can avoid because we already filtering the lsit from backend. I have added its for showing the layer concept).
- ViewModel (Presentation): UI-ready state, formatting, and user actions
- Factory for dependency setup without third-party DI.
- Model Layers: 
  DTO: API response models (decodable).
  Domain Model: Business logic objects.
  View Model: UI-specific data formatting.
- Swift Concurrency (async/await).
- NSCache for image caching.

<img src="./Docs/mvvmc-architecture.png"  width="100%" height="100%">

## Data flow
- ViewController -> ViewModel -> Service -> Repository -> Network -> Repository(map) -> Service -> ViewModel(state) -> View.

## Screenshots
<img src="./Images/stackusers.png"  width="25%" height="25%">|<img src="./Images/error.png"  width="25%" height="25%">|<img src="./Images/empty.png"  width="25%" height="25%">

## Error & empty states
- Request failure: UsersListState.error(message) + Retry.
- Success but empty list: UsersListState.empty(message).

## Persistence
- Follow/Unfollow stored in UserDefaults as a Set<Int> of followed userIDs.
- Persist across relaunch.

## Image loading
- ImageLoader is wrapping URLSession + NSCache.
- UIImageView has a small helper using a per-view Task (for cancel on reuse).

## Enhancement
- Add code comments and pragma marks for better maintainability.
- In a larger codebase, I would recommend Xcode target-based. modularisation/SPM. For this small demo app, folder-based separation ensures readability and time efficiency.
- Pending UI and snapshot test case.
- Add accessibility/voice over, dynamic text support.
- pagination in list view.
- Supports multiple environments using `.xcconfig` files.
