import 'package:flutter/material.dart';
import '../utills/conponents/save button.dart';
import '../utills/conponents/saving function.dart';

class Additionscreen extends StatefulWidget {
  final VoidCallback? onQuoteAdded;
  const Additionscreen({super.key, this.onQuoteAdded});

  @override
  State<Additionscreen> createState() => _AdditionscreenState();
}

class _AdditionscreenState extends State<Additionscreen> {
  final TextEditingController quoteController = TextEditingController();

  void handleSave() {
    QuoteService.saveQuote(
      context: context,
      quote: quoteController.text,
      onSuccess: () {
        setState(() {
          quoteController.clear();
        });
        widget.onQuoteAdded?.call();
      },
    );
  }

  void handleDelete(int index) {
    setState(() {
      QuoteService.deleteQuote(index);
    });
    widget.onQuoteAdded?.call();
  }

  @override
  void dispose() {
    quoteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0B2E),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("Add Quote"),
        leading: const Icon(Icons.arrow_back),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 20),


            TextField(
              controller: quoteController,
              style: const TextStyle(color: Colors.white),
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Enter quote...",
                hintStyle: TextStyle(color: Colors.white38),
              ),
            ),

            const SizedBox(height: 30),

            SaveQuoteButton(onTap: handleSave),

            const SizedBox(height: 30),


            Text(
              'Saved Quotes (${QuoteService.quotes.length})',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),


            Expanded(
              child: QuoteService.quotes.isEmpty
                  ? const Center(
                child: Text(
                  'No quotes yet.\nAdd your first one above!',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white38, fontSize: 14),
                ),
              )
                  : ListView.builder(
                itemCount: QuoteService.quotes.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            QuoteService.quotes[index],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => handleDelete(index),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}