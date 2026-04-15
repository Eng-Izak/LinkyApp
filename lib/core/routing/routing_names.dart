enum RoutingNames {
  home("/home"),
  signIn("/sign-in"),
  signUp("/sign-up"),
  forgotPassword("/forgot-password"),
  chat("/chat"),
  splash("/splash"),
  settings("/settings"),
  onboarding("/onboarding");

  const RoutingNames(String route);
}
 
// Example usage: RoutingNames.home.route