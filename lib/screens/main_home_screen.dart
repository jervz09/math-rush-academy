import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:math_rush/models/quiz_model.dart';
import 'package:math_rush/screens/quiz_screen.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  List<QuizData> myData = [];

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const Text(
                "Math Rush",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // const Text("Let's play",
                  //     style:
                  //         TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
                  Padding(
  padding: const EdgeInsets.all(8.0),
  child: Center( // ⬅️ nag-center sa parent
    child: GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Number of columns
        crossAxisSpacing: 8.0, // Spacing between columns
        mainAxisSpacing: 8.0, // Spacing between rows
        childAspectRatio: 1, // Aspect ratio of each item
      ),
      itemBuilder: (context, index) => InkWell(
        onTap: () {
          List<Question> shuffledQuestions =
              List.from(myData[index].questions);
          shuffledQuestions.shuffle(); // Shuffle the questions
          List<Question> selectedQuestions = shuffledQuestions
              .take(10)
              .toList(); // Take the first 10 questions

          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) =>
                  QuizScreen(questionsList: selectedQuestions)));
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.blueGrey.shade100,
                blurRadius: 2,
                spreadRadius: 2,
                offset: const Offset(3, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // ⬅️ centered vertically
            crossAxisAlignment: CrossAxisAlignment.center, // ⬅️ centered horizontally
            children: [
              SvgPicture.asset(
                myData[index].imagePath,
                height: 80,
              ),
              const SizedBox(height: 8), // spacing
              Text(
                myData[index].title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
                textAlign: TextAlign.center, // ⬅️ center text
              ),
              Text(
                "${myData[index].questions.length} questions",
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center, // ⬅️ center text
              ),
            ],
          ),
        ),
      ),
      itemCount: myData.length,
    ),
  ),
)

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  getData() async {
    String data = await DefaultAssetBundle.of(context)
        .loadString("assets/json/quiz_data.json");
    final Map<String, dynamic> jsonResult = jsonDecode(data);
    log(jsonResult.entries.toString());
    QuizModel quizModel = QuizModel.fromJson(jsonResult);
    setState(() {
      myData = quizModel.data;
    });
  }
}
