import 'package:open_peeps_avatar/src/models/peep.dart';
import 'package:open_peeps_avatar/src/atoms/accessories.dart';
import 'package:open_peeps_avatar/src/atoms/face.dart';
import 'package:open_peeps_avatar/src/atoms/facial_hair.dart';
import 'package:open_peeps_avatar/src/atoms/head.dart';

/// A Serializer which does a lossless compression of a [Peep].
abstract class PeepSerializer {
  /// Serializes a [Peep] into a single integer.
  static int serializeVersion1({required Peep peep}) {
    final headIndex = Head.atoms.indexOf(peep.head);
    final faceIndex = Face.atoms.indexOf(peep.face);
    final facialHairIndex = FacialHair.atoms.indexOf(peep.facialHair);
    final accessoryIndex = Accessories.atoms.indexOf(peep.accessory);

    var uniquePeepId = 0;
    uniquePeepId ^= headIndex;
    uniquePeepId <<= 8;
    uniquePeepId ^= faceIndex;
    uniquePeepId <<= 8;
    uniquePeepId ^= facialHairIndex;
    uniquePeepId <<= 8;
    uniquePeepId ^= accessoryIndex;
    return uniquePeepId;
  }

  /// Deserializes a unique [Peep] id into the actual [Peep] for displaying.
  static Peep deserializeVersion1({required int value}) {
    const moduloValue = 1 << 8;
    final accessoryIndex = (value >> 0) & 0xFF;
    final facialHairIndex = (value >> 8) % moduloValue;
    final faceIndex = (value >> 16) % moduloValue;
    final headIndex = (value >> 24) % moduloValue;

    // Codes can come from storage; wrap out-of-range bytes instead of
    // throwing. Valid codes are unaffected.
    final head = Head.atoms[headIndex % Head.atoms.length];
    final face = Face.atoms[faceIndex % Face.atoms.length];
    final facialHair =
        FacialHair.atoms[facialHairIndex % FacialHair.atoms.length];
    final accessory =
        Accessories.atoms[accessoryIndex % Accessories.atoms.length];

    return Peep(
      head: head,
      face: face,
      facialHair: facialHair,
      accessory: accessory,
    );
  }
}
