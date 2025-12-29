import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:async';

class MultiplayerService {
  static final MultiplayerService _instance = MultiplayerService._internal();
  factory MultiplayerService() => _instance;
  MultiplayerService._internal();

  FirebaseAuth get _auth => FirebaseAuth.instance;
  FirebaseDatabase get _db => FirebaseDatabase.instance;
  DatabaseReference get _roomsRef => _db.ref('rooms');
  
  String? roomId;
  String? playerId;
  StreamSubscription? _roomSubscription;

  // Callback for when other players move
  Function(String id, double y, int score)? onPlayerUpdate;
  // Callback for when a player leaves
  Function(String id)? onPlayerLeft;
  // Callback for room settings
  Function(int seed)? onSeedSynced;

  Future<void> initialize() async {
    final userCredential = await _auth.signInAnonymously();
    playerId = userCredential.user?.uid;
  }

  Future<void> joinRoom(String id) async {
    roomId = id;
    if (playerId == null) await initialize();

    final roomRef = _roomsRef.child(roomId!);
    
    // Check if room has a seed, if not, create one
    final snapshot = await roomRef.child('seed').get();
    if (!snapshot.exists) {
      final newSeed = DateTime.now().millisecondsSinceEpoch;
      await roomRef.update({'seed': newSeed});
      onSeedSynced?.call(newSeed);
    } else {
      onSeedSynced?.call(snapshot.value as int);
    }

    // Set initial player data
    await roomRef.child('players').child(playerId!).set({
      'y': 0.0,
      'score': 0,
      'lastUpdate': ServerValue.timestamp,
    });

    // Listen for changes in the room
    _roomSubscription = roomRef.child('players').onValue.listen((event) {
      final data = event.snapshot.value as Map?;
      if (data != null) {
        data.forEach((key, value) {
          if (key != playerId) {
            final playerStats = value as Map;
            onPlayerUpdate?.call(
              key as String,
              (playerStats['y'] as num).toDouble(),
              playerStats['score'] as int,
            );
          }
        });
      }
    });

    // Handle player disconnect
    await _roomsRef.child(roomId!).child('players').child(playerId!).onDisconnect().remove();
  }

  Future<void> updatePosition(double y, int score) async {
    if (roomId != null && playerId != null) {
      await _roomsRef.child(roomId!).child('players').child(playerId!).update({
        'y': y,
        'score': score,
        'lastUpdate': ServerValue.timestamp,
      });
    }
  }

  Future<void> leaveRoom() async {
    if (roomId != null && playerId != null) {
      await _roomsRef.child(roomId!).child('players').child(playerId!).remove();
      _roomSubscription?.cancel();
      roomId = null;
    }
  }
}
