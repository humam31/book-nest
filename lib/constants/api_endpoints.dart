class ApiEndpoints {
  //Put you base url
  static const _baseURL = "https://booknest-exam-api.vercel.app/api";

  //Put you endpoint
  static String signUpApi = "$_baseURL/auth/register";
  static String logInApi = "$_baseURL/auth/login";
  static String authMe = "$_baseURL/auth/me";


}