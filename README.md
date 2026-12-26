# Product Inventory Management System

A C# Windows Forms desktop application for managing product inventory using SQL Server and a `DataGridView`. This project demonstrates CRUD operations and object-oriented programming concepts.

## Demonstration Video

[Watch the Project Demonstration](https://drive.google.com/file/d/1w2Te109ftCk8Hobjy37yWfyLBNo7WIAE/view?usp=drive_link)

The video demonstrates the application's features, CRUD operations, database integration, and overall functionality.

## Features
- **Create:** Add general and perishable products.
- **Read:** Load product records from SQL Server and display them in a `DataGridView`.
- **Update:** Select a row, edit its details, and save changes.
- **Delete:** Remove a selected product after confirmation.
- **Search:** Filter the loaded product list by product ID or name.
- **Inventory summary:** Display product count, total units, and total stock value.
- **Expiry handling:** Perishable products expiring within three days receive a 20% calculated discount; expired products have a calculated final price of zero.

## Technologies
- C# and Windows Forms (.NET Framework 4.8)
- Microsoft SQL Server / LocalDB
- ADO.NET (`System.Data.SqlClient`)
- Visual Studio 2022

## Project structure
| File | Purpose |
|---|---|
| `Program.cs` | Application entry point |
| `InventoryForm.cs` | Form events and user-interface logic |
| `InventoryForm.Designer.cs` | Windows Forms controls and layout |
| `DbHelper.cs` | SQL Server connection and command helpers |
| `Product.cs` | Abstract base product class and shared validation |
| `GeneralProduct.cs` | General product implementation |
| `PerishableProduct.cs` | Expiry-date and final-price logic |
| `ProductCatalog.cs` | Product loading and CRUD database operations |
| `App.config` | SQL Server connection string |
| `ProductInfoDB_Schema.sql` | Database, table, and sample-data setup script |




### Default connection string
```xml
<add name="ProductInfoDB"
     connectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=ProductInfoDB;Integrated Security=True"
     providerName="System.Data.SqlClient" />
```


## Learning outcomes
Windows Forms development, ADO.NET connectivity, parameterized SQL commands, `DataGridView` data binding, CRUD operations, input validation, inheritance, and polymorphism.

## Author
**FARDEEN GAFFAR**
C# / Windows Forms / SQL Server project
