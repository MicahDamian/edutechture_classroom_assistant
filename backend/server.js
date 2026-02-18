const express = require("express");
const cors = require("cors");
const bodyParser = require("body-parser");
const { generateLessonPlan } = require("./ai_service");

const app = express();
const port = process.env.PORT || 3000;

app.use(cors());
app.use(bodyParser.json());

// Health check endpoint
app.get("/health", (req, res) => {
  res.json({ message: "Backend is running!" });
});

// Main lesson generation endpoint
app.post("/generate-lesson", async (req, res) => {
  try {
    const { subject, classLevel, topic } = req.body;

    if (!subject || !classLevel || !topic) {
      return res
        .status(400)
        .json({ error: "Missing required fields: subject, classLevel, topic" });
    }

    const lessonPlan = await generateLessonPlan(subject, classLevel, topic);
    res.json(lessonPlan);
  } catch (error) {
    console.error("Error generating lesson plan:", error);
    res.status(500).json({ error: "Failed to generate lesson plan" });
  }
});

app.listen(port, () => {
  console.log(`Server running on http://localhost:${port}`);
  console.log(`Backend ready for mobile app connections...`);
});
