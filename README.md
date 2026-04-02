# Project Concept

**Official name:** Atmos

**Product type:** Flutter Weather App

**Product overview (description):** A portfolio Flutter app for practicing API consumption with a dedicated backend layer.

**Product objective goals & target users:**

* The objective is to build a Flutter application that consumes weather data through a custom backend API.
* The backend acts as an intermediary layer responsible for data fetching, filtering, and normalization.
* The target users are online recruiters.

---

## Core Concepts

* Display current weather for a selected city.
* Provide a 5-day weather forecast.
* Search weather by city name or by device location.
* Store search history in local storage.
* Dynamically change the app theme based on current weather conditions.
* Toggle the application language.

---

## Design Principles

The app design focuses on a **cozy and minimalist style**.

---

# Backend Architecture

## Overview

The project includes a dedicated backend service located at:

```
/atmos_api
```

This backend is responsible for acting as a **data orchestration and filtering layer** between the Flutter application and external APIs.

### Responsibilities

* Handle all external API communication
* Protect API keys and sensitive data
* Normalize and filter responses
* Provide clean and predictable data contracts to the Flutter app

---

## Execution Model

* The backend can be started independently from the root of the repository.
* The Flutter application depends on the backend being active.
* This enables any developer or recruiter to:

  1. Start the backend
  2. Start the Flutter app
  3. Use the system end-to-end locally

---

## External Integrations

The backend integrates with:

* Nominatim API for city search
* OpenWeather API for weather data

---

## Backend Features

### City Search Endpoint

**Purpose & Responsibilities**

Search for cities globally based on a user-provided query.

**Input**

* City name (string)

**System Behavior**

* Calls the Nominatim API
* Retrieves matching locations
* Filters results to include only:

  * City name
  * State (if available)
  * Country
  * Latitude
  * Longitude

**Output**

A clean list of cities with standardized fields.

**Key Responsibility**

Ensure that only relevant and usable location data is returned to the client.

---

### Weather Data Endpoint

**Purpose & Responsibilities**

Retrieve and process weather data for a given city.

**Input**

* City (or coordinates derived from city)

**System Behavior**

* Calls the OpenWeather API
* Retrieves raw weather data (current + forecast)
* Filters and transforms the response
* Removes unnecessary or noisy fields
* Ensures consistent structure

**Output**

A normalized weather object containing only required data:

* Current temperature
* Thermal sensation
* Humidity
* Wind speed
* Forecast data (5 days)

**Key Responsibility**

Guarantee that the Flutter app receives **clean, safe, and predictable data**, eliminating the need for complex parsing on the client side.

---

## Architectural Benefits

* **Security:** API keys are never exposed in the client
* **Separation of concerns:** UI and data layers are decoupled
* **Scalability:** Backend can evolve independently
* **Maintainability:** Changes in external APIs are isolated in one layer
* **Data integrity:** Backend enforces response contracts

---

# MVP Scope

## MVP Goal

Build the basic application features using the backend as an intermediary layer.

---

## MVP Features

### Current City Weather

**Purpose & Responsibilities**

Retrieve the current weather data for a selected city and display it in the UI.

**User Actions**

None.

**System Behavior**

Request current weather data from the backend using the selected city.

**Feature Relationship**

Receives a city from an external controller.

---

### City Weather Forecast

**Purpose & Responsibilities**

Retrieve a 5-day weather forecast for a selected city and display it in the UI.

**User Actions**

None.

**System Behavior**

Request forecast data from the backend using the selected city.

**Feature Relationship**

Receives a city from an external controller.

---

### Search City

**Purpose & Responsibilities**

Allow users to search for cities globally and select one to display weather data.

**User Actions**

* Type a city name
* Select a city from suggestions or search results

**System Behavior**

Query the backend, which then calls the geocoder API.

**Feature Relationship**

Provides a city to the external controller.

---

## Navigation Flow

The diagram below represents the high level navigation and data flow of the MVP.

![image.png](attachment:4518c1ca-4148-4440-9a7f-30cc02910f3e\:image.png)

**Observations:**
The home screen does not fit inside any feature UI, it’s a screen that the 3 features work on it.

---

## Core Data Structures

### Main Entity

**City**

Attributes:

* City name
* State
* Country
* Latitude
* Longitude
* Current temperature
* Thermal sensation
* Humidity
* Wind speed

---

### Controller

A global controller responsible for managing the selected city and providing it to the weather-related features.

---

## Out of Scope

The following features are intentionally excluded from the MVP:

* Theme implementation and dynamic theme changes based on weather conditions
* Weather search based on the current device location
* Search history storage
