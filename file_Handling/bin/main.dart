import 'dart:io';

void initializeLogFile(){
  try{
    final directory = Directory('storage');
    if (!directory.existsSync()) {
      directory.createSync(recursive: true);
    }
    final file = File('${directory.path}/data.txt');
    file.writeAsStringSync('User activity log initialized');
  }catch(e){
    print('Error: Could not initialize file');
  }
}

void appendLogEntry(){
  try{
    final file = File('storage/data.txt');
    if (!file.existsSync()){
      print('File doesn\'t exist');
      return;
    }
    final time = DateTime.now().toIso8601String();
    file.writeAsStringSync('\n$time', mode: FileMode.append);
  }catch(e){
    print('Error:Could not append log entry');
  }
}

List <String> readLogFile(){
  try{
    final file = File('storage/data.txt');
    if (!file.existsSync()) {
      print('Log file does not exist.');
      return [];
    }
    final lines = file.readAsLinesSync();
    return lines;
  }catch(e){
    print('Error: Could not real log file');
    return[];
  }
}

List <String> listStorageFiles(){
  try{
    final directory = Directory('storage');
    if (!directory.existsSync()) {
      print('Storage directory does not exist.');
      return [];
    }
    final files = directory.listSync()
      .whereType<File>()
      .map((file) => file.uri.pathSegments.last)
      .toList();
    return files;
  }catch(e){
    print('Error: Could not list storage files');
    return[];
  }
}

bool deleteLogFile(){
  try{
    final file = File('storage/data.txt');
    if (!file.existsSync()) {
      print('Log file does not exist.');
      return false;
    }
    file.deleteSync();
    return true;
  }catch(e){
    print('Error: could not delete file');
    return false;
  }
}

void main(){
  initializeLogFile();
  appendLogEntry();
  print('${readLogFile()}');
  print('${listStorageFiles()}');
  bool del = deleteLogFile();

  if (del) {
    print('Log file deleted.');
  } else {
    print('No log file found to delete.');
  }
}