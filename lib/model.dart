import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:task_apiex/dashboard.dart';
import 'package:task_apiex/update.dart';

class Model extends StatelessWidget {
  final dynamic list;

  const Model({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    if (list == null || list is! List || list.isEmpty) {
      return const Center(
        child: Text(
          "No products found",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: list.length,
      itemBuilder: (context, index) {
        var item = list[index];
        var name = item["pname"] ?? item["ProductName"] ?? item["name"] ?? item["p_name"] ?? "Unnamed Product";
        var des = item["pdes"] ?? item["Description"] ?? item["des"] ?? item["p_des"] ?? item["description"] ?? "No description";
        var price = item["pprice"] ?? item["Price"] ?? item["price"] ?? item["p_price"] ?? "0";
        var pid = item["pid"] ?? item["ProductID"] ?? item["id"] ?? item["p_id"] ?? "";

        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.07),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.15),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Product Rose-Violet Emblem Icon Badge
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF43F5E), Color(0xFF8B5CF6)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFF43F5E).withOpacity(0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Product Title, Description, and Price
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name.toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            des.toString(),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.7),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),

                          // Amber Sunset Price Chip
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF59E0B).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: const Color(0xFFFBBF24).withOpacity(0.4)),
                            ),
                            child: Text(
                              "₹ ${price.toString()}",
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFBBF24),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Actions: Edit & Delete
                    Column(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Update(
                                  pid: pid,
                                  pname: name,
                                  pprice: price,
                                  pd: des,
                                ),
                              ),
                            ).then((_) {
                              if (context.mounted) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const Dashboard()),
                                );
                              }
                            });
                          },
                          icon: const Icon(Icons.edit_rounded, color: Color(0xFFF43F5E), size: 22),
                          tooltip: "Edit",
                        ),
                        IconButton(
                          onPressed: () async {
                            var url = "https://shivaay.us.cc/task/delete.php";
                            var url2 = Uri.parse(url);
                            await http.post(url2, body: {
                              "pid": pid.toString(),
                              "id": pid.toString(),
                              "ProductID": pid.toString()
                            });
                            if (context.mounted) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => const Dashboard()),
                              );
                            }
                          },
                          icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 22),
                          tooltip: "Delete",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
