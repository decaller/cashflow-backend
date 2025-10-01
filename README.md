# Cashflow API Backend

This project is a simple Express.js application that serves data from a PostgreSQL database. It is designed to be straightforward to set up and run, both locally and using Docker.

## Prerequisites

- [Node.js](https://nodejs.org/) (v18 or later recommended)
- [npm](https://www.npmjs.com/)
- [PostgreSQL](https://www.postgresql.org/)
- [Docker](https://www.docker.com/) (optional, for containerized deployment)

## Installation

1.  **Clone the repository (or download the source code):**
    ```bash
    git clone <your-repository-url>
    cd cashflow-backend
    ```

2.  **Install the dependencies:**
    ```bash
    npm install
    ```

## Configuration

1.  **Environment Variables:**
    Create a `.env` file in the root of the project by copying the example:
    ```bash
    cp .env.example .env
    ```
    Update the `.env` file with your PostgreSQL database connection string:
    ```
    DATABASE_URL="postgresql://user:password@host:port/database"
    ```

2.  **SQL Query:**
    Place your SQL query in the `sql/get_data.sql` file. The application will read the query from this file.

## Running the Application

### Locally

To run the application on your local machine, use the following command:

```bash
npm start
```

The server will start, and you can access the API at `http://localhost:3000`.

### With Docker

To run the application in a Docker container, use Docker Compose:

```bash
docker-compose up --build
```

This command will build the Docker image and start the container. The API will be accessible at `http://localhost:3000`.

## API Endpoint

-   **GET `/api/data`**: Retrieves data from the database using the query specified in `sql/get_data.sql`.
-   **GET `/`**: A simple endpoint to check if the server is running.
