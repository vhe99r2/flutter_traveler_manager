import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SaveItemCustomWidget extends StatelessWidget {

  final String imageLink;
  final String siteName;
  const SaveItemCustomWidget({super.key, this.imageLink="",this.siteName=""});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.symmetric(horizontal: 10.0,vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 80,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const CircularProgressIndicator(),
                  Container(
                    width: 150,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(0),
                      image: DecorationImage(
                        image: NetworkImage(imageLink),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "added".tr(),
                maxLines: 1,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 14,color: Theme.of(context).appBarTheme.backgroundColor==Colors.black?Colors.white:Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
