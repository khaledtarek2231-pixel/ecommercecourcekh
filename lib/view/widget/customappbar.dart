import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class Customappbar extends StatelessWidget {
  final String hintText;
  final void Function()? onPressedSearch;
  final void Function()? onpressednotifications;
  final void Function()? onpressefavorite;
  final Function(String)? onChanged;
  final TextEditingController? mycontroller;

  const Customappbar({
    super.key,
    required this.hintText,
    required this.onPressedSearch,
    required this.onpressednotifications,
    required this.onpressefavorite,
    required this.onChanged,
    required this.mycontroller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        children: [
          Expanded(
              child: TextFormField(
            controller: mycontroller,
            onChanged: onChanged,
            decoration: InputDecoration(
                prefixIcon: IconButton(
                    onPressed: onPressedSearch, icon: const Icon(Icons.search)),
                hintText: hintText.tr,
                hintStyle:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                filled: true,
                fillColor: Colors.grey.shade300,
                contentPadding: const EdgeInsets.all(10),
                border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15))),
          )),
          const SizedBox(
            width: 10,
          ),
          Container(
            decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(15)),
            width: 55,
            padding: const EdgeInsets.symmetric(vertical: 8),
            height: 48,
            child: IconButton(
                padding: const EdgeInsets.only(bottom: 1),
                onPressed: onpressednotifications,
                icon: const Icon(
                  Icons.notifications_on_outlined,
                  size: 34,
                )),
          ),
          const SizedBox(
            width: 10,
          ),
          Container(
            decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(15)),
            width: 55,
            padding: const EdgeInsets.symmetric(vertical: 8),
            height: 48,
            child: IconButton(
                padding: const EdgeInsets.only(bottom: 1),
                onPressed: onpressefavorite,
                icon: const Icon(
                  Icons.favorite_border_outlined,
                  size: 34,
                )),
          ),
        ],
      ),
    );
  }
}
