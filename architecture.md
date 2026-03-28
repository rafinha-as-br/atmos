Architecture Rules

- This project follows a Feature-First architecture.
- Business logic must remain inside the domain layer of each feature.
- UI logic and state must be handled by controllers in the presentation layer.
- Infrastructure concerns must remain inside core/services.
- Shared UI components must be placed in the shared folder.


lib/

main.dart
  -> Application entry point. Initializes AppInjector.init() and calls runApp() with app_bootstrap.

app/
  -> Global application initialization (routing, dependency injection, and themes).

  app.dart
    -> Creates the MaterialApp and applies global themes and routes.

  app_routes.dart
    -> Centralized registry of named routes.

  app_injector.dart
    -> Dependency injection configuration (singletons, services, repositories).

  app_bootstrap.dart
    -> Initializes global providers and starts the application by calling app.dart.

  providers/
    -> Global providers shared across the entire application.

  gates/
    -> Application flow gates that determine which path the app should follow.

    gate_splash.dart
      -> Initial gate responsible for determining which feature or gate
         should be opened based on the current application state.

core/
  -> Global resources that are independent of any specific feature.

  entities/
    -> Entities shared across multiple features (optional).

  errors/
    -> Global error and failure classes.

  utils/
    -> Global helper functions and utilities.

  services/
    -> Global infrastructure services such as API clients, SQLite,
       SharedPreferences, notifications, and other platform services.

    Rules:
      - Services MUST NOT expose DTOs outside the service layer.
      - Services are divided into two types:

        Technical services
        -> Provide low-level CRUD operations or infrastructure access.

        Orchestrator services
        -> Coordinate multiple technical services to perform a task
           and return a DTO result.

  constants/
    -> Fixed values used throughout the application
       (strings, URLs, sizes, keys).

features/
  -> Each application feature is isolated and self-contained.

  <feature_name>/

    domain/
      -> Business rules of the feature:
         - entities
         - use cases
         - abstract repository contracts

    data/
      -> Data layer implementation:
         - repository implementations
         - DTOs
         - mappers
         - data sources (API, database, cache)

    presentation/
      -> User interface layer of the feature.

      pages/
        -> Full screens of the feature.

      widgets/
        -> UI components used only within the feature.

      controllers/
        -> Screen state controllers and UI logic.

           This layer contains:
           - Provider state controllers
           - ChangeNotifiers
           - ValueNotifiers
           - Screen-specific UI state logic

           Controllers are responsible for managing UI state,
           coordinating use cases, and notifying the UI when state changes.
       states/
			    -> Data structures representing the UI state of a screen.

			       Responsibilities:
			       - Define all UI state fields
			       - Represent loading states
			       - Represent error states
			       - Represent current data displayed on the screen
			
			       States should be simple data objects.
			
shared/
  -> Reusable UI resources shared across multiple features.

  widgets/
    -> Reusable widgets such as buttons, inputs, cards, and layouts.

  theme/
    -> Global theme configuration including colors, typography,
       spacing, and styles.

  extensions/
    -> Extensions for common types such as:
       String, DateTime, BuildContext, and Widget.

  mixins/
    -> Reusable behaviors such as:
       loading handling,
       snackbar helpers,
       lifecycle helpers,
       animations,
       validators.