import 'package:fake_store_clean_architecture_tdd/core/network/network_info.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'network_info_test.mocks.dart';

@GenerateNiceMocks([MockSpec<InternetConnectionChecker>()])
void main() {

  late NetworkInfoImpl networkInfo;
  late MockInternetConnectionChecker mockInternetConnectionChecker;

  setUp(() {
    mockInternetConnectionChecker = MockInternetConnectionChecker();
    networkInfo = NetworkInfoImpl(connectionChecker: mockInternetConnectionChecker);
  });

  test("Deberia llamar correctamente al metodo InternetConnectionChecker().hasConnection", () {

    final hasConnectionFuture = Future.value(true);

    when(mockInternetConnectionChecker.hasConnection)
        .thenAnswer((realInvocation) => hasConnectionFuture);

    final result = networkInfo.isConnected;

    verify(mockInternetConnectionChecker.hasConnection);

    expect(result, hasConnectionFuture);

  });

}