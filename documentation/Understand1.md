backend/
│
├── InventoryManagement.sln
│
└── InventoryManagement.API/
    │
    ├── Properties/
    ├── appsettings.json
    ├── Program.cs
    ├── InventoryManagement.API.csproj
  

inventoryManagement.sln ----> Think of a solution as a container that manages multiple .NET projects.

For example, in the future, we may have:
- InventoryManagement.API – Handles HTTP requests.
- InventoryManagement.Core – Contains business logic and interfaces.
- InventoryManagement.Infrastructure – Handles database operations.


Program.cs -----> it is entry point of application and it configure and start the application.
appsetting.json -----> here we define the connection string to connect our application with the database 
csproj----> defining the project setting and dependencies.   