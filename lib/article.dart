import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ArticleScreen extends StatelessWidget {
  const ArticleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Container(
        margin: EdgeInsets.only(right: 16),
        width: 111,
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Theme.of(context).colorScheme.primary,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.5),
            ),
          ],
        ),
        child: InkWell(
          onTap: () {
            showSnakBar(context, "Like button clicked");
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("2.1k", style: TextStyle(color: Colors.white)),
              SizedBox(width: 5),
              Image.asset("assets/img/icons/Thumbs.png", width: 25, height: 25),
            ],
          ),
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,

      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                floating: true,
                title: Text(
                  "Article",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.more_horiz_rounded),
                  ),
                  SizedBox(width: 16),
                ],
              ),
              SliverList(
                delegate: SliverChildListDelegate.fixed([
                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 16, 32, 16),
                    child: Text(
                      "Four Things Every Woman Needs To Know",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 0, 16, 16),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(12),
                          child: Image.asset(
                            "assets/img/stories/story_1.jpg",
                            width: 60,
                          ),
                        ),
                        SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Richard Gevain",
                                style: TextStyle(fontWeight: FontWeight.w400),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "2m ago",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black.withValues(alpha: 0.5),
                                ),
                              ),
                            ],
                          ),
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            CupertinoIcons.share,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            CupertinoIcons.bookmark,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                    child: Image.asset("assets/img/background/single_post.png"),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 20, 32, 16),
                    child: Text(
                      "A man's sexuality is never your mind responsibility",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 0, 32, 16),
                    child: Text(
                      "This statement really resonates with the idea of personal autonomy and the boundaries of our relationships. It implies that a man's sensual nature, his desires, and how he experiences or expresses his sensuality are fundamentally his own to navigate and own. It's not something that another person, partner, or even society is inherently obligated to manage, dictate, or be solely responsible for From a personal relationship perspective, this can be a powerful reminder that each individual is responsible for their own feelings and actions. It suggests that expecting someone else to be the sole guardian or controller of your sensuality can be an unfair burden. Instead, it points towards a dynamic where mutual understanding, communication, and respect for individual boundaries are key. If a man's sensuality is his own to manage, then perhaps healthy relationships involve open conversations about desires, consent, and expectations, rather than one person feeling burdened by the other's sensuality.This statement really resonates with the idea of personal autonomy and the boundaries of our relationships. It implies that a man's sensual nature, his desires, and how he experiences or expresses his sensuality are fundamentally his own to navigate and own. It's not something that another person, partner, or even society is inherently obligated to manage, dictate, or be solely responsible for From a personal relationship perspective, this can be a powerful reminder that each individual is responsible for their own feelings and actions. It suggests that expecting someone else to be the sole guardian or controller of your sensuality can be an unfair burden. Instead, it points towards a dynamic where mutual understanding, communication, and respect for individual boundaries are key. If a man's sensuality is his own to manage, then perhaps healthy relationships involve open conversations about desires, consent, and expectations, rather than one person feeling burdened by the other's sensuality.",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ]),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 111,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Theme.of(context).colorScheme.surface,
                    Theme.of(context).colorScheme.surface.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showSnakBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
