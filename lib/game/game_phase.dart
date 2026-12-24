/// Status of each planned development phase shown in the Adventure Roadmap.
enum PhaseStatus { completed, active, upcoming }

class GamePhase {
  const GamePhase({
    required this.number,
    required this.title,
    required this.summary,
    required this.status,
  });

  final int number;
  final String title;
  final String summary;
  final PhaseStatus status;
}
