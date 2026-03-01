// 🐦 Flutter imports:
import 'package:flutter/services.dart';

// 📦 Package imports:
import 'package:soundpool/soundpool.dart';


class SoundPool {
  factory SoundPool() {
    return _soundPool;
  }

  SoundPool._internal();
  static final SoundPool _soundPool = SoundPool._internal();

  Soundpool pool = Soundpool.fromOptions();
  int? alarmSoundStreamId;
  late Future<int> soundId;

  /*Future<int> loadSound() async {
    var asset = await rootBundle.load(Assets.utilities.sound.tap);
    return await pool.load(asset);
  }*/

  Future<void> playSound() async {
    var sound = await soundId;
    alarmSoundStreamId = await pool.play(sound);
  }
}
