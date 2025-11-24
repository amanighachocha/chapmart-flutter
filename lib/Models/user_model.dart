import 'package:json_annotation/json_annotation.dart';

part 'userModel.g.dart';

@JsonSerializable()
class User{
   final int id;

   @JsonKey(name: 'first_name')
   final String firstName;

   @JsonKey(name: 'last_name')
   final String lastName;

   final String? title;
   final String? email;
   final String? username;

   @JsonKey(name: 'is_active')
   final String? isActive;

   @JsonKey(name: 'is_confirmed')
   final String? isConfirmed;

   @JsonKey(name: 'is_phone_verified')
   final String? isPhoneVerified;

   final String? phone;
   final String? gender;

   @JsonKey(name: 'birth_date', includeIfNull: false)
   final String? birthDate;

   final String? image;
   final String? extension;

   @JsonKey(name: 'mime_type')
   final String? mimeType;

   final String? size;

   @JsonKey(name: 'country_id')
   final String? countryId;

   @JsonKey(name: 'account_balance')
   final String? accountBalance;

   @JsonKey(name: 'max_loan_amount')
   final String? maxLoanAmount;

   final String? currency;

   @JsonKey(name: 'allow_connections')
   final String? allowConnections;

   @JsonKey(name: 'allow_favourites_discovery')
   final String? allowFavouritesDiscovery;

   @JsonKey(name: 'allow_favourite_stores_discovery')
   final String? allowFavouriteStoresDiscovery;

   @JsonKey(name: 'allow_stories_discovery')
   final String? allowStoriesDiscovery;

   @JsonKey(name: 'invite_code')
   final String? inviteCode;

   @JsonKey(name: 'referal_code', includeIfNull: false)
   final String? referalCode;

   @JsonKey(name: 'is_subscribed')
   final String? isSubscribed;

   @JsonKey(name: 'password_must_update')
   final String? passwordMustUpdate;

   final String? otp;

   @JsonKey(name: 'is_2fa_enabled')
   final String? is2faEnabled;

   @JsonKey(name: 'is_otp_exhausted')
   final String? isOtpExhausted;

   @JsonKey(name: 'is_otp_verified')
   final String? isOtpVerified;

   final String? provider;

   @JsonKey(name: 'provider_id')
   final String? providerId;

   @JsonKey(name: 'provider_token')
   final String? providerToken;

   @JsonKey(name: 'provider_refresh_token', includeIfNull: false)
   final String? providerRefreshToken;

   @JsonKey(name: 'provider_image')
   final String? providerImage;

   final String? language;

   @JsonKey(name: 'created_at')
   final String? createdAt;

   @JsonKey(name: 'updated_at')
   final String? updatedAt;

   User({
      required this.id,
      required this.firstName,
      required this.lastName,
      this.title,
      this.email,
      this.username,
      this.isActive,
      this.isConfirmed,
      this.isPhoneVerified,
      this.phone,
      this.gender,
      this.birthDate,
      this.image,
      this.extension,
      this.mimeType,
      this.size,
      this.countryId,
      this.accountBalance,
      this.maxLoanAmount,
      this.currency,
      this.allowConnections,
      this.allowFavouritesDiscovery,
      this.allowFavouriteStoresDiscovery,
      this.allowStoriesDiscovery,
      this.inviteCode,
      this.referalCode,
      this.isSubscribed,
      this.passwordMustUpdate,
      this.otp,
      this.is2faEnabled,
      this.isOtpExhausted,
      this.isOtpVerified,
      this.provider,
      this.providerId,
      this.providerToken,
      this.providerRefreshToken,
      this.providerImage,
      this.language,
      this.createdAt,
      this.updatedAt,
   });

   factory User.fromJson(Map<String, dynamic> json) =>
       _$UserFromJson(json);

   Map<String, dynamic> toJson() => _$UserToJson(this);
}