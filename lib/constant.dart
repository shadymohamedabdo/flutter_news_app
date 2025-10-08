import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
class NewsItem extends StatelessWidget {

  const NewsItem({
    super.key,
    required this.article,
  });

  final dynamic article;

  @override
  Widget build(BuildContext context) {
    final myLaunchUrl = Uri.parse(article['url'] ?? '');
    return GestureDetector(
      onTap: () async {
        if (await canLaunchUrl(myLaunchUrl)) {
          await launchUrl(myLaunchUrl);
        } else {
          showDialog<String>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('فشل التحميل'),
              content: const Text('تعذر فتح الرابط'),
            ),
          );
        }
      },
      child: Row(
        children: [
          Container(
            height: 130,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[300],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child:
              article['image'] != null
                  ? Image.network(
                article['image'],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset('image/failed.png');
                },
              )
                  : Image.asset('image/failed.png'),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 15, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article['title'] ?? 'بدون عنوان',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 7),
                  Text(
                    article['description'] ?? '',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          IconButton(onPressed: () {
            SharePlus.instance.share(
              ShareParams(
                text: article['url'] ?? 'لا يوجد رابط للمشاركة',
              ),
            );
          }, icon: Icon(Icons.share)),
        ],
      ),
    );
  }
}
class NewsListView extends StatelessWidget {
  final List newsList;
  const NewsListView({super.key, required this.newsList});
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(8.0),
      physics: BouncingScrollPhysics(),
      itemCount: newsList.length,
      separatorBuilder: (context, index) => myDivider(),
      itemBuilder: (context, index) {
        final article = newsList[index];
        return NewsItem(article: article);
      },
    );
  }

  myDivider(){
    return Divider(thickness: 2, indent: 20, endIndent: 20,);
  }}

