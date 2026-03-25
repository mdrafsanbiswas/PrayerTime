import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/repositories/prayer_schedule_repository_impl.dart';
import '../../data/services/cache/cache_service.dart';
import '../../data/services/cache/shared_preferences_service.dart';
import '../../data/services/network/endpoints.dart';
import '../../data/services/network/rest_client.dart';
import '../../domain/repositories/prayer_schedule_repository.dart';
import '../../domain/use_cases/fetch_prayer_schedule_use_case.dart';

part 'dependency_injection.g.dart';
part 'parts/externals.dart';
part 'parts/repository.dart';
part 'parts/services.dart';
part 'parts/use_cases.dart';
