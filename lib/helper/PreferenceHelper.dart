import 'package:ssps_gallery/utils/PrefUtils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceHelper {
  static Future<SharedPreferences> get _instance async => _prefsInstance ??= await SharedPreferences.getInstance();
  static SharedPreferences? _prefsInstance;

  // call this method from iniState() function of mainApp().
  static Future<SharedPreferences?> init() async {
    _prefsInstance = await _instance;
    return _prefsInstance;
  }

  void prefClear() {
    _prefsInstance!.clear();
  }

  void saveIsIntroVisited(bool isIntroVisited) {
    _prefsInstance!.setBool(PrefUtils.IS_INTRO_VISITED, isIntroVisited);
  }

  bool getIsIntroVisited() {
    return _prefsInstance!.getBool(PrefUtils.IS_INTRO_VISITED) ?? false;
  }

  void saveIsMobileVerified(bool isGoogleSignedIn) {
    _prefsInstance!.setBool(PrefUtils.isGoogleSignedIn, isGoogleSignedIn);
  }

  bool getIsMobileVerified() {
    return _prefsInstance!.getBool(PrefUtils.isGoogleSignedIn) ?? false;
  }

  void saveAuthToken(String authToken) {
    _prefsInstance!.setString(PrefUtils.uniqueId, authToken);
  }

  bool getIsSelfieUploaded() {
    print(_prefsInstance!.getBool(PrefUtils.isSelfieUploaded));
    return _prefsInstance!.getBool(PrefUtils.isSelfieUploaded) ?? false;

  }

  void saveIsSelfieUploaded(bool isSelfieUploaded) {
    _prefsInstance!.setBool(PrefUtils.isSelfieUploaded, isSelfieUploaded);
  }

  // to check do have to refresh fav page or not
  bool getIsRefreshFavPage() {
    return _prefsInstance!.getBool(PrefUtils.favPageRefresh) ?? false;
  }

  void saveIsRefreshFavPage(bool eventId) {
    _prefsInstance!.setBool(PrefUtils.favPageRefresh, eventId);
  }

  // to check do have to refresh Home page or not
  bool getIsRefreshHomePage() {
    return _prefsInstance!.getBool(PrefUtils.homePageRefresh) ?? false;
  }

  void saveIsRefreshHomePage(bool eventId) {
    _prefsInstance!.setBool(PrefUtils.homePageRefresh, eventId);
  }

  bool getIsRefreshAlbumPage() {
    return _prefsInstance!.getBool(PrefUtils.favPageRefresh) ?? false;
  }

  void saveIsRefreshAlbumPage(bool eventId) {
    _prefsInstance!.setBool(PrefUtils.favPageRefresh, eventId);
  }

  String getAuthToken() {
    return _prefsInstance!.getString(PrefUtils.uniqueId) ?? "";
  }

  void saveEventId(String eventId) {
    _prefsInstance!.setString(PrefUtils.eventId, eventId);
  }

  String getEventId() {
    return _prefsInstance!.getString(PrefUtils.eventId) ?? "";
  }

  void saveMobileNumber(String userName) {
    _prefsInstance!.setString(PrefUtils.userName, userName);
  }

  String getMobileNumber() {
    return _prefsInstance!.getString(PrefUtils.userName) ?? "";
  }

  void saveIsUserNew(bool isLoggedIn) {
    _prefsInstance!.setBool(PrefUtils.IS_USERNEW, isLoggedIn);
  }

  bool getIsUserNew() {
    return _prefsInstance!.getBool(PrefUtils.IS_USERNEW) ?? true;
  }

  void saveIsFingerPrintAvailable(bool isLoggedIn) {
    _prefsInstance!.setBool(PrefUtils.IS_PINGERPRINT_AVAILABLE, isLoggedIn);
  }

  bool getIsFingerPrintAvailable() {
    return _prefsInstance!.getBool(PrefUtils.IS_PINGERPRINT_AVAILABLE) ?? false;
  }

  void saveFirebaseToken(String token) {
    _prefsInstance!.setString(PrefUtils.FB_TOKEN, token);
  }

  String getFirebaseToken() {
    return _prefsInstance!.getString(PrefUtils.FB_TOKEN) ?? "";
  }

  void savePinKey(final String pinkey) {
    _prefsInstance!.setString(PrefUtils.KEY_PIN_IDENTIFIER, pinkey);
  }

  String GetPinKey() {
    return _prefsInstance!.getString(PrefUtils.KEY_PIN_IDENTIFIER) ?? "";
  }

  void saveChangePinKey(final String pinkey) {
    _prefsInstance!.setString(PrefUtils.KEY_PIN_CHANGE, pinkey);
  }

  String getChangePinKey() {
    return _prefsInstance!.getString(PrefUtils.KEY_PIN_CHANGE) ?? "";
  }

  void removePinChange() {
    _prefsInstance!.remove(PrefUtils.KEY_PIN_CHANGE);
  }

  void saveSecurityLockType(int type) {
    _prefsInstance!.setInt(PrefUtils.APP_Security_Lock, type);
  }

  int getSecurityLockType() {
    return _prefsInstance!.getInt(PrefUtils.APP_Security_Lock) ?? 0;
  }

  void saveSelectedCurrency(String type) {
    _prefsInstance!.setString(PrefUtils.SELECT_CURRENCY, type);
  }

  String getSelectedCurrency() {
    return _prefsInstance!.getString(PrefUtils.SELECT_CURRENCY) ?? "euro";
  }

  void savePatternLockList(List<int> type) {
    List<String> stringsList;
    if (type != []) {
      stringsList = type.map((i) => i.toString()).toList();
    } else {
      stringsList = [];
    }
    _prefsInstance!.setStringList(PrefUtils.Pattern_Lock, stringsList);
  }

  List<int> getPatternLockType() {
    List<int> mOriginaList = [];
    if (_prefsInstance!.getStringList(PrefUtils.Pattern_Lock) == null) {
      mOriginaList = [];
    } else {
      mOriginaList = _prefsInstance!.getStringList(PrefUtils.Pattern_Lock)!.map((i) => int.parse(i)).toList();
    }
    return mOriginaList;
  }

  /*UserData getUserData() {
    final parsed = json.decode(_prefsInstance!.getString(PrefUtils.USER_DATA) ?? "{}");
    return UserData.fromJson(parsed);
  }

  void saveUserData(UserData userData) {
    _prefsInstance!.setString(PrefUtils.USER_DATA, json.encode(userData));
  }*/

  void saveIsUserLoggedIn(bool isLoggedIn) {
    _prefsInstance!.setBool(PrefUtils.IS_LOGGED_IN, isLoggedIn);
  }

  bool getIsUserLoggedIn() {
    return _prefsInstance!.getBool(PrefUtils.IS_LOGGED_IN) ?? false;
  }

  bool getIsUserLogFirst() {
    return _prefsInstance!.getBool(PrefUtils.IS_FIRST) ?? false;
  }

  void saveIsUserLogFirst(bool isLoggedIn) {
    _prefsInstance!.setBool(PrefUtils.IS_FIRST, isLoggedIn);
  }

  void saveSelectedCurrencyPrefix(String currency) {
    _prefsInstance!.setString(PrefUtils.SP_PREFIX, currency);
  }

  String getSelectedCurrencyPrefix() {
    return _prefsInstance!.getString(PrefUtils.SP_PREFIX) ?? "EURO";
  }

  void saveSelectedCurrencyPrice(String currency) {
    _prefsInstance!.setString(PrefUtils.SELECT_CURRENCY_PRICE, currency);
  }

  String getSelectedCurrencyPrice() {
    return _prefsInstance!.getString(PrefUtils.SELECT_CURRENCY_PRICE) ?? "0";
  }

  void saveAppResponse(String appResponse)  {
    print(appResponse);
    _prefsInstance!.setString('app_response', appResponse);
  }

  // Get appResponse
  String? getAppResponse() {
    return _prefsInstance!.getString('app_response');
  }

  void saveBalance(String token) {
    _prefsInstance!.setString(PrefUtils.BALANCE, token);
  }

  String getBalance() {
    return _prefsInstance!.getString(PrefUtils.BALANCE) ?? "0";
  }

  void clearAllData() {
    _prefsInstance!.clear();
  }

  void clearOnlySession() {
    _prefsInstance!.remove(PrefUtils.USER_DATA);
    _prefsInstance!.remove(PrefUtils.IS_LOGGED_IN);
    _prefsInstance!.remove(PrefUtils.IS_FIRST);
    _prefsInstance!.remove(PrefUtils.IS_USERNEW);
    _prefsInstance!.remove(PrefUtils.USER_BALANCE);
    _prefsInstance!.remove(PrefUtils.FB_TOKEN);
    _prefsInstance!.remove(PrefUtils.PASSWORD);
    _prefsInstance!.remove(PrefUtils.COIN_ID);
    _prefsInstance!.remove(PrefUtils.BALANCE);
    _prefsInstance!.remove(PrefUtils.KEY_PIN_CHANGE);
    _prefsInstance!.remove(PrefUtils.KEY_PIN_IDENTIFIER);
    _prefsInstance!.remove(PrefUtils.SP_PREFIX);
    _prefsInstance!.remove(PrefUtils.SELECT_CURRENCY);
    _prefsInstance!.remove(PrefUtils.Private_Key);
    _prefsInstance!.remove(PrefUtils.SELECT_CURRENCY_PRICE);
    _prefsInstance!.remove(PrefUtils.Pattern_Lock);
    _prefsInstance!.remove(PrefUtils.APP_Security_Lock);
    _prefsInstance!.remove(PrefUtils.IS_RESTORE_WALLET);
    _prefsInstance!.remove(PrefUtils.IS_AUTO_LOGOUT);
    _prefsInstance!.remove(PrefUtils.SP_CURRENT_PIN);
    _prefsInstance!.remove(PrefUtils.APP_Security_Lock);
    PreferenceHelper().clearAllData();
    PreferenceHelper().saveIsUserLoggedIn(false);
    PreferenceHelper().saveIsUserLogFirst(false);
    PreferenceHelper().saveIsUserNew(true);
  }
}
