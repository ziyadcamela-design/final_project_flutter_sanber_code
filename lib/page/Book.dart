import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perpustakaan/model/BookModel.dart';
import 'package:perpustakaan/service/Book_Service.dart';

class Book extends StatefulWidget {
  const Book({Key? key}) : super(key: key);

  @override
  State<Book> createState() => _BookState();
}

class _BookState extends State<Book> {
  late Future<List<BookModel>> futureBooks;

  @override
  void initState() {
    super.initState();
    futureBooks = fetchBooks('flutter');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: const Text('Book',style: TextStyle(fontWeight: FontWeight.bold
                  ),),
        ),
      ),
      body: FutureBuilder<List<BookModel>>(
        future: futureBooks,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final books = snapshot.data!;

          return ListView.builder(
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];

              return ListTile(
                style: ListTileStyle.list
                ,
                leading: book.thumbnail != null
                    ? Image.network(book.thumbnail!, width: 50)
                    : const Icon(Icons.book),

                title: Text(book.title,style: TextStyle(fontWeight: FontWeight.bold
                ),),
                subtitle: Text(
                  book.description ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                onTap: () {
                  context.push('/bookDetail', extra: book);
                },
              );
            },
          );
        },
      ),
    );
  }
}