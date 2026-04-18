enum RoutingNames {
  home("/home"),
  signIn("/sign-in"),
  signUp("/sign-up"),
  forgotPassword("/forgot-password"),
  chat("/chat"),
  splash("/"),
  settings("/settings"),
  onboarding("/onboarding");

  final String route;
  const RoutingNames(this.route);
}
