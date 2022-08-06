import 'package:crg_flutter_app/common/widgets/custom_expansion_tile.dart';
import 'package:crg_flutter_app/utils/utility_functions.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    Key? key,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
          itemCount: 3,
          itemBuilder: (context, i) {
            return Padding(
              padding: const EdgeInsets.all(30.0),
              child: Card(
                margin: const EdgeInsets.only(top: 12, right: 30),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                color: Colors.blue[800],
                clipBehavior: Clip.antiAlias,
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.83,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.pink, width: 1.0),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.only(left: 40.0, right: 30.0),
                    backgroundColor: Colors.blue[800],
                    trailing: Container(
                      width: MediaQuery.of(context).size.width * 0.49,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 0.5,
                                height: 50,
                                color: Colors.white,
                                margin: const EdgeInsets.only(right: 16.0),
                              ),
                              const Text(
                                "NUMBER -1",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                              const Text(
                                " TITLE",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ],
                          ),
                          /*  Row(
                              children: [
                                Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "guyguy",
                                      ),
                                    )),
                                Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: IconButton(
                                      icon: Icon(Icons.add, color: Colors.white),
                                      iconSize: 25,
                                      padding: const EdgeInsets.all(5.5),
                                      onPressed: () {},
                                    )),
                              ],
                            ),
                            Row(
                              children: [
                                Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: IconButton(
                                      icon: Icon(Icons.more_vert, color: Colors.white),
                                      iconSize: 25,
                                      padding: const EdgeInsets.all(5.5),
                                      onPressed: () {},
                                    )),
                                Container(
                                    margin: const EdgeInsets.only(right: 6),
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.blueAccent,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: IconButton(
                                      icon: Icon(Icons.share_outlined, color: Colors.white),
                                      iconSize: 20,
                                      padding: const EdgeInsets.all(5.5),
                                      onPressed: () {},
                                    )),
                                Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.blueAccent,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: IconButton(
                                      icon: Icon(Icons.arrow_forward, color: Colors.white),
                                      iconSize: 25,
                                      padding: const EdgeInsets.all(5.5),
                                      onPressed: () {
                                      },
                                    )),
                              ],
                            ),*/
                        ],
                      ),
                    ),
                    title: const Text(
                      "No",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                    children: [
                      Container(
                        width: double.maxFinite,
                        padding: const EdgeInsets.only(left: 40.0, right: 30.0, top: 20, bottom: 20),
                        color: Colors.blue[800],
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Subtitle",
                              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w300),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Subtitle2",
                              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w300),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Subtitle3",
                              style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w300),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              "Subtitle4",
                              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w300),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
}
