import '../models/channel.dart';
import '../models/match.dart';
import '../utils/constants.dart';

class ChannelService {
  ChannelService._();
  static final ChannelService instance = ChannelService._();

  // ── Static channel list (replace with API / M3U call in production) ──
  static final List<Channel> _channels = [
    Channel(
      id: 'bein1',
      name: 'beIN Sports 1',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/4/4a/BeIN_Sports_1_HD.png/200px-BeIN_Sports_1_HD.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catFootball,
      country: 'QA',
      isLive: true,
      quality: 'FHD',
      currentProgram: 'دوري أبطال أوروبا',
      viewers: 124500,
    ),
    Channel(
      id: 'bein2',
      name: 'beIN Sports 2',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/0/0f/BeIN_SPORTS_2.png/200px-BeIN_SPORTS_2.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catFootball,
      country: 'QA',
      isLive: true,
      quality: 'HD',
      currentProgram: 'الدوري الإسباني',
      viewers: 89200,
    ),
    Channel(
      id: 'bein3',
      name: 'beIN Sports 3',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/0/05/BeIN_Sports_3_HD.png/200px-BeIN_Sports_3_HD.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catFootball,
      country: 'QA',
      quality: 'HD',
      currentProgram: 'الدوري الفرنسي',
      viewers: 45000,
    ),
    Channel(
      id: 'ssc1',
      name: 'SSC Sport 1',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/5/50/SSC_Sport_1.png/200px-SSC_Sport_1.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catFootball,
      country: 'SA',
      isLive: true,
      quality: 'FHD',
      currentProgram: 'دوري روشن',
      viewers: 210000,
    ),
    Channel(
      id: 'ssc2',
      name: 'SSC Sport 2',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/3/30/SSC_Sport_2.png/200px-SSC_Sport_2.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catFootball,
      country: 'SA',
      quality: 'HD',
      currentProgram: 'استوديو تحليلي',
      viewers: 32000,
    ),
    Channel(
      id: 'adtv1',
      name: 'Abu Dhabi Sports 1',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/7/71/Abu_Dhabi_Sports_1.png/200px-Abu_Dhabi_Sports_1.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catSports,
      country: 'AE',
      isLive: true,
      quality: 'HD',
      currentProgram: 'UFC Live',
      viewers: 78000,
    ),
    Channel(
      id: 'espn',
      name: 'ESPN',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2f/ESPN_wordmark.svg/200px-ESPN_wordmark.svg.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catSports,
      country: 'US',
      isLive: true,
      quality: '4K',
      currentProgram: 'NBA Playoffs',
      viewers: 450000,
    ),
    Channel(
      id: 'sky',
      name: 'Sky Sports',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/a/a0/Sky_Sports_logo_2020.png/200px-Sky_Sports_logo_2020.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catFootball,
      country: 'GB',
      quality: '4K',
      currentProgram: 'Premier League',
      viewers: 520000,
    ),
    Channel(
      id: 'nbatv',
      name: 'NBA TV',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/a/a0/NBA_TV_logo.png/200px-NBA_TV_logo.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catBasketball,
      country: 'US',
      isLive: true,
      quality: 'FHD',
      currentProgram: 'Warriors vs Lakers',
      viewers: 180000,
    ),
    Channel(
      id: 'tennis',
      name: 'Tennis Channel',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/0/09/Tennis_Channel_logo.svg/200px-Tennis_Channel_logo.svg.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catTennis,
      country: 'US',
      quality: 'HD',
      currentProgram: 'Roland Garros',
      viewers: 42000,
    ),
    Channel(
      id: 'f1tv',
      name: 'F1 TV',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/33/F1.svg/200px-F1.svg.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catMotorsport,
      country: 'GB',
      quality: '4K',
      currentProgram: 'Monaco GP Highlights',
      viewers: 98000,
    ),
    Channel(
      id: 'alkass',
      name: 'Al Kass Sports',
      logoUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/5/5e/Al_Kass_Sports_Channel.png/200px-Al_Kass_Sports_Channel.png',
      streamUrl: AppConstants.demoStreamUrl,
      category: AppConstants.catFootball,
      country: 'QA',
      isLive: true,
      quality: 'HD',
      currentProgram: 'دوري نجوم QSL',
      viewers: 56000,
    ),
  ];

  // ── Public API ────────────────────────────────────────────────────────

  List<Channel> getAll() => List.from(_channels);

  List<Channel> byCategory(String cat) =>
      cat == AppConstants.catAll ? getAll() : getAll().where((c) => c.category == cat).toList();

  List<Channel> live() => getAll().where((c) => c.isLive).toList();

  List<Channel> search(String q) {
    final lower = q.toLowerCase();
    return getAll()
        .where((c) =>
            c.name.toLowerCase().contains(lower) ||
            (c.currentProgram?.toLowerCase().contains(lower) ?? false))
        .toList();
  }

  Channel? byId(String id) {
    try { return _channels.firstWhere((c) => c.id == id); }
    catch (_) { return null; }
  }

  // ── Today's matches (mock) ────────────────────────────────────────────

  List<MatchModel> todayMatches() => const [
    MatchModel(
      id: 'm1',
      homeTeam: 'ريال مدريد',
      awayTeam: 'بايرن ميونيخ',
      homeCountry: 'ES',
      awayCountry: 'DE',
      competition: 'دوري أبطال أوروبا',
      kickoffTime: '22:00',
      isLive: true,
      score: '2 - 1',
      channelId: 'bein1',
    ),
    MatchModel(
      id: 'm2',
      homeTeam: 'الهلال',
      awayTeam: 'النصر',
      homeCountry: 'SA',
      awayCountry: 'SA',
      competition: 'دوري روشن',
      kickoffTime: '20:00',
      isLive: true,
      score: '0 - 0',
      channelId: 'ssc1',
    ),
    MatchModel(
      id: 'm3',
      homeTeam: 'مانشستر سيتي',
      awayTeam: 'أرسنال',
      homeCountry: 'GB',
      awayCountry: 'GB',
      competition: 'الدوري الإنجليزي',
      kickoffTime: '18:30',
      channelId: 'sky',
    ),
    MatchModel(
      id: 'm4',
      homeTeam: 'برشلونة',
      awayTeam: 'أتلتيكو مدريد',
      homeCountry: 'ES',
      awayCountry: 'ES',
      competition: 'الدوري الإسباني',
      kickoffTime: '21:00',
      channelId: 'bein2',
    ),
    MatchModel(
      id: 'm5',
      homeTeam: 'Lakers',
      awayTeam: 'Warriors',
      homeCountry: 'US',
      awayCountry: 'US',
      competition: 'NBA Playoffs',
      kickoffTime: '03:30',
      channelId: 'nbatv',
    ),
  ];
}
