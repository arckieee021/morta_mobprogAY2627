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

## Lab Activity 2A: List Widgets

### Laboratory Discussion

In this activity, I learned how to use Flutter list widgets to display multiple items in an organized and dynamic way. I applied `ListView.builder` to display newsfeed posts and notifications without manually creating each item.

I also improved the navigation of my application by adding Home, Notifications, and Profile sections using a bottom navigation bar. I customized the application name to Vibely and applied a consistent purple color theme.

Through this activity, I improved my understanding of list widgets, dynamic data display, and screen navigation. I also learned how to make the application more organized and user-friendly.

## Lab Activity 3A: Layout Widgets

### Laboratory Discussion

In this activity, I enhanced my Flutter application by creating a functional Profile Screen using different layout widgets. I added a profile header, profile name, follower and following counts, and Edit Profile and Share Profile buttons.

I also implemented three profile tabs: Posts, About, and Photos. The Posts tab displays profile posts by reusing the `PostCard` widget. The About tab contains information about me, while the Photos tab uses `GridView.builder` to display photo placeholders in a grid layout.

Another improvement was adding support for both asset images and network images in the newsfeed and notification sections. I used conditional statements to check whether an image source is available and provided a placeholder whenever the image value is empty or the image cannot be loaded.

I also renamed the `newsfeed_card.dart` file to `post_card.dart` and the `notification.dart` file to `custom_info.dart`. Additionally, I created a reusable `custom_button.dart` widget to make the application code more organized.

One challenge I encountered was updating the file names, class names, and imports without causing errors. I addressed this by checking the references throughout the project and running `flutter analyze` to identify and fix coding issues.

Through this activity, I improved my understanding of Flutter layout widgets, reusable components, conditional image handling, TabBar, TabBarView, and GridView. I also learned how different widgets can be integrated to create a more functional and organized application.