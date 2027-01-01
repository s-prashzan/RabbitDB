import { app } from "./app.js";

const port = Number(process.env.PORT ?? 4000);

app.listen(port, (error) => {
  if (error) {
    console.error("Server could not start:", error.message);
    process.exit(1);
  }
  console.log(`RabbitDB API is running at http://localhost:${port}`);
});