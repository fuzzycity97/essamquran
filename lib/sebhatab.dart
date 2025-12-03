import 'package:flutter/material.dart';

class SebhaTab extends StatefulWidget {
  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int taspehcounter = 0;
  int index = 0;
  double angle = 0;

  List<String> tasbeh = ["استغفر الله", 'سبحان الله', 'الحمدلله'];

  onTap() {
    taspehcounter++;
    angle += 3;
    if (taspehcounter == 33) {
      taspehcounter = 0;
      index++;
    }
    if (index == tasbeh.length) {
      index = 0;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          SizedBox(height: 50),
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 45),
                child: Image.asset('assets/images/head of seb7a.png'),
              ),
              GestureDetector(
                onTap: onTap,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * .040,
                    bottom: 26,
                  ),
                  child: Transform.rotate(
                    angle: angle,
                    child: Image.asset('assets/images/body of seb7a.png'),
                  ),
                ),
              ),
            ],
          ),
          Text(
            'عدد التسبيحات',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$taspehcounter',
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 25),
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              tasbeh[index],
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 25),
            ),
          ),
        ],
      ),
    );
  }
}
