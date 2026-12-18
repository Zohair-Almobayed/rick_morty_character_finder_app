import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:number_trivia_app/core/network/network_info.dart';

@GenerateMocks([InternetConnection])
import 'network_info_test.mocks.dart';

void main() {
  late NetworkInfoImpl networkInfoImpl;
  late MockInternetConnection mockInternetConnection;
  setUp(() {
    mockInternetConnection = MockInternetConnection();
    networkInfoImpl = NetworkInfoImpl(mockInternetConnection);
  });
  group("Is connected ??", () {
    test(
      'Should forward the call to the InternetConnection.hasConncection',
      () async {
        // arrange
        /// Future.value(true) = Future<true>
        final testHasInternetConnection = Future.value(true);

        when(mockInternetConnection.hasInternetAccess)
            .thenAnswer((_) => testHasInternetConnection);
        // act
        final result = networkInfoImpl.isConnected;
        // assert
        verify(mockInternetConnection.hasInternetAccess);
        expect(result, testHasInternetConnection);
      },
    );
    
  });
}
