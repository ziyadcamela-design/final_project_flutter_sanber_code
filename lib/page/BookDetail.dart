import 'package:flutter/material.dart';
import 'package:perpustakaan/model/BookModel.dart';

class BookDetail extends StatefulWidget {
  final BookModel book;

  const BookDetail({super.key, required this.book});

  @override
  State<BookDetail> createState() => _BookDetailState();
}

class _BookDetailState extends State<BookDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.book.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// 📷 IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: widget.book.thumbnail != null
                  ? Image.network(
                      widget.book.thumbnail!,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.broken_image, size: 100);
                      },
                    )
                  : const Icon(Icons.book, size: 100),
            ),

            const SizedBox(height: 20),

            /// 📖 TITLE
            Text(
              widget.book.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            /// 📝 DESCRIPTION
            Text(
              widget.book.description ?? 'No description available',
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}