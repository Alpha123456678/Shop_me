import 'package:flutter/material.dart';

class GlobalMethod {
  Future<void> showDialogg(
    String title,
    String subTitle,
    Function fct,
    BuildContext context,
  ) async {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 6.0),
              child: Image.network(
                'https://media.gettyimages.com/id/1407160246/vector/danger-triangle-icon.jpg?s=612x612&w=gi&k=20&c=ZVCdSFtDfXtyxoH-UmUqZAKEQMH5sLFsQWulOOpN0iM=',
                height: 20,
                width: 20,
              ),
            ),
            Padding(padding: const EdgeInsets.all(8.0), child: Text(title)),
          ],
        ),
        content: Text(subTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              fct();
              Navigator.pop(context);
            },
            child: Text('Okay'),
          ),
        ],
      ),
    );
  }

  Future<void> authErrorHandle(String subTitle, BuildContext context) async {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 6.0),
              child: Image.network(
                'https://media.gettyimages.com/id/1407160246/vector/danger-triangle-icon.jpg?s=612x612&w=gi&k=20&c=ZVCdSFtDfXtyxoH-UmUqZAKEQMH5sLFsQWulOOpN0iM=',
                height: 20,
                width: 20,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('An Error Occurred'),
            ),
          ],
        ),
        content: Text(subTitle),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Okay'),
          ),
        ],
      ),
    );
  }
}
