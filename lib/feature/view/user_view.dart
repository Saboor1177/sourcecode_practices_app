import 'package:flutter/material.dart';

import '../controller/user_controller.dart';
import '../model/user_model.dart';

class UserView extends StatefulWidget {
  const UserView({super.key});

  @override
  State<UserView> createState() => _UserViewState();
}

class _UserViewState extends State<UserView> {
  final UserController _controller = UserController();

  late final Future<UserModel> _futureUser;
  late final Stream<UserModel> _singleStreamUser;
  late final Stream<UserModel> _broadcastStreamUser;

  @override
  void initState() {
    super.initState();
    _futureUser = _controller.loadFutureUser();
    _singleStreamUser = _controller.loadSingleStream();
    _broadcastStreamUser = _controller.loadBroadcastStream();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('future and stream'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "FutureBuilder",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            FutureBuilder<UserModel>(
              future: _futureUser,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting)
                  return const CircularProgressIndicator();
                print(
                  "ConnectionState.waiting _futureUser: ${ConnectionState.waiting}",
                );
                print("snapshot.hasData _futureUser: ${snapshot.hasData}");
                if (snapshot.hasData) {
                  return Text("Name: ${snapshot.data!.username} ");
                }
                return const Text("Error loading future data");
              },
            ),
            const Divider(height: 40),

            // const Text(
            //   "Single Stream",
            //   style: TextStyle(fontWeight: FontWeight.bold),
            // ),
            // StreamBuilder<UserModel>(
            //   stream: _singleStreamUser,
            //   builder: (context, snapshot) {
            //     if (snapshot.connectionState == ConnectionState.waiting) {
            //       return const Text("Connecting stream...");
            //     }
            //     print(
            //       "ConnectionState.waiting for _singleStreamUser: ${ConnectionState.waiting}",
            //     );
            //
            //     if (snapshot.hasData)
            //       return Text("Username: ${snapshot.data!.username}");
            //     return const Text("Stream finished");
            //   },
            // ),
            // const Divider(height: 40),
            const Text(
              "Single Subscription Streams",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            StreamBuilder<UserModel>(
              stream: _singleStreamUser,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Text("Connecting stream...");
                }
                print(
                  "ConnectionState.waiting for _singleStreamUser: ${ConnectionState.waiting}",
                );

                if (snapshot.hasData)
                  return Text("Username: ${snapshot.data!.username}");
                return const Text("Stream finished");
              },
            ),
            const Divider(height: 40),

            const Text(
              "Broadcast Streams",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            StreamBuilder<UserModel>(
              stream: _broadcastStreamUser,
              builder: (context, snapshot) => Text(
                "Target A View -> Name: ${snapshot.data?.name ?? 'Loading...'}",
              ),
            ),
            const SizedBox(height: 10),
            StreamBuilder<UserModel>(
              stream: _broadcastStreamUser,
              builder: (context, snapshot) => Text(

              "Target B View -> Email: ${snapshot.data?.email ?? 'Loading...'}",
              ),
            ),
            const SizedBox(height: 10),
            StreamBuilder<UserModel>(
              stream: _broadcastStreamUser,
              builder: (context, snapshot) => Text(

                "Target C View -> Username: ${snapshot.data?.username ?? 'Loading...'}",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
