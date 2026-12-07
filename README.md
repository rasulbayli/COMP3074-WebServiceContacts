# Web Service Contacts – COMP3074 Lab

React Native (Expo) version of the Contact List app. It loads users from
[JSONPlaceholder](https://jsonplaceholder.typicode.com/users), shows them in a `FlatList`,
opens a details screen for the selected user (`GET /users/{id}`), and opens the Android
dialer when the phone number is tapped (`Linking.openURL('tel:...')`).

## Structure
```
App.js                               Native stack navigator (Contacts -> Details)
src/api/usersApi.js                  getUsers() and getUser(id) with fetch + async/await
src/components/ContactRow.js         One contact in the list (name + email)
src/components/DetailRow.js          Label/value row on the details screen
src/screens/ContactListScreen.js     Loading / error (with Retry) / FlatList of users
src/screens/ContactDetailsScreen.js  Loads /users/{id}, shows all fields, tel: link
```

## Run
- Expo: `npm install`, then `npx expo start` and press **a** with an emulator running.
- Android Studio: run `npm install`, open the `android` folder, sync Gradle and press **Run ▶**.
  On Windows, double-click **build-in-android-studio.bat** (builds from `C:\wsc` to avoid the
  260-character path limit).
