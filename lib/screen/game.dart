import 'dart:ffi';

import 'package:flutter/material.dart';
class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {

  void _tapped(int index){
    // ADD: Check if game is over
    if(gameOver) return;

    setState(() {
      if( oTurn && displayXO[index] == " "){
        displayXO[index] = "O";
      }else if(!oTurn && displayXO[index] == " "){
        displayXO[index] = "X";
      }

      oTurn = !oTurn;
      _checkwinner();
    });
  }

  void _checkwinner(){
    if( displayXO[0]== displayXO[1]
        && displayXO[0] == displayXO[2]
        && displayXO[0] != ' ' ){  // FIXED: Changed '' to ' '
      setState(() {
        resultdeclare = 'player' + displayXO[0] + 'Wins!';
        gameOver = true;  // ADD: Set game over
      });
    }
    //second row
    if( displayXO[3]== displayXO[4]
        && displayXO[3] == displayXO[5]
        && displayXO[3] != ' ' ){
      setState(() {
        resultdeclare = 'player' + displayXO[3] + 'Wins!';
        gameOver = true;
      });
    }

    //third row
    if( displayXO[6]== displayXO[7]
        && displayXO[6] == displayXO[8]
        && displayXO[6] != ' ' ){
      setState(() {
        resultdeclare = 'player' + displayXO[6] + 'Wins!';
        gameOver = true;
      });
    }

    // first column
    if( displayXO[0]== displayXO[3]
        && displayXO[0] == displayXO[6]
        && displayXO[0] != ' ' ){  // FIXED: Changed '' to ' '
      setState(() {
        resultdeclare = 'player' + displayXO[0] + 'Wins!';
        gameOver = true;
      });
    }

    // second column
    if( displayXO[1]== displayXO[4]
        && displayXO[1] == displayXO[7]
        && displayXO[1] != ' ' ) {  // FIXED: Changed '' to ' '
      setState(() {
        resultdeclare = 'player' + displayXO[1] + 'Wins!';
        gameOver = true;
      });
    }

    // third column
    if( displayXO[2]== displayXO[5]
        && displayXO[2] == displayXO[8]
        && displayXO[2] != ' ' ) {  // FIXED: Changed '' to ' '
      setState(() {
        resultdeclare = 'player' + displayXO[2] + 'Wins!';
        gameOver = true;
      });
    }

    // check diagonal
    if( displayXO[0]== displayXO[4]
        && displayXO[0] == displayXO[8]
        && displayXO[0] != ' ' ) {  // FIXED: Changed '' to ' '
      setState(() {
        resultdeclare = 'player' + displayXO[0] + 'Wins!';
        gameOver = true;
      });
    }

    // check diagonal
    if( displayXO[6]== displayXO[4]
        && displayXO[6] == displayXO[2]
        && displayXO[6] != ' ' ) {  // FIXED: Changed '' to ' '
      setState(() {
        resultdeclare = 'player' + displayXO[6] + 'Wins!';
        gameOver = true;
      });
    }

    // ADD: Check for draw
    if(!gameOver && !displayXO.contains(" ")){
      setState(() {
        resultdeclare = "It's a Draw!";
        gameOver = true;
      });
    }
  }

  // ADD: Reset function
  void _clearBoard(){
    setState(() {
      displayXO = [" ", " "," "," ", " "," "," ", " "," "];
      resultdeclare = ' ';
      oTurn = true;
      gameOver = false;
    });
  }

  List<String> displayXO = [" ", " "," "," ", " "," "," ", " "," "];
  String resultdeclare = ' ';
  bool oTurn = true;
  bool gameOver = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Tic Tac Toe", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white)),
                  SizedBox(height: 10),
                  // ADD: Display whose turn or result
                  Text(
                    resultdeclare.isEmpty
                        ? "Player ${oTurn ? 'O' : 'X'}'s Turn"
                        : resultdeclare,
                    style: TextStyle(fontSize: 20, color: Colors.yellow, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: GridView.builder(
                itemCount: 9,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3) , itemBuilder:(context, index) {
                return GestureDetector(
                  onTap: (){
                    _tapped(index);
                  },child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      width: 5,
                      color: Colors.yellow,
                    ),
                    color: Colors.deepPurpleAccent,
                  ),
                  child: Center(child: Text(displayXO[index],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40, color: Colors.white),)),
                ),

                );
              }, ),
            ),
            // ADD: Reset button
            Expanded(
              flex: 1,
              child: Center(
                child: ElevatedButton(
                  onPressed: _clearBoard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: Text(
                    "New Game",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}