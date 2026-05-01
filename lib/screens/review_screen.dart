import 'package:flutter/material.dart';
import '../core/constants/app_gaps.dart';
import '../core/utils/responsive.dart';

class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({super.key});

  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  int rating = 0;
  final TextEditingController reviewController = TextEditingController();

  void submitReview() {
    if (rating == 0 || reviewController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please give rating & write review")),
      );
      return;
    }

    // TODO: API call here
    print("Rating: $rating");
    print("Review: ${reviewController.text}");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Review Submitted Successfully")),
    );

    Navigator.pop(context);
  }

  Widget buildStar(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          rating = index;
        });
      },
      child: Icon(
        index <= rating ? Icons.star : Icons.star_border,
        color: Colors.amber,
        size: context.r(32),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text("Write a Review"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(context.r(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// COURSE INFO
            Container(
              padding: EdgeInsets.all(context.r(14)),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(context.r(16)),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(context.r(12)),
                    child: Image.network(
                      "https://images.unsplash.com/photo-1519389950473-47ba0277781c",
                      height: context.r(70),
                      width: context.r(70),
                      fit: BoxFit.cover,
                    ),
                  ),

                  AppGaps.w12,

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Flutter Development",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "By Expert Trainer",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            AppGaps.h24,

            /// STAR RATING
            const Text(
              "Rate this course",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            AppGaps.h10,

            Row(
              children: List.generate(5, (index) => buildStar(index + 1)),
            ),

            AppGaps.h24,

            /// REVIEW FIELD
            const Text(
              "Write your review",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            AppGaps.h10,

            Container(
              padding: EdgeInsets.symmetric(horizontal: context.r(12)),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(context.r(14)),
              ),
              child: TextField(
                controller: reviewController,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: "Share your experience...",
                  border: InputBorder.none,
                ),
              ),
            ),

            SizedBox(height: context.r(30)),

            /// SUBMIT BUTTON
            SizedBox(
              width: double.infinity,
              height: context.r(50),
              child: ElevatedButton(
                onPressed: submitReview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(context.r(14)),
                  ),
                ),
                child: const Text(
                  "Submit Review",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}