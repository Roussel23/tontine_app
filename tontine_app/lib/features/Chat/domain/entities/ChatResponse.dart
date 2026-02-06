class ChatResponse{
  String idResponse;
  String response;
  String posterId;
  String timeResponse;
  final String? posterUsername;
  final String? posterEmail;
  final String? posterAddress;
  final String? posterContact;

  ChatResponse({required this.idResponse,required  this.response,required this.timeResponse,required this.posterId,
    this.posterUsername, this.posterEmail, this.posterAddress, this.posterContact, });
}