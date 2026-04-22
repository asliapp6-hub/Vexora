class Channel {
  final String id;
  final String name;
  final String logoUrl;
  final String streamUrl;
  final String category;
  final String country;
  final bool   isLive;
  final String quality;
  final String? currentProgram;
  final int    viewers;
  bool isFavorite;

  Channel({
    required this.id,
    required this.name,
    required this.logoUrl,
    required this.streamUrl,
    required this.category,
    required this.country,
    this.isLive       = false,
    this.quality      = 'HD',
    this.currentProgram,
    this.viewers      = 0,
    this.isFavorite   = false,
  });

  Channel copyWith({
    bool? isFavorite,
    bool? isLive,
    String? currentProgram,
  }) =>
      Channel(
        id:             id,
        name:           name,
        logoUrl:        logoUrl,
        streamUrl:      streamUrl,
        category:       category,
        country:        country,
        isLive:         isLive         ?? this.isLive,
        quality:        quality,
        currentProgram: currentProgram ?? this.currentProgram,
        viewers:        viewers,
        isFavorite:     isFavorite     ?? this.isFavorite,
      );

  factory Channel.fromJson(Map<String, dynamic> j) => Channel(
    id:             j['id']             as String,
    name:           j['name']           as String,
    logoUrl:        j['logo_url']       as String,
    streamUrl:      j['stream_url']     as String,
    category:       j['category']       as String,
    country:        j['country']        as String,
    isLive:         (j['is_live']       as bool?)  ?? false,
    quality:        (j['quality']       as String?) ?? 'HD',
    currentProgram: j['current_program'] as String?,
    viewers:        (j['viewers']       as int?)    ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'id':              id,
    'name':            name,
    'logo_url':        logoUrl,
    'stream_url':      streamUrl,
    'category':        category,
    'country':         country,
    'is_live':         isLive,
    'quality':         quality,
    'current_program': currentProgram,
    'viewers':         viewers,
  };
}
