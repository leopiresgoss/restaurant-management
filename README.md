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

##### `bin/rails s`

To run the tests:
##### `bin/rails test`

## API Documentation
[API Documentation](/api.md)

## Changelog

- [v.0.1.0](https://github.com/leopiresgoss/restaurant-management/tree/v0.1.0) - Level 1 - Basic menu
- [v.0.1.1](https://github.com/leopiresgoss/restaurant-management/tree/v0.1.1) - Fix: update ReadMe with Level 1 documentation
- [v.0.2.0](https://github.com/leopiresgoss/restaurant-management/tree/v0.2.0) - Level 2 - Multiple menus and restaurant
- [v.0.3.0](https://github.com/leopiresgoss/restaurant-management/tree/v0.3.0) - Level 3 - JSON Import

## Possible features/improvements
- Add the menu item name uniqueness rule only related to the restaurant, since a MenuItem from one restaurant could have the same name in another. In the feature, this topic can be improved.
- Add better API documentation, for example, using Swagger
- Make the file import reading asynchronous for bigger files
- Add list endpoints pagination
