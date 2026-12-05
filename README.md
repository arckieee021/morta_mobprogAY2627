# Mobile Programming Laboratory Activities

**Student:** Marvish Jerrime Morta

**Project:** morta_mobprog

**Course:** Mobile Programming AY 2026–2027

---

## Lab Activity 0A: Flutter Installation and Project Setup

### Laboratory Discussion

During this activity, I prepared my Flutter development environment using Visual Studio Code and the Flutter SDK. I verified my installation using the `flutter --version` and `flutter doctor` commands.

One challenge I encountered was that the Android SDK was not detected by Flutter. I also found that Visual Studio was not installed. However, since Chrome was available as a testing device, I could proceed with developing and running my Flutter application without configuring Android or Windows desktop development.

I learned how to verify Flutter and Dart installations, create a new Flutter project, understand the project structure, and run an application using Chrome.

For future development activities, I will regularly check my Flutter environment using `flutter doctor`, keep my project files organized, and verify that my application runs properly before implementing additional features.


## Lab Activity 1A: File Structuring | Design Pattern

### Laboratory Discussion

In this activity, I learned how to organize a Flutter project using folders and reusable widgets. I created separate files for the screens, widgets, and constants to make the project easier to manage and understand.

I integrated the Image widget into `newsfeed_card.dart` to display images in each newsfeed post. I also used a conditional statement to check whether an image URL is available. If the post has an image URL, the application displays the image using `Image.network()`. If no image URL is provided, it displays an image placeholder instead.

I also added a CircleAvatar for the user's profile picture and created widget-based Like and Comment buttons. These enhancements helped make the newsfeed more organized and reusable.

Through this activity, I improved my understanding of Flutter file structuring, reusable widgets, and dynamic image handling.