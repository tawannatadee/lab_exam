import '../models/homework.dart';

// AI-ASSISTED: Service class for managing homework operations
class HomeworkService {
  List<Homework> homeworkList = [];
  List<Homework> filteredList = [];
  String searchQuery = '';

  // AI-ASSISTED: Initialize filtered list
  void initialize() {
    filteredList = homeworkList;
  }

  // AI-ASSISTED: BONUS 4 - Filter search results by subject or description
  void filterSearchResults(String query) {
    searchQuery = query;
    if (query.isEmpty) {
      filteredList = homeworkList;
    } else {
      filteredList = homeworkList
          .where(
            (hw) =>
                hw.subject.toLowerCase().contains(query.toLowerCase()) ||
                hw.title.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
  }

  // AI-ASSISTED: Add new homework to the list
  void addHomework(Homework homework) {
    homeworkList.add(homework);
    filterSearchResults(searchQuery);
  }

  // AI-ASSISTED: Delete homework by ID
  void deleteHomework(String id) {
    homeworkList.removeWhere((hw) => hw.id == id);
    filterSearchResults(searchQuery);
  }

  // AI-ASSISTED: Toggle homework completion status
  void toggleHomeworkDone(String id) {
    final hw = homeworkList.firstWhere((hw) => hw.id == id);
    hw.isDone = !hw.isDone;
    filterSearchResults(searchQuery);
  }

  // AI-ASSISTED: Update list order after reordering
  void reorderHomework(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final homework = homeworkList.removeAt(oldIndex);
    homeworkList.insert(newIndex, homework);
  }

  // AI-ASSISTED: Get filtered list
  List<Homework> getFilteredList() => filteredList;

  // AI-ASSISTED: Get all homework
  List<Homework> getAllHomework() => homeworkList;

  // AI-ASSISTED: Check if list is empty
  bool isEmpty() => filteredList.isEmpty;

  // AI-ASSISTED: Get search query
  String getSearchQuery() => searchQuery;
}
