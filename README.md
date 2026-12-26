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

## Requirements
- Windows
- Visual Studio 2022 with the **.NET desktop development** workload
- .NET Framework 4.8 Developer Pack / targeting pack
- SQL Server LocalDB or another configured SQL Server instance

## Setup and run
1. Clone or download this repository.
2. Open `InventorySystem.slnx` in Visual Studio 2022. If your Visual Studio installation does not support `.slnx`, open `InventorySystem.csproj` instead.
3. In SQL Server Management Studio, connect to your SQL Server instance.
4. Open and execute `ProductInfoDB_Schema.sql`. This creates `ProductInfoDB`, the `dbo.Products` table, and six sample records.
5. Open `App.config` and verify the `Data Source` in the `ProductInfoDB` connection string. The default is `(localdb)\MSSQLLocalDB`. Change it if you use another SQL Server instance.
6. Build the solution and press **F5** to run the application.

### Default connection string
```xml
<add name="ProductInfoDB"
     connectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=ProductInfoDB;Integrated Security=True"
     providerName="System.Data.SqlClient" />
```
Do not commit personal credentials or production connection strings to a public repository.

### Database script note
The schema script creates the database and table if they do not exist. It also refreshes the six sample IDs (`B101`, `B102`, `B107`, `B201`, `B202`, and `B203`) each time it is run. Back up data you want to keep before rerunning the script.


## Learning outcomes
Windows Forms development, ADO.NET connectivity, parameterized SQL commands, `DataGridView` data binding, CRUD operations, input validation, inheritance, and polymorphism.

## Author
**FARDEEN GAFFAR**
C# / Windows Forms / SQL Server project
