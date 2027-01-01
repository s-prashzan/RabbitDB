import express, { type Request, type Response } from "express";

export const app = express();

// Runs first: reads JSON sent by the client
app.use(express.json());

// Routes
app.get("/api/health", (_req: Request, res: Response) => {
  res.status(200).json({ status: "ok", service: "rabbitdb-api" });
});

app.get("/api/time", (_req: Request, res: Response) => {
  const localTime = new Date().toLocaleString("en-GB", { timeZone: "Asia/Colombo" });
  res.status(200).json({ timeZone: "Asia/Colombo", localTime });
});

// Runs last: catches every request that no route answered
app.use((req: Request, res: Response) => {
  res.status(404).json({ error: `Cannot ${req.method} ${req.path}` });
});
