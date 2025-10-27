# Restaurant Management API

## Built With

- _**Ruby 3.3.1**_
- _**Ruby on Rails 8.1.0**_
- _**MySQL 8.0**_

## Getting Started

### To launch the project locally:

#### Step 1:

- Clone this repo locally using either GitHub Desktop or using the clone link provided by the green button on the top right.

- Alternatively, you can just download the complete zip file and extract the folder in your directory

#### Step 2:
- Make sure you have all the dependecies installed

#### Step 3:

- Run:
  
```bash
> bundle install
> rails db:create
> rails db:setup
```

#### Step 4:

Now, to start the project, run:

##### `rails s`

To run the tests:
##### `rails test`

## API documentation

### Menu

#### List all menus `GET /menus`

**Response**

```json
[
  {
    "id": 13,
    "restaurant_id": 1,
    "name": "Breakfast",
    "created_at": "2025-10-27T23:28:43.400Z",
    "updated_at": "2025-10-27T23:28:43.400Z",
    "menu_items": [
      {
        "id": 16,
        "name": "Boiled eggs",
        "price": "0.32"
      },
      {
        "id": 17,
        "name": "Pancakes",
        "price": "5.32"
      }
    ]
  }
]
```

#### Get menu details `GET /menus/:id`

**Response**

```json
{
  "id": 13,
  "restaurant_id": 1,
  "name": "Breakfast",
  "created_at": "2025-10-27T23:28:43.400Z",
  "updated_at": "2025-10-27T23:28:43.400Z",
  "menu_items": [
    {
      "id": 16,
      "name": "Boiled eggs",
      "price": "0.32"
    },
    {
      "id": 17,
      "name": "Pancakes",
      "price": "5.32"
    }
  ]
}
```

#### Create Menu `POST /menus`

**Body**

Required params:
  - `restaurant_id`
  - `name`
  - `name` and `price`, if menu item attribute

```json
{
  "menu": {
    "name": "Breakfast",
    "restaurant_id": 1,
    "menu_items_ids": [],
    "menu_items_attributes": [
      {
        "name": "Boiled eggs",
        "price": "0.32"
      }, {
        "name": "Pancakes",
        "price": "5.32"
      }
    ]
  }
}
```

**Success response**

```json
{
  "id": 13,
  "restaurant_id": 1,
  "name": "Breakfast",
  "created_at": "2025-10-27T23:28:43.400Z",
  "updated_at": "2025-10-27T23:28:43.400Z",
  "menu_items": [
    {
      "id": 16,
      "name": "Boiled eggs",
      "price": "0.32"
    },
    {
      "id": 17,
      "name": "Pancakes",
      "price": "5.32"
    }
  ]
}
```

**Unprocessable entity response**

```json
{
  "errors": {
    "name": [
      "can't be blank"
    ]
  }
}
```

### Restaurants

#### List all restaurants `GET /restaurants`

**Response**

```json
[
  {
    "id": 1,
    "name": "Vegan House",
    "menus": [
      {
        "id": 13,
        "restaurant_id": 1,
        "name": "Breakfast",
        "created_at": "2025-10-27T23:28:43.400Z",
        "updated_at": "2025-10-27T23:28:43.400Z",
        "menu_items": [
          {
            "id": 16,
            "name": "Boiled eggs",
            "price": "0.32"
          },
          {
            "id": 17,
            "name": "Pancakes",
            "price": "5.32"
          }
        ]
      }
    ]
  }
]
```

#### Get restaurant details `GET /restaurants/:id`

**Response**

```json
{
  "id": 1,
  "name": "Vegan House",
  "menus": [
    {
      "id": 13,
      "restaurant_id": 1,
      "name": "Breakfast",
      "created_at": "2025-10-27T23:28:43.400Z",
      "updated_at": "2025-10-27T23:28:43.400Z",
      "menu_items": [
        {
          "id": 16,
          "name": "Boiled eggs",
          "price": "0.32"
        },
        {
          "id": 17,
          "name": "Pancakes",
          "price": "5.32"
        }
      ]
    }
  ]
}
```

#### Create Menu `POST /restaurants`

**Body**

Required params:
  - `name`

```json
{
  "restaurant": {
    "name": "Vegan House"
  }
}
```

**Success response**

```json
{
  "id": 1,
  "name": "Vegan House",
  "menus": []
}
```

**Unprocessable entity response**

```json
{
  "errors": {
    "name": [
      "can't be blank"
    ]
  }
}
```

## Changelog

- [v.0.1.0](https://github.com/leopiresgoss/restaurant-management/tree/v0.1.0) - Level 1 - Basic menu
- [v.0.1.1](https://github.com/leopiresgoss/restaurant-management/tree/v0.1.0) - Fix: update ReadMe with Level 1 documentation

