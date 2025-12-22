import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/controller/products_controller.dart';
import 'package:flutter_application_1/views/widgets/productscreen_widget.dart';
import 'package:provider/provider.dart';

class Productscreen extends StatefulWidget {
  const Productscreen({super.key});

  @override
  State<Productscreen> createState() => _ProductscreenState();
}

class _ProductscreenState extends State<Productscreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ProductsController>().getproducts();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modern Shop",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
        actions: [
          const Padding(
            padding: EdgeInsets.all(15.0),
            child: const Icon(Icons.shopping_cart),
          )
        ],
      ),
      body: Consumer<ProductsController>(builder: (context, p, child) {
        if (p.isloading) {
          return Center(child: CircularProgressIndicator());
        }
        if (p.error != null) {
          print(p.error);
        }
        return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: p.myproducts.length,
            itemBuilder: (context, index) => ProductWidget(
                  product: p.myproducts[index],
                ));
      }),
    );
  }
}
