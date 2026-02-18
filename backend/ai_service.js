const generateLessonPlan = async (subject, classLevel, topic) => {
    // Simulate AI delay
    await new Promise(resolve => setTimeout(resolve, 1500));

    // In a real production app, we would call OpenAI/Gemini here.
    // For this MVP, we use a structured template generator to ensure it works offline/without keys.

    return {
        objectives: [
            `Understand the core concepts of ${topic}.`,
            `Identify key terms related to ${subject}.`,
            `Apply knowledge of ${topic} to solve simple problems.`
        ],
        introduction: `Begin the lesson by asking students what they already know about ${topic}. Explain that today we will be learning about ${topic} in ${subject} and why it is important for daily life.`,
        activities: `1. Explanation: Define ${topic} using simple examples.\n2. Demonstration: Show examples on the board.\n3. Group Work: Divide class into small groups to discuss ${topic}.\n4. Individual Practice: Work on exercises from the textbook.`,
        assessment: [
            `What is ${topic}?`,
            `Give one example of ${topic}.`,
            `Why is ${topic} important?`
        ],
        summary: `In this lesson, we learned about ${topic}. We discussed its definition, importance, and saw examples. Students practiced applying the concept through group work and individual exercises.`
    };
};

module.exports = { generateLessonPlan };
