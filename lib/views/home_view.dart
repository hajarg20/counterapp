import 'package:counterapp/cuibt/counter_cuibt.dart';
import 'package:counterapp/cuibt/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CounterCuibt, CounterState>(
      listener: (context, state) {
        if (state is counterAIncrementState) {
        } else {}
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text("Counter App"),
            backgroundColor: Colors.deepOrangeAccent,
          ),

          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        'Team A',
                        style: GoogleFonts.oswald(
                          color: Colors.white,
                          fontSize: 32,
                        ),
                      ),
                      Text(
                        '${BlocProvider.of<CounterCuibt>(context).TeamAPints}',
                        style: GoogleFonts.oswald(
                          color: Colors.white,
                          fontSize: 160,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrangeAccent,

                          minimumSize: Size(150, 50),
                        ),
                        onPressed: () {
                          BlocProvider.of<CounterCuibt>(
                            context,
                          ).TeamsIncreament(team: 'A', buttonNumber: 1);
                        },
                        child: Text(
                          'Add 1 Point',

                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrangeAccent,
                          overlayColor: Colors.orange,
                          minimumSize: Size(150, 50),
                        ),

                        onPressed: () {
                          BlocProvider.of<CounterCuibt>(
                            context,
                          ).TeamsIncreament(team: 'A', buttonNumber: 2);
                        },
                        child: Text(
                          'Add 2 Point',

                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrangeAccent,
                          overlayColor: Colors.orange,
                          minimumSize: Size(150, 50),
                        ),
                        onPressed: () {
                          BlocProvider.of<CounterCuibt>(
                            context,
                          ).TeamsIncreament(team: 'A', buttonNumber: 3);
                        },
                        child: Text(
                          'Add 3 Point',

                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 350,
                    child: VerticalDivider(color: Colors.white, thickness: 1),
                  ),
                  Column(
                    children: [
                      Text(
                        'Team B',
                        style: GoogleFonts.oswald(
                          color: Colors.white,
                          fontSize: 32,
                        ),
                      ),
                      Text(
                        '${BlocProvider.of<CounterCuibt>(context).TeamBPints}',
                        style: GoogleFonts.oswald(
                          color: Colors.white,
                          fontSize: 160,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrangeAccent,
                          overlayColor: Colors.orange,
                          minimumSize: Size(150, 50),
                        ),
                        onPressed: () {
                          BlocProvider.of<CounterCuibt>(
                            context,
                          ).TeamsIncreament(team: 'B', buttonNumber: 1);
                        },
                        child: Text(
                          'Add 1 Point',

                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrangeAccent,
                          overlayColor: Colors.orange,
                          minimumSize: Size(150, 50),
                        ),

                        onPressed: () {
                          BlocProvider.of<CounterCuibt>(
                            context,
                          ).TeamsIncreament(team: 'B', buttonNumber: 2);
                        },
                        child: Text(
                          'Add 2 Point',

                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrangeAccent,
                          overlayColor: Colors.orange,
                          minimumSize: Size(150, 50),
                        ),
                        onPressed: () {
                          BlocProvider.of<CounterCuibt>(
                            context,
                          ).TeamsIncreament(team: 'B', buttonNumber: 3);
                        },
                        child: Text(
                          'Add 3 Point',

                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrangeAccent,
                  overlayColor: Colors.orange,
                  minimumSize: Size(150, 50),
                ),
                onPressed: () {
                  BlocProvider.of<CounterCuibt>(context).resetPoints();
                },
                child: Text(
                  'Reset',

                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
