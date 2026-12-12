# Architecture Decisions

| Decision | Rejected alternative |
|---|---|
| Feature-based architecture | All code in main.dart |
| Repository pattern | HTTP requests inside widgets |
| ChangeNotifier | Global mutable state |
| Fake repository | Internet-dependent demonstration |
| Secure Storage for tokens | Plain text token storage |
| SharedPreferences for settings | Losing settings after restart |
| Immutable models | Direct mutation of model fields |
| copyWith for updates | Modifying existing objects |
| Debounced search | HTTP request on every keystroke |
| LayoutBuilder | Fixed screen layout |
| Delete confirmation | Immediate deletion |
| Automated tests | Manual testing only |