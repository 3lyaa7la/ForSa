void main() {
  List<Job> jobs = [
    Job(
      'Junior Business Analyst',
      'ABC Company',
      'Jeddah',
      true,
    ),
    Job(
      'Flutter Developer',
      'Tech Company',
      'Riyadh',
      true,
    ),
    Job(
      'Systems Analyst',
      'Digital Company',
      'Jeddah',
      false,
    ),
  ];

  for (Job job in jobs) {
    job.showInfo();
  }
}
class Job {
  String title;
  String company;
  String location;
  bool isAvailable;

  Job(this.title, this.company, this.location, this.isAvailable);
  void showInfo() {
    print('$title - $company - $location');
  }
}
