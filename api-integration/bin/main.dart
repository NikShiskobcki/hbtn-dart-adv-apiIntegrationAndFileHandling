import 'dart:convert';
import 'package:http/http.dart' as http;

Future<Map<String, String>> fetchPost() async {
  try {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return {
        'title': data['title'],
        'body': data['body'],
      };
    } else {
      return {
        'title': 'unavailable',
        'body' : 'error fetching post'
      };
    }
  } catch (e) {
    return { 
      'title':'Unavailable',
      'body':'error fetchig post'
    };
  }
}

Future<List<String>> fetchPostTitles() async{
  try{
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await http.get(url);
    
    if (response.statusCode == 200) {
      final List<dynamic> posts = json.decode(response.body);
      return posts.map((post)=> post['title'].toString()).toList();
    }else{
      print('Error');
      return[];
    }
   }catch(e){
     print('Error fetching');
     return[];
   }
 }

Future<int?> sendPost() async{
  try{
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await http.post(
      url,
      headers: {
        'Content-type': 'application/json; charset=UTF-8',
      },
      body: json.encode({
        'title': 'Hello',
        'body': 'This is a test post',
        'userId': 1,
      }),
      );
    if (response.statusCode == 201) {
      final data = json.decode(response.body);
      return data['id'];
    } else {
      print('Error: Failed with status code ${response.statusCode}');
      return null;
    }
  } catch (e) {
    print('Error sending POST request: $e');
    return null;
  }
}

Future<dynamic> getJsonResponse(String url) async{
  try{
    final urx = Uri.parse(url);
    final response = await http.get(urx);
    
    if (response.statusCode == 200){
      return json.decode(response.body);
    }else{
      print('Error');
      return null;
    }
  }catch(e){
    print('Error');
    return null;
  }
}

void main() async {
  final post = await fetchPost();
  print(post);
  List<String> titles = await fetchPostTitles();
  print('Fetched ${titles.length} titles');
  print(titles);
  final postId = await sendPost();
  if (postId != null) {
    print('Post created with ID: $postId');
  } else {
    print('Post creation failed.');
  }
  
}
