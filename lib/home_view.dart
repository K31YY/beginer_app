import 'dart:async';

import 'package:beginer_app/constain.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final pageController = PageController();
  var lsMovies = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHINMDwumPmpU7khBaM3sqHk6uhd3A4Qk4Ug&s',
    'https://cdn.moviefone.com/admin-uploads/posters/insideout2-movie-poster_1709834077.jpg?d=360x540&q=80',
    'https://vader-prod.s3.amazonaws.com/1718308753-io2-specialty-headquarters-1s-v7-0-mech5-fs-666b4f74615a7.jpg',
  ];

  var categorys = ['All', 'Action', 'Comedy', 'Romance'];
  var selectedcate = 0;

  int _currentPage = 0;
  bool end = false;

  @override
  void initState() {
    Timer.periodic(Duration(seconds: 2), (Timer timer) {
      if (_currentPage == 2) {
        end = true;
      } else if (_currentPage == 0) {
        end = false;
      }

      if (end == false) {
        _currentPage++;
      } else {
        _currentPage--;
      }

      pageController.animateToPage(
        _currentPage,
        duration: Duration(milliseconds: 1000),
        curve: Curves.easeIn,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: kBackground,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: size.height * 0.45,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  PageView.builder(
                    controller: pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemCount: lsMovies.length,
                    itemBuilder: (context, index) {
                      return Image.network(lsMovies[index], fit: BoxFit.cover);
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      lsMovies.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 10, bottom: 10),
                        child: Container(
                          height: 10,
                          width: _currentPage == index ? 30 : 20,
                          decoration: BoxDecoration(
                            color: _currentPage == index
                                ? Colors.red
                                : Colors.grey,
                            shape: _currentPage == index
                                ? BoxShape.rectangle
                                : BoxShape.circle,
                            borderRadius: _currentPage == index
                                ? BorderRadius.circular(10)
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Category',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See All',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: size.height * 0.05,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categorys.length,
                      itemBuilder: (context, index) {
                        final cate = categorys[index];
                        return GestureDetector(
                          onTap: () {
                            selectedcate = index;
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: selectedcate == index
                                    ? Colors.red
                                    : unSelectedColor,
                              ),
                              width: 100,
                              child: Text(
                                cate,
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Mots Popular',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See All',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: size.height * 0.2,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: lsMovies.length,
                      itemBuilder: (context, index) {
                        final img = lsMovies[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Image.network(
                            img,
                            width: 120,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Lates Movies',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See All',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: size.height * 0.2,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: lsMovies.length,
                      itemBuilder: (context, index) {
                        final img = lsMovies[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Image.network(
                            img,
                            width: 120,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
