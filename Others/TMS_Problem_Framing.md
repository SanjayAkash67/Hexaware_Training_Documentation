# Capstone Assignment – Problem Framing

**Project: Training Management System (TMS)**

## 1. Problem Statement

A training institute wants to develop a **Training Management System (TMS)** to efficiently manage its training activities, learner information, courses, trainers, batches, enrollments, attendance, and assessment scores.

Currently, managing these activities manually can lead to data duplication, difficulty retrieving learner information, errors in attendance records, and challenges in tracking learner performance.

The proposed TMS will provide a centralized system to store, organize, retrieve, and manage all training-related information.

The system should allow administrators to:

- Register and manage learner details.
- Create and manage courses and their categories.
- Assign trainers to courses and batches.
- Organize learners into different batches.
- Manage learner enrollment and prevent duplicate enrollments.
- Record and track daily attendance.
- Store assessment scores and monitor learner performance.
- Manage course prerequisites and learning dependencies.
- Retrieve learner records efficiently.

The system will use appropriate data structures and algorithms to improve data organization, searching, duplicate detection, and performance.

## 2. Entity List

The TMS consists of the following seven main entities:

| Entity | Description | Important Attributes |
|---|---|---|
| Learner | Stores learner information | learner_id, name, email, phone |
| Course | Stores course details | course_id, course_name, category |
| Batch | Represents a group of learners | batch_id, batch_name, start_date, end_date |
| Trainer | Stores trainer information | trainer_id, name, specialization |
| Enrollment | Connects learners with courses and batches | enrollment_id, learner_id, course_id, batch_id |
| Attendance | Tracks learner attendance | attendance_id, learner_id, batch_id, date, status |
| Assessment_Score | Stores learner assessment results | assessment_id, learner_id, course_id, score |

### Entity Relationships

- One learner can enroll in multiple courses.
- One course can have multiple batches.
- One batch can contain multiple learners.
- One trainer can handle multiple batches.
- One learner can have multiple attendance records.
- One learner can receive multiple assessment scores.
- One course can have prerequisites from other courses.

## 3. Decision Table

The following table maps each TMS operation to a suitable data structure or algorithm.

| Operation | Suggested Data Structure / Algorithm | Purpose |
|---|---|---|
| Search learner | Dictionary / HashMap | Quickly retrieve learner details using learner ID. |
| Course category management | Binary Search Tree (BST) | Organize and search course categories efficiently. |
| Course prerequisites | Graph | Represent dependencies between courses. |
| Duplicate enrollment detection | Set | Identify duplicate learner-course enrollments. |
| Rolling attendance average | Sliding Window | Calculate attendance percentage over a specific period. |
| Find a pair of scores | Two-Pointer | Find two scores whose sum matches a target value in a sorted list. |

## 4. Explanation of Data Structures and Algorithms

### 4.1 Dictionary / HashMap – Search Learner

Store learner IDs as dictionary keys and learner details as values.

```python
learners = {
    101: "Amit",
    102: "Priya",
    103: "Neha"
}

print(learners.get(102))
```

### 4.2 Binary Search Tree – Course Category Management

Store course categories in a BST to support efficient searching, insertion, and retrieval.

Example categories: AI, Data Science, Python, Web Development.

### 4.3 Graph – Course Prerequisites

Represent course dependencies using an adjacency list.

```python
graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}
```

### 4.4 Set – Duplicate Enrollment Detection

Use a set to ensure that the same learner cannot enroll in the same course twice.

```python
enrollments = {(101, 201), (102, 202)}

new_enrollment = (101, 201)

if new_enrollment in enrollments:
    print("Duplicate Enrollment")
else:
    enrollments.add(new_enrollment)
```

### 4.5 Sliding Window – Rolling Attendance Average

Calculate attendance over the most recent specified number of days without recalculating the entire attendance history.

```python
attendance = [1, 1, 0, 1, 1, 0, 1]

window = 3

for i in range(len(attendance) - window + 1):
    avg = sum(attendance[i:i + window]) / window
    print(avg * 100)
```

Here, `1` represents Present and `0` represents Absent.

### 4.6 Two-Pointer – Find a Pair of Scores

Find two assessment scores whose sum equals a target value. The scores must be sorted first.

```python
scores = [20, 30, 40, 50, 60]
target = 90

left = 0
right = len(scores) - 1

while left < right:
    total = scores[left] + scores[right]

    if total == target:
        print(scores[left], scores[right])
        break
    elif total < target:
        left += 1
    else:
        right -= 1
```

## 5. Conclusion

The Training Management System will simplify the management of training institute activities through centralized data storage and efficient operations.

By using appropriate data structures and algorithms such as dictionaries, BSTs, graphs, sets, sliding windows, and two-pointer techniques, the system can improve data retrieval, prevent duplicate records, manage course dependencies, and analyze learner performance.

This problem-framing stage establishes the foundation for designing and developing the TMS application using Python.

## 6. Submission Deliverables

1. Problem Statement
2. Entity List (7 entities)
3. Decision Table (6 operations)
