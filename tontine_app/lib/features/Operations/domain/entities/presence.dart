

class presence{
  String idp;
  double amount;
  String iduser;
  double penalty;
  String time;
  final String? posterUsername;
  final String? posterEmail;
  final String? posterAddress;
  final String? posterContact;


  presence( { required this.idp,required  this.amount, required this.iduser, required this.penalty, required this.time,this.posterUsername, this.posterEmail, this.posterAddress, this.posterContact,});
}