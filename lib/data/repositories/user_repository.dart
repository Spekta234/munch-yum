import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:munch_yum/data/models/user_model.dart';
import 'package:munch_yum/data/repositories/authentication_repository.dart';

import '../../utils/exceptions/firebase_auth_exceptions.dart';
import '../../utils/exceptions/firebase_exceptions.dart';
import '../../utils/exceptions/format_exceptions.dart';
import '../../utils/exceptions/platform_exceptions.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  /// Save user data to fire store
  Future<void> saveUserRecord(UserModel user) async {
    try{
      await _db.collection("Users").doc(user.id).set(user.toJson());
    }  on FirebaseAuthException catch (e){
      throw MFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw MFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const MFormatException().message;
    } on PlatformException catch (e) {
      throw MPlatformException(e.code).message;
    }
    catch (e) {
      throw 'Something went wrong, Try again';
    }
  }

  /// Save user location to fire store
  Future<void> saveLocation(String userId, String outlet) async {
    try {
      await _db.collection("Users").doc(userId).update({
        'SelectedOutlet': outlet,
        'HasSelectedLocation': true,
      });
    } on FirebaseAuthException catch (e) {
      throw MFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw MFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const MFormatException().message;
    } on PlatformException catch (e) {
      throw MPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Try again';
    }
  }

  /// Fetch user data from fire store
  Future<UserModel> fetchUserRecord() async {
    try{
      final uid = AuthenticationRepository.instance.authUser?.uid;
      if (uid == null) return UserModel.empty();
      final documentSnapshot = await _db.collection("Users").doc(uid).get();
      if (documentSnapshot.exists) {
        return UserModel.fromSnapshot(documentSnapshot);
      } else {
        return UserModel.empty();
      }
    } on FirebaseAuthException catch (e) {
      throw MFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw MFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const MFormatException().message;
    } on PlatformException catch (e) {
      throw MPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Try again';
    }
  }

  Future<void> activateLoyalty(String userId, {
    required String gender,
    required String dob,
    String? outletCode,
  }) async {
    try {
      await _db.collection("Users").doc(userId).update({
        'HasActivatedLoyalty' : true,
        'Gender' : gender,
        'DateOfBirth' : dob,
        'LoyaltyOutletCode' : outletCode,
        'LoyaltyPoints' : 0,
      });
    } catch (e) {
      throw 'Something went wrong. Try again';
    }
  }

  Future<void> applyLoyaltyChange(String userId, {required int earned, required int redeemed}) async {
    try {
      await _db.collection("Users").doc(userId).update({
        'LoyaltyPoints': FieldValue.increment(earned - redeemed),
        'LifetimePoints' : FieldValue.increment(earned),
      });
    } catch (e) {
      throw 'Something went wrong. Try again';
    }
  }


  Future<void> updateSingleField(Map<String, dynamic> json) async {
    try {
      final userId = AuthenticationRepository.instance.authUser?.uid;
      await _db.collection('Users').doc(userId).update(json);
    } on FirebaseAuthException catch (e) {
      throw MFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw MFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const MFormatException().message;
    } on PlatformException catch (e) {
      throw MPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Try again';
    }
  }

  Future<void> deleteUserAddresses(String userId) async {
    try {
     final collectionRef = _db.collection('Users').doc(userId).collection('Addresses');

     final snapshot = await collectionRef.get();

     final batch = _db.batch();
     for (var doc in snapshot.docs) {
       batch.delete(doc.reference);
     }

     await batch.commit();
    } on FirebaseException catch (e) {
      throw MFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const MFormatException().message;
    } on PlatformException catch (e) {
      throw MPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Try again';
    }
  }

  Future<void> deleteUserOrders(String userId) async {
    try {
      final collectionRef = _db.collection('Users').doc(userId).collection('Orders');

      final snapshot = await collectionRef.get();

      var batch = _db.batch();
      int count = 0;

      for (var doc in snapshot.docs) {
        batch.delete(doc.reference);
        count ++;
        if (count == 2) {
          await batch.commit();
          batch = _db.batch();
          count = 0;
        }
      }

      if (count > 0) await batch.commit();

    } on FirebaseException catch (e) {
      throw MFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const MFormatException().message;
    } on PlatformException catch (e) {
      throw MPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Try again';
    }
  }

  Future<void> removeUserRecord(String userId) async {
    try {
      await _db.collection('Users').doc(userId).delete();
    }on FirebaseException catch (e) {
      throw MFirebaseException(e.code).message;
    } on FormatException catch (_) {
      throw const MFormatException().message;
    } on PlatformException catch (e) {
      throw MPlatformException(e.code).message;
    } catch (e) {
      throw 'Something went wrong, Try again';
    }
  }
}



