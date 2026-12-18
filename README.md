# clean_archiricture_app

A new Flutter project.

## How can we apply the clean architecture design pattern
1- add this packages:
    => retrofit # Responsible for calling the API. (Used in app_api file)
    => retrofit_generator # Responsible for create auto generated files. (Used in app_api file)
    => dio # Responsible for create http client.
    => json_serializable # To generate fromJson and toJson Methods. (Used in model file)
    => json_annotation # Provides annotations for JSON serialization and deserialization.(Used in model file)
    => analyzer # Used for static analysis and code generation support.
    => build_runner # Runs code generators to generate and update Dart files.
    => fpdart
    => internet_connection_checker_plus
    => shared_preferences
    => freezed_annotation
    => dev:freezed
    => get_it

2- Divide the application into four layers:
    => App layer 
    => Data layer
    => Domain layer
    => Presentation layer



## Stages of implementing any process
1. models file
2. app_api file
3. entity file
4. mapper file
5. repository file
6. data_source file
7. internet_checker file
8. repository_implementation file
9. error_handler file
10. base_usecase file
11. usecase file
