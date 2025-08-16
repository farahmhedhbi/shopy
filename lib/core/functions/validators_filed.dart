class ValidatorsFiled {
  //validation email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty){
      return 'Email requis';
    };
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$',
    );

    if(!emailRegex.hasMatch(value)){
      return 'Email incorect';
    }

    return null;
  }

  //validation password
  static String? validatePassword(String? value){
    if(value == null || value.isEmpty){
      return 'password requis';
    }
    if(value.length<6){
      return '6 caractéres minimum';
    }
    return null ;
  }

  static String? validateName(String? value){
    if(value == null || value.isEmpty){
      return 'name requis';
    }
    if(value.length<2){
      return '2 caractéres minimum';
    }
    return null ;
  
  }
}