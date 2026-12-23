
use("TMS_TASK_DAY_1_TO_7");

// 1. Insert sample documents if not already present

db.learner_feedback.insertMany([
    { learner_id: 101, learner_name: "Amit", course: "Python", rating: 5 },
    { learner_id: 102, learner_name: "Bhavi", course: "Java", rating: 4 },
    { learner_id: 103, learner_name: "Ravi", course: "Python", rating: 3 },
    { learner_id: 104, learner_name: "Neha", course: "Java", rating: 5 }
]);


// 2. Rating 5 using $match

print("\n--- Learners with Rating 5 ---");

db.learner_feedback.aggregate([
    { $match: { rating: 5 } }
]).forEach(printjson);


// 3. Average rating course-wise using $group

print("\n--- Average Rating Course-wise ---");

db.learner_feedback.aggregate([
    {
        $group: {
            _id: "$course",
            Average_Rating: { $avg: "$rating" }
        }
    }
]).forEach(printjson);


// 4. Sort feedback using $sort

print("\n--- Feedback Sorted by Rating ---");

db.learner_feedback.aggregate([
    { $sort: { rating: -1 } }
]).forEach(printjson);


// 5. Selected fields using $project

print("\n--- Selected Feedback Details ---");

db.learner_feedback.aggregate([
    {
        $project: {
            _id: 0,
            learner_name: 1,
            course: 1,
            rating: 1
        }
    }
]).forEach(printjson);
