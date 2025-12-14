import 'package:mongo_dart/mongo_dart.dart';

class MongoService {
  final Db db;
  final DbCollection collection;

  MongoService(this.db, this.collection);

  static Future<MongoService> connect() async {
    // Replace with your MongoDB connection string
    var db = Db(
        'mongodb+srv://iwisdom331:<password>@trademore-app.pehvx9e.mongodb.net/?retryWrites=true&w=majority&appName=trademore-app');
    await db.open();

    // Replace with your database and collection names
    var collection = db.collection('trademore-app');
    return MongoService(db, collection);
  }

  Future<void> insertData(Map<String, dynamic> data) async {
    await collection.insert(data);
  }

  Future<List<Map<String, dynamic>>> getData() async {
    return await collection.find().toList();
  }

  void close() {
    db.close();
  }
}
