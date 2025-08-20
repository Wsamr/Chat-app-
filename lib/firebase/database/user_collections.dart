import 'dart:io';

import 'package:black_chat_app/core/constants/firebase_constant.dart';
import 'package:black_chat_app/firebase/database/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserCollections {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  CollectionReference<UserModel> getUserCollection() {
    return firestore
        .collection('users')
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
  }

  Future<void> addUser(String name, String imageUrl, String email) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("No user logged in");
    await getUserCollection()
        .doc(user.uid)
        .set(
          UserModel(id: user.uid, name: name, imageUrl: imageUrl, email: email),
          SetOptions(merge: true),
        );
  }

  Stream<QuerySnapshot<UserModel>> getUsers() {
    final user = FirebaseAuth.instance.currentUser;
    return getUserCollection().where(kId, isNotEqualTo: user!.uid).snapshots();
  }

  Stream<DocumentSnapshot<UserModel>> getDefineUser(String id) {
    return getUserCollection().doc(id).snapshots();
  }

  Future<UserModel?> getUserById(String id) async {
    final doc = await getUserCollection().doc(id).get();
    return doc.data();
  }

  CollectionReference<UserModel> friendCollection(String id) {
    final freindRef = getUserCollection()
        .doc(id)
        .collection(kFreinds)
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
    return freindRef;
  }

  Stream<QuerySnapshot<UserModel>> searchByName(String name) {
    final searchKey = name.toLowerCase();
    return getUserCollection().orderBy(kName).startAt([searchKey]).endAt([
      searchKey + '\uf8ff',
    ]).snapshots();
  }

  Future<void> addFriend(
    String friendId,
    String name,
    String imageUrl,
    String email,
  ) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("No user logged in");
    await friendCollection(user.uid)
        .doc(friendId)
        .set(
          UserModel(id: friendId, name: name, imageUrl: imageUrl, email: email),
          SetOptions(merge: true),
        );
  }

  CollectionReference<UserModel> requestFriendCollection(String id) {
    final freindRef = getUserCollection()
        .doc(id)
        .collection(kRequestFreind)
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
    return freindRef;
  }

  Future<void> sendFriendRequest(
    String toUserId,
    String name,
    String imageUrl,
    String email,
  ) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("No user logged in");

    await requestFriendCollection(toUserId)
        .doc(user.uid)
        .set(
          UserModel(id: user.uid, name: name, imageUrl: imageUrl, email: email),
          SetOptions(merge: true),
        );
  }

  Future<void> acceptFriendRequest(String fromUserId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("No user logged in");

    final batch = FirebaseFirestore.instance.batch();
    final currentUserId = user.uid;

    final currentUserFriends = friendCollection(currentUserId).doc(fromUserId);
    final fromUserFriends = friendCollection(fromUserId).doc(currentUserId);

    UserModel? friendData = await getUserById(fromUserId);
    UserModel? iAm = await getUserById(user.uid);
    if (friendData == null || iAm == null) {
      throw Exception("User data not found");
    }
    batch.set(currentUserFriends, {
      ...friendData.toJson(),
      'since': FieldValue.serverTimestamp(),
    });

    batch.set(fromUserFriends, {
      ...iAm.toJson(),
      'since': FieldValue.serverTimestamp(),
    });

    final requestDoc = requestFriendCollection(currentUserId).doc(fromUserId);

    batch.delete(requestDoc);

    await batch.commit();
  }

  Future<void> removeFriendRequest(String toUserId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception("No user logged in");

    await requestFriendCollection(toUserId).doc(user.uid).delete();
  }
}
