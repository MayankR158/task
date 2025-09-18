# Product App (Interview Task)

This Flutter app fetches products from the [DummyJSON API](https://dummyjson.com) and shows them in a responsive grid/list.  
It was built for an interview task within 24 hours.

---

## Features
- **GetX** for state management  
- **SharedPreferences** to store favorites  
- **Pagination** (load more products while scrolling)  
- **Responsive UI**  
  - Mobile → 2 products per row, 10 items per API call  
  - Tablet/Desktop → more items based on screen width  
- **Search products** (local search from fetched data)  
- **Category filter** (from product list categories)  
- **Product detail screen** with favorite button  
- **Favorites screen** (add/remove, stored locally)  
- **Loading, empty and error states**  
- **Slow internet handling** → shows a "Slow Internet" page  

---

## Project Structure

lib/
└── app/
├── data/ # models & API services
├── modules/ # home, detail, favorites, slow_internet (each with binding, controller, view)
├── routes/ # app navigation
├── utils/ # helpers, constants
├── widgets/ # common widgets
└── main.dart # entry point


---

## Notes
- UI kept simple due to time limit (focus on functionality).  
- Shimmer loader added only for product cards.  
- Dark mode not implemented (time constraint).  
- Category filter only shows categories from already fetched products.  

---

✅ Completed main requirements: product list, detail, favorites, search, pagination, responsive UI, error handling , category filter.  



## Setup Instructions

1. **Extract the ZIP** to a folder.  
2. **Open the project** in VS Code or Android Studio.  
3. **Get dependencies**:  
flutter pub get



##  Run the app:

flutter run


The app will launch on a connected device or emulator.
