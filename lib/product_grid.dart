import 'package:flutter/material.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> products = [
      {
        "name": "Stylish Shirt",
        "image": "asset/bajukemeja.jpg",
        "price": "\$150.0",
        "oldPrice": "\$200",
        "discount": "25%",
      },
      {
        "name": "Casual Pants",
        "image": "asset/celana.jpg",
        "price": "\$120.0",
        "oldPrice": "\$150",
        "discount": "20%",
      },
      {
        "name": "Elegant Watch",
        "image": "asset/jam tangan.jpg",
        "price": "\$300.0",
        "oldPrice": "\$400",
        "discount": "25%",
      },
      {
        "name": "Leather Shoes",
        "image": "asset/sepatu.jpg",
        "price": "\$250.0",
        "oldPrice": "\$300",
        "discount": "17%",
      },
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        // Ditingkatkan dari 0.7 ke 0.85 agar kartu lebih pendek dan padat
        childAspectRatio: 0.85,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar produk
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: Image.asset(
                    product["image"]!,
                    fit: BoxFit
                        .cover, // Memastikan gambar menutupi area dengan baik
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.error)),
                  ),
                ),
              ),
              // Informasi produk
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product["name"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 1, // Membatasi nama agar tidak terlalu tinggi
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      children: [
                        Text(
                          product["price"]!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          product["oldPrice"]!,
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
