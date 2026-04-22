class MatchModel {
  final String id;
  final String homeTeam;
  final String awayTeam;
  final String homeCountry;
  final String awayCountry;
  final String competition;
  final String kickoffTime;   // e.g. "22:00"
  final bool   isLive;
  final String? score;        // e.g. "2 - 1"
  final String? channelId;

  const MatchModel({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeCountry,
    required this.awayCountry,
    required this.competition,
    required this.kickoffTime,
    this.isLive    = false,
    this.score,
    this.channelId,
  });
}
