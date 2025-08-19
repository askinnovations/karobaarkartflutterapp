import 'package:get/get.dart';
import '../../../utils/utils.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: kHomeController.isEnglish.stream,
        builder: (context, snapshot) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "${AppTexts.notifications}",
              style: primary16w600(),
            ),
            titleSpacing: 0,
            automaticallyImplyLeading: false,
            leading: InkWell(
              onTap: () {
                Get.back();
              },
              child: const Icon(
                Icons.arrow_back_ios,
                size: 20,
                color: Colors.black,
              ),
            ),
          ),
          body: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20,),
            shrinkWrap: true,
            primary: false,
            itemCount: 15,
            itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                tileColor: AppColors.colorF7F8F8,
                leading: getNetworkImage(url: "https://kamalmotors.co.in/wp-content/uploads/2022/06/Ace-HT-Comp-e1656495622609.webp",borderRadius: 100,width: 50,height: 50),
                title: Text("Vehicle Name",style: black16w500(),),
                subtitle: Text("Model",style: black14w400(),),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("₹ 8,55,000",style: black12w600().copyWith(color: AppColors.colorEC6F25),),
                    heightBox(height: 5),
                    Text("20 min ago",style: black12w400().copyWith(color: AppColors.color7B6F72),),
                  ],
                ),
              ),
            );
          },)
        );
      }
    );
  }
}
