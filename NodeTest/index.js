const express = require("express");

const app = express();
const PORT = 3000;

app.get("/", (req, res) => {
  res.send("🚀 Hello Salman! Express server is running.");
});

app.get("/users", (req, res) => {
  res.json([
    {
      id: 1,
      name: "Salman",
      profession: "Flutter Developer",
    },
    {
      id: 2,
      name: "Ali",
      profession: "Backend Developer",
    },
    {
      id: 3,
      name: "Ahmed",
      profession: "UI/UX Designer",
    },
  ]);
});

app.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});