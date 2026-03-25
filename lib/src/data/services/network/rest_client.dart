import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'endpoints.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: Endpoints.baseUrl)
abstract class RestClient {
  factory RestClient(Dio dio, {String? baseUrl}) = _RestClient;

  @GET('${Endpoints.prayerTimes}/{date}')
  Future<HttpResponse<dynamic>> getPrayerTimes(
    @Path('date') String date,
    @Queries() Map<String, dynamic> queries,
  );
}
