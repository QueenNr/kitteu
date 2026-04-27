import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String)? onSubmit;
  final VoidCallback? onDelete;
  
  const BerandaPage({super.key, this.onSubmit, this.onDelete});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  late TextEditingController summaryController;
  late TextEditingController experienceController;

  @override
  void initState() {
    super.initState();
    summaryController = TextEditingController();
    experienceController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Pertemuan 5"),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 10),

              // FORM SUMMARY
              Padding(
                padding: EdgeInsets.all(16),
                child: TextField(
                  controller: summaryController,
                  decoration: InputDecoration(
                    labelText: 'Summary',
                    hintText: 'Masukkan ringkasan Anda',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  maxLines: 3,
                ),
              ),

              SizedBox(height: 10),

              // FORM EXPERIENCE
              Padding(
                padding: EdgeInsets.all(16),
                child: TextField(
                  controller: experienceController,
                  decoration: InputDecoration(
                    labelText: 'Experience',
                    hintText: 'Masukkan pengalaman Anda',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  maxLines: 5,
                ),
              ),

              SizedBox(height: 10),

              // SUBMIT
              InkWell(
                onTap: () {
                  SimpleAlertDialog.show(
                    context,
                    assetImagepath: AnimatedImage.confirm,
                    buttonsColor: Colors.green,
                    title: AlertTitleText("Apakah kamu yakin?"),
                    content: AlertContentText(
                      "Apakah kamu ingin submit data"
                    ),
                    onConfirmButtonPressed: (ctx) {
                      widget.onSubmit?.call(
                        summaryController.text,
                        experienceController.text,
                      );

                      CherryToast.success(
                        title: Text("Berhasil submit data!"),
                      ).show(context);

                      Navigator.pop(context);
                    },
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Submit",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.normal,
                          color: Colors.white
                        ),
                      )
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),

              // DELETE
              InkWell(
                onTap: () {
                  SimpleAlertDialog.show(
                    context,
                    assetImagepath: AnimatedImage.warning,
                    buttonsColor: Colors.green,
                    title: AlertTitleText("Apakah kamu yakin?"),
                    content: AlertContentText( "Apakah kamu yakin ingin menghapus data?"),
                    onConfirmButtonPressed: (ctx) {
                      summaryController.clear();
                      experienceController.clear();
                      widget.onDelete?.call();
                      CherryToast.success(
                        inheritThemeColors: true,
                        title: Text("Berhasil menghapus data!"),
                        borderRadius: 0,
                      ).show(context);
                      Navigator.pop(context);
                    },
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Delete",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              SizedBox(height: 10),

              // SHOW DIALOG
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Show Dialog"),
                      content: Text("Ini adalah contoh dialog sederhana"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("Close"),
                        )
                      ],
                    )
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Show Dialog",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    summaryController.dispose();
    experienceController.dispose();
    super.dispose();
  }
}