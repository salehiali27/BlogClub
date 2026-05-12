import 'package:blogclub/article.dart';
import 'package:blogclub/carousel/carousel_slider.dart';
import 'package:blogclub/data.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart'
    show
        Colors,
        InkWell,
        MaterialPageRoute,
        Scaffold,
        TextButton,
        TextTheme,
        Theme;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = AppDatabase.stories;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 16, 32, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Hi, Jonathan",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Image.asset(
                      "assets/img/icons/notification.png",
                      width: 28,
                      height: 28,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 0, 0),
                child: Text(
                  "Explore today's",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              ///////////////////////////stories//////////////////////////
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 110,
                child: _StoriesList(stories: stories),
              ),
              SizedBox(height: 16),
              ///////////////////////////carousel/////////////////////////
              _CategoryList(),

              //////////////////////////Blog/////////////////////////////
              _PostsList(),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final categories = AppDatabase.categories;
    return CarouselSlider.builder(
      itemCount: categories.length,
      itemBuilder: (context, index, realIndex) {
        double right = realIndex == categories.length - 1 ? 32 : 8;
        double left = realIndex == 0 ? 32 : 8;
        return _categoryItem(categories[realIndex], left, right);
      },
      options: CarouselOptions(
        scrollDirection: Axis.horizontal,
        viewportFraction: 0.8,
        aspectRatio: 1.2,
        initialPage: 0,
        scrollPhysics: BouncingScrollPhysics(),
        disableCenter: true,
        enableInfiniteScroll: false,
        enlargeCenterPage: true,
        enlargeStrategy: CenterPageEnlargeStrategy.height,
      ),
    );
  }

  Widget _categoryItem(Category category, double left, double right) {
    return Container(
      margin: EdgeInsets.fromLTRB(left, 0, right, 0),
      child: Stack(
        children: [
          Positioned.fill(
            top: 100,
            right: 100,
            left: 100,
            bottom: 15,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(blurRadius: 20, color: Color(0xaa0D253C)),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [Color(0xff0D253C), Colors.transparent],
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: Image.asset(
                  'assets/img/posts/large/${category.imageFileName}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 45,
            child: Text(
              category.title,
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoriesList extends StatelessWidget {
  const _StoriesList({required this.stories});

  final List<StoryData> stories;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(32, 15, 0, 0),
      itemCount: stories.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final story = stories[index];
        return Column(
          children: [
            Stack(
              children: [
                story.isViewed == false
                    ? _StoryNormal(story)
                    : _StoryViewed(story),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Image.asset(
                    "assets/img/icons/${story.iconFileName}",
                    width: 24,
                    height: 24,
                  ),
                ),
              ],
            ),
            Text(
              story.name,
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(fontSize: 12),
            ),
          ],
        );
      },
    );
  }

  Widget _StoryViewed(StoryData story) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        dashPattern: [8, 3],
        strokeWidth: 2,
        color: Color(0xff2D4379),
        radius: Radius.circular(24),
      ),

      child: Container(
        margin: EdgeInsets.fromLTRB(2, 0, 2, 3),
        width: 68,
        height: 68,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
        child: Container(
          margin: EdgeInsets.all(1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          padding: EdgeInsets.all(4),
          child: _profileImage(story),
        ),
      ),
    );
  }

  Widget _StoryNormal(StoryData story) {
    return Container(
      margin: EdgeInsets.fromLTRB(8, 0, 8, 6),
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          colors: [Color(0xff376AED), Color(0xff49B0E2), Color(0xff9CECFB)],
        ),
      ),
      child: Container(
        margin: EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        padding: EdgeInsets.all(4),
        child: _profileImage(story),
      ),
    );
  }

  Widget _profileImage(StoryData story) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.asset("assets/img/stories/${story.imageFileName}"),
    );
  }
}

class _PostsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final posts = AppDatabase.posts;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(32, 20, 32, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Latest News", style: TextTheme.of(context).bodyLarge),
              TextButton(onPressed: () {}, child: Text("More")),
            ],
          ),
        ),
        ListView.builder(
          itemCount: posts.length,
          itemExtent: 150,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final post = posts[index];
            return PostItem(post: post);
          },
        ),
      ],
    );
  }
}

class PostItem extends StatelessWidget {
  final PostData post;

  const PostItem({Key? key, required this.post});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (context) => ArticleScreen())),
      child: Container(
        margin: EdgeInsets.fromLTRB(32, 10, 32, 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 10, color: Color(0x1a5282FF))],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/img/posts/small/${post.imageFileName}",
                width: 120,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.caption,
                      style: TextStyle(
                        color: Color(0xff376AED),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(post.title),
                    SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Icon(
                          CupertinoIcons.hand_thumbsup,
                          color: Color(0xff2D4379),
                          size: 16,
                        ),
                        SizedBox(width: 3),
                        Text(
                          post.likes,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        SizedBox(width: 22),
                        Icon(
                          CupertinoIcons.clock,
                          color: Color(0xff2D4379),
                          size: 16,
                        ),
                        SizedBox(width: 3),
                        Text(
                          post.time,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Expanded(
                          child: Container(
                            alignment: Alignment.centerRight,
                            child: Icon(
                              post.isBookmarked
                                  ? CupertinoIcons.bookmark_fill
                                  : CupertinoIcons.bookmark,
                              color: Color(0xff2D4379),
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
