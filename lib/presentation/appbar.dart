import 'package:flutter/material.dart';

import '../size_confige.dart';

class DoctorAppBar extends StatelessWidget {
  const DoctorAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getRelativeWidth(0.04)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hi, Hosain",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      fontSize: getRelativeWidth(0.09)),
                ),
                SizedBox(height: getRelativeHeight(0.003)),
                Text(
                  "Find A Doctor & Specialist easily",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.blueGrey[400],
                      fontSize: getRelativeWidth(0.036)),
                ),
              ],
            ),
          ),
          SizedBox(width: getRelativeWidth(0.04)),
          Container(
            height: getRelativeHeight(0.06),
            width: getRelativeHeight(0.06),
            decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 3,
                    offset: Offset(0, 4),
                    color: Colors.black54,
                  )
                ],
                color: Color(0xffA295FD),
                borderRadius: BorderRadius.circular(5)),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.asset(
                  "assets/images/person.png",
                  fit: BoxFit.cover,
                )),
          )
        ],
      ),
    );
  }
}
