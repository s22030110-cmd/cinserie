import 'package:cinserie/domain/entities/actor.dart';
import 'package:cinserie/infrastructure/models/moviedb/credits_response.dart';

class ActorMapper {
  static Actor castToEntity(Cast cast) => Actor(
        id: cast.id,
        name: cast.name,
        profilePath: (cast.profilePath != null && cast.profilePath != '')
            ? 'https://image.tmdb.org/t/p/w500${cast.profilePath}'
            : 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2c/Default_pfp.svg/512px-Default_pfp.svg.png',
        character: cast.character ?? '',
      );
}