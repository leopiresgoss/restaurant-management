## API documentation

### Restaurant Import Data
Endpoint to import restaurants, their menus and menu items.

#### Import Restaurants Data `POST /data_imports`
- File is required and must be a JSON file
  - Restaurant's name and menu's name are required if passed
  - Menu Item's name and price are required
  - Menu Items name must be unique

**Body**

```json
{
  "data_import": {
    "file": "<FILE_PATH>"
  }
}
```

**Success response**

```json
{
	"menu_items": [
		{
			"id": 1,
			"status": "created",
			"restaurant_name": "Hawaiian's Pizza",
			"menu_name": "Lunch",
			"item_name": "Hawaiian Pizza",
			"error_message": null
		},
		{
			"id": null,
			"status": "error",
			"restaurant_name": "Hawaiian's Pizza",
			"menu_name": "Dinner",
			"item_name": "Hawaiian Pizza",
      "error_message": "Name has already been taken",
		},
		{
			"id": 2,
			"status": "created",
			"restaurant_name": "Hawaiian's Pizza",
			"menu_name": "Dinner",
			"item_name": "Hawaiian Pizza with Ice Cream",
			"error_message": null
		}
	]
}
```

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
