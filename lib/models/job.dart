class Job {
  String title;
  String company;
  String location;
  bool isAvailable;

  Job(
      this.title,
      this.company,
      this.location,
      this.isAvailable,
      );

  void showInfo() {
    print('$title - $company - $location');
  }
}