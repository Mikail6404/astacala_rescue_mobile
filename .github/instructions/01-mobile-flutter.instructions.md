---
applyTo: "astacala_rescue_mobile/**"
---
# Mobile (Flutter) Exemplars and Patterns

- Use Dart SDK ^3.6.1-compatible features only.
- State management via BLoC/Cubit (AuthCubit, StatisticsCubit, UserAccountCubit).
- Centralize HTTP in ApiService: platform-aware base URL, token header from shared_preferences + flutter_secure_storage.
- Use http 1.x APIs; apply timeouts similar to existing auth/report flows.
- Location/media/maps: geolocator, image_picker, flutter_map with latlong2.
- Realtime: web_socket_channel or pusher_channels_flutter aligned with Reverb.
- Error messages mirror current UI tests and flows.

Examples
- MultiBlocProvider wiring for Auth, Statistics, UserAccount cubits.
- ApiService baseUrl selection for web/Android/iOS.
- Handling Laravel Sanctum responses where user and token appear nested under data.
- DisasterReport model parsing with types matching backend fields.
