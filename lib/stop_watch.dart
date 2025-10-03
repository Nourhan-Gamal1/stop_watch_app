
import 'dart:async';

import 'package:flutter/material.dart';

class StopWatchApp extends StatefulWidget {
  const StopWatchApp({super.key});

  @override
  State<StopWatchApp> createState() => _StopWatchAppState();
}

class _StopWatchAppState extends State<StopWatchApp> {
  Duration duration = Duration(seconds: 0);
  Timer? repeatedfunc;
  bool isRunning = false;
  startTimer() {
    repeatedfunc = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        int newseconds = duration.inSeconds + 1;
        duration = Duration(seconds: newseconds);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 26, 35, 47),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            color: Colors.white),
                        child: Text(
                          duration.inHours
                              .remainder(60)
                              .toString()
                              .padLeft(2, '0'),
                          style: TextStyle(fontSize: 70),
                        )),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Hours',
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  width: 25,
                ),
                Column(
                  children: [
                    Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            color: Colors.white),
                        child: Text(
                          duration.inMinutes
                              .remainder(60)
                              .toString()
                              .padLeft(2, '0'),
                          style: TextStyle(fontSize: 70),
                        )),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Minutes',
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  width: 25,
                ),
                Column(
                  children: [
                    Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            color: Colors.white),
                        child: Text(
                          duration.inSeconds
                              .remainder(60)
                              .toString()
                              .padLeft(2, '0'),
                          style: TextStyle(fontSize: 70),
                        )),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Seconds',
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 60,
            ),
            isRunning
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor:
                                WidgetStatePropertyAll(Colors.pink),
                            padding: WidgetStatePropertyAll(EdgeInsets.all(15)),
                          ),
                          onPressed: () {
                            if (repeatedfunc!.isActive) {
                              setState(() {
                              repeatedfunc!.cancel();  
                              });
                              
                            } else {
                              startTimer();
                            }
                          },
                          child: Text(
                            (repeatedfunc!.isActive) ? ' STOP ' : 'Resume',
                            style: TextStyle(color: Colors.white, fontSize: 25),
                          )),
                      SizedBox(
                        width: 20,
                      ),
                      ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor:
                                WidgetStatePropertyAll(Colors.pink),
                            padding: WidgetStatePropertyAll(EdgeInsets.all(15)),
                          ),
                          onPressed: () {
                            repeatedfunc!.cancel();
                            setState(() {
                              duration = Duration(seconds: 0);
                              isRunning = false;
                            });
                          },
                          child: Text(
                            'CANCEL',
                            style: TextStyle(color: Colors.white, fontSize: 25),
                          )),
                    ],
                  )
                : ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor:
                          WidgetStatePropertyAll(Colors.blueAccent),
                      padding: WidgetStatePropertyAll(EdgeInsets.all(15)),
                    ),
                    onPressed: () {
                      startTimer();
                      setState(() {
                        isRunning = true;
                      });
                    },
                    child: Text(
                      'start timer',
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    )),
          ],
        ),
      ),
    );
  }
}
