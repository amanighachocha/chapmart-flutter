// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num).toInt(),
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      title: json['title'] as String?,
      email: json['email'] as String?,
      username: json['username'] as String?,
      isActive: json['is_active'] as String?,
      isConfirmed: json['is_confirmed'] as String?,
      isPhoneVerified: json['is_phone_verified'] as String?,
      phone: json['phone'] as String?,
      gender: json['gender'] as String?,
      birthDate: json['birth_date'] as String?,
      image: json['image'] as String?,
      extension: json['extension'] as String?,
      mimeType: json['mime_type'] as String?,
      size: json['size'] as String?,
      countryId: json['country_id'] as String?,
      accountBalance: json['account_balance'] as String?,
      maxLoanAmount: json['max_loan_amount'] as String?,
      currency: json['currency'] as String?,
      allowConnections: json['allow_connections'] as String?,
      allowFavouritesDiscovery: json['allow_favourites_discovery'] as String?,
      allowFavouriteStoresDiscovery:
          json['allow_favourite_stores_discovery'] as String?,
      allowStoriesDiscovery: json['allow_stories_discovery'] as String?,
      inviteCode: json['invite_code'] as String?,
      referalCode: json['referal_code'] as String?,
      isSubscribed: json['is_subscribed'] as String?,
      passwordMustUpdate: json['password_must_update'] as String?,
      otp: json['otp'] as String?,
      is2faEnabled: json['is_2fa_enabled'] as String?,
      isOtpExhausted: json['is_otp_exhausted'] as String?,
      isOtpVerified: json['is_otp_verified'] as String?,
      provider: json['provider'] as String?,
      providerId: json['provider_id'] as String?,
      providerToken: json['provider_token'] as String?,
      providerRefreshToken: json['provider_refresh_token'] as String?,
      providerImage: json['provider_image'] as String?,
      language: json['language'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$UserToJson(User instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'first_name': instance.firstName,
    'last_name': instance.lastName,
    'title': instance.title,
    'email': instance.email,
    'username': instance.username,
    'is_active': instance.isActive,
    'is_confirmed': instance.isConfirmed,
    'is_phone_verified': instance.isPhoneVerified,
    'phone': instance.phone,
    'gender': instance.gender,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('birth_date', instance.birthDate);
  val['image'] = instance.image;
  val['extension'] = instance.extension;
  val['mime_type'] = instance.mimeType;
  val['size'] = instance.size;
  val['country_id'] = instance.countryId;
  val['account_balance'] = instance.accountBalance;
  val['max_loan_amount'] = instance.maxLoanAmount;
  val['currency'] = instance.currency;
  val['allow_connections'] = instance.allowConnections;
  val['allow_favourites_discovery'] = instance.allowFavouritesDiscovery;
  val['allow_favourite_stores_discovery'] =
      instance.allowFavouriteStoresDiscovery;
  val['allow_stories_discovery'] = instance.allowStoriesDiscovery;
  val['invite_code'] = instance.inviteCode;
  writeNotNull('referal_code', instance.referalCode);
  val['is_subscribed'] = instance.isSubscribed;
  val['password_must_update'] = instance.passwordMustUpdate;
  val['otp'] = instance.otp;
  val['is_2fa_enabled'] = instance.is2faEnabled;
  val['is_otp_exhausted'] = instance.isOtpExhausted;
  val['is_otp_verified'] = instance.isOtpVerified;
  val['provider'] = instance.provider;
  val['provider_id'] = instance.providerId;
  val['provider_token'] = instance.providerToken;
  writeNotNull('provider_refresh_token', instance.providerRefreshToken);
  val['provider_image'] = instance.providerImage;
  val['language'] = instance.language;
  val['created_at'] = instance.createdAt;
  val['updated_at'] = instance.updatedAt;
  return val;
}
