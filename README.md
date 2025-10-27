# Restaurant Management API

## Built With

- _**Ruby 3.3.1**_
- _**Ruby on Rails 8.1.0**_
- _**MySQL 8.0**_

## Getting Started

### To launch the project locally:

#### Step 1:

- Clone this repo locally using either github desktop or using the clone link provided by the green button on the top right.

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
    "id": 3,
    "name": "Dinner",
    "created_at": "2025-10-26T19:11:14.001Z",
    "updated_at": "2025-10-26T19:11:14.001Z",
    "menu_items": [
      {
        "id": 1,
        "name": "Pasta",
        "price": "5.2"
      },
      {
        "id": 2,
        "name": "Pizza",
        "price": "8.9"
      }
    ]
  }
]
```

#### Get menu details `GET /menus/:id`

**Response**

```json
{
  "id": 3,
  "restaurant_id": null,
  "name": "Dinner",
  "created_at": "2025-10-26T19:11:14.001Z",
  "updated_at": "2025-10-26T19:11:14.001Z",
  "menu_items": [
    {
      "id": 1,
      "name": "Pasta",
      "price": "5.2"
    },
    {
      "id": 2,
      "name": "Pizza",
      "price": "8.9"
    }
  ]
}
```

#### Create Menu `POST /menus`

**Body**


```json
{
  "menu": {
    "name": "Dinner",
    "menu_items_attributes": [
      {
        "name": "Baked potato",
        "price": "10.20"
      }, {
        "name": "Fish burguer",
        "price": "18.90"
      }
    ]
  }
}
```

**Success response**

```json
{
  "id": 12,
  "name": "Dinner",
  "created_at": "2025-10-27T00:04:49.034Z",
  "updated_at": "2025-10-27T00:04:49.034Z",
  "menu_items": [
    {
      "id": 14,
      "name": "Baked potato",
      "price": "10.2"
    },
    {
      "id": 15,
      "name": "Fish burguer",
      "price": "18.9"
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
