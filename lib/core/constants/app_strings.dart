/// Centralized application strings.
abstract class AppStrings {
  static const String appName = 'Memora';
  static const String appTagline = 'One portable, patient-owned medical record';

  // Splash
  static const String splashTitle = 'Memora';

  // Onboarding
  static const String onboardingTitle1 = 'Every Patient, One Complete Record';
  static const String onboardingSubtitle1 =
      'Medical history, visits and vaccine status together in one profile, ready in seconds.';

  static const String onboardingTitle2 = 'Never Miss A Vaccine Again';
  static const String onboardingSubtitle2 =
      'Smart schedules and timely reminders keep every dose on track, for every patient.';

  static const String onboardingTitle3 = 'Your Privacy Comes First';
  static const String onboardingSubtitle3 =
      'Patient data is encrypted and visible only to authorized staff.';

  static const String skip = 'skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';

  // Auth Gateway & Welcome ("have an account")
  static const String authTagline = 'Your health story, always with you.';
  static const String logIn = 'log in';
  static const String register = 'register';

  // Login Screen
  static const String welcomeBack = 'Welcome back';
  static const String signInSubtitle = 'Sign in to see your health timeline.';
  static const String nationalId = 'National Id';
  static const String nationalIdHint = ' National Id';
  static const String emailOrMobile = 'Email or Mobile Number';
  static const String emailPlaceholder = 'name@example.com';
  static const String password = 'Password';
  static const String passwordPlaceholder = 'password';
  static const String forgotPassword = 'forgot password?';
  static const String orDivider = 'or';
  static const String continueWithApple = 'continue with Apple';
  static const String continueWithFacebook = 'continue with Facebook';
  static const String continueWithGoogle = 'continue with Google';
  static const String dontHaveAccount = 'Don’t have an account?';
  static const String registerLink = 'Register';

  // Registration Screen (Figma Frames 1:1184 & 1:1650)
  static const String createYourAccount = 'Create your account';
  static const String fullName = 'Full Name';
  static const String enterFullName = 'Please enter your full name';
  static const String invalidFullName = 'Please enter your first and last name';
  static const String passwordMinLengthPlaceholder = 'at least 6 characters';
  static const String continueButton = 'continue';
  static const String haveAnAccount = 'Have an account?';
  static const String logInLink = 'Log In';
  static const String requiredFieldsNotice =
      'Complete the required fields below to continue.';
  static const String enterNationalIdNotice = 'Enter your national ID.';
  static const String confirmPasswordNotice =
      'Confirm your password to continue.';

  // Persona Screen (Figma Frame 91:2390)
  static const String personaTitle = 'How will you use Memora?';
  static const String personaSubtitle = 'Select your role to continue.';
  static const String patientRole = 'Patient';
  static const String doctorRole = 'Doctor';

  // Patient Q&A Flow (Figma Frames 1:1253, 1:1512, 1:1710, 1:1430)
  static const String qaMainTitle = 'A few quick questions';
  static const String qaMainSubtitle =
      'They help doctors act faster in an emergency or before surgery.';
  static const String whatIsYourGender = 'What is your gender?';
  static const String femaleGender = 'Female';
  static const String maleGender = 'Male';
  static const String whatIsYourAge = 'What is Your age?';
  static const String ageGuidance = 'Please enter their age in years.';
  static const String agePlaceholder = 'e.g. 28';
  static const String datePlaceholder = 'DD / MM / YYYY';
  static const String yearsUnit = 'Years';
  static const String ageInYearsLabel = 'Age in years';
  static const String ageNumberHint = 'e.g. 25';
  static const String invalidAgeError =
      'Enter your age as a positive whole number of years, such as 28.';
  static const String doYouSmoke = 'Do You Smoke?';
  static const String smokingGuidance =
      'Including cigarettes, e-cigarettes, or other forms of tobacco.';
  static const String smokeYes = 'Yes';
  static const String smokeNo = 'No';
  static const String smokeFormer = 'Former Smoker';
  static const String areYouTakingMedications =
      'Are you taking any regular medications?';
  static const String medicationsGuidance =
      'Including daily or long-term medications.';
  static const String medicationsSpecifyPlaceholder = 'If yes, please specify';
  static const String specifyPlaceholder = 'If yes, please specify';
  static const String doYouHaveChronicDiseases =
      'Do you have any chronic diseases?';
  static const String chronicDiseasesGuidance =
      'Such as diabetes, hypertension, heart disease, asthma, etc.';
  static const String areYouMarried = 'Are you married?';
  static const String preferNotToSay = 'Prefer Not To Say';
  static const String familyGeneticHistory =
      'Is there a family history of genetic diseases?';
  static const String familyGeneticHistoryGuidance =
      'Such as cancer, diabetes, heart disease, etc.';
  static const String notSure = 'Not Sure';
  static const String doYouHaveChildren = 'Do You Have Children?';
  static const String wouldYouLikeToAddChildren =
      'Would You Like To Add Your Children Now?';
  static const String addNow = 'Add Now';
  static const String maybeLater = 'Maybe Later';

  // Children Details Screen (Figma Frames 91:2714 & 91:2751)
  static const String yourChildrenDetailsTitle = "Your Children's Details";
  static const String yourChildrenDetailsSubtitle =
      "Enter your children's details below.";
  static const String childFullNameLabel = 'Full name';
  static const String childDateOfBirthLabel = 'Date of birth';
  static const String childGenderLabel = 'Gender';
  static const String stillReceivingVaccines = 'Still Receiving Vaccines?';
  static const String severeOrLongTermIllness = 'Severe Or Long-Term Illness?';
  static const String illnessNameLabel = 'Illness Name';
  static const String addAnotherChild = '+ Add Another Child';
  static const String save = 'Save';
  static const String emptyFieldsAlertTitle = 'Empty Fields';
  static const String emptyFieldsAlertMessage =
      'These fields cannot be left empty. You must either fill them in or remove that child.';

  // Choose Input Method Screen (Figma Frame 1:1587)
  static const String addPastRecordsTitle = 'Add your past records';
  static const String addPastRecordsSubtitle =
      'Choose how to bring them in. You review everything before it is saved.';
  static const String scanDocuments = 'Scan documents';
  static const String takePhoto = 'Take a photo';
  static const String uploadFile = 'Upload a file';
  static const String chooseFromGallery = 'Choose from gallery';
  static const String askClinicsToSend = 'Ask my clinics to send them';
  static const String skipForNow = 'Skip for now';
  static const String skipQuestions = 'Skip Questions';

  // Camera & Access Denied Screen (Figma Frames 91:2834 & 91:3084)
  static const String cameraAccessOffTitle = 'Camera access is off';
  static const String cameraAccessOffSupporting =
      'Memora needs camera access to scan your documents. Allow access in your phone’s Settings, then return here.';
  static const String settingsGuidance = 'Settings → Memora → Camera';
  static const String openSettings = 'Open Settings';
  static const String uploadFileInstead = 'Upload a file instead';
  static const String uploadFileGuidance =
      'You can still add a PDF, JPG or PNG without using the camera.';
  static const String cameraUnavailable = 'Camera unavailable';

  // Upload Files Screen (Figma Frames 91:3103, 91:2849, 91:3051)
  static const String uploadFileTitle = 'Upload a file';
  static const String uploadFileSubtitle =
      'PDF, JPG or PNG. You can add several.';
  static const String tapToChooseFiles = 'Tap to choose files';
  static const String fromPhoneOrCloud = 'From your phone or cloud';
  static const String selected = 'selected';
  static const String noFilesSelectedYet = 'No files selected yet';
  static const String chooseFileToGetStarted =
      'Choose a PDF, JPG or PNG from your phone or cloud to get started.';
  static const String reviewFilesBeforeSaving =
      'You’ll review your files before saving.';
  static const String confirmAndSave = 'Confirm & Save';
  static const String remove = 'Remove';
  static const String replaceFile = 'Replace file';
  static const String retryReplace = 'Retry · Replace';
  static const String noValidFilesReady = 'No valid files are ready to save.';
  static const String unsupportedFileTypeMessage =
      'Unsupported file type. Choose a PDF, JPG or PNG instead.';
  static const String corruptPdfMessage =
      'We couldn’t read this PDF. It may be corrupt. Try again or choose a new copy.';
  static const String filesNeedAttention = 'files need attention';

  // AI Data Extraction / Clinic Request Flow (Figma Frames 91:2402, 91:2436, 91:2480, 91:2512, 91:2965, 91:2997, 91:3027)
  static const String whichClinicTitle = 'Which clinic should we ask?';
  static const String whichClinicSubtitle =
      'Choose one or more clinics that have your records.';
  static const String searchByClinicName = 'Search by clinic name';
  static const String addClinicManually = '+ Add a clinic manually';
  static const String lastVisit = 'Last visit';
  static const String whatShouldTheySendTitle = 'What should they send?';
  static const String whatShouldTheySendSubtitle =
      'Pick what you want added to your record.';
  static const String everything = 'Everything';
  static const String vaccinationRecords = 'Vaccination records';
  static const String labResults = 'Lab results';
  static const String imaging = 'Imaging';
  static const String visitNotes = 'Visit notes';
  static const String prescriptions = 'Prescriptions';
  static const String dateRange = 'Date Range';
  static const String lastYear = 'Last Year';
  static const String last5Years = 'Last 5 Year';
  static const String allTime = 'All Time';
  static const String confirmYourDetailsTitle = 'Confirm your details';
  static const String confirmYourDetailsSubtitle =
      'The clinic uses these to find your records.';
  static const String dateOfBirth = 'Date of birth';
  static const String phoneUsedAtClinic = 'Phone number used at the clinic';
  static const String clinicConsentStatement =
      'I allow this clinic to share my records with this app.';
  static const String sendRequest = 'Send Request';
  static const String enterValidDateOfBirth =
      'Enter a valid date in DD / MM / YYYY format.';
  static const String giveConsentError =
      'Give consent before we can send your request.';
  static const String noClinicsFoundTitle = 'No clinics found';
  static const String clearSearch = 'Clear search';
  static const String noClinicsSelectedGuidance =
      'No clinics selected. Choose a clinic to continue.';
  static const String requestSentTitle = 'Request sent';
  static const String requestSentSubtitle =
      'We will notify you when your records arrive.';
  static const String requested = 'Requested';
  static const String sentToTheClinics = 'Sent to the clinics';
  static const String received = 'Received';
  static const String waitingForClinic = 'Waiting for the clinic';
  static const String addedToYourRecord = 'Added to your record';
  static const String weWillGetNotification = 'We will get a notification';
  static const String requestNotSentTitle = 'Request not sent';
  static const String requestNotSentSubtitle =
      'We couldn’t send your request. Check your connection and try again. Nothing has been sent to your clinics.';
  static const String yourSelectedClinics = 'Your selected clinics';
  static const String retainedDetailsGuidance =
      'Your details and consent are kept for this retry.';
  static const String backToDetails = 'Back to details';

  // National ID Authentication Section (Figma Frames 1:1899, 1:1944, 1:1957, 1:1973, 1:2030)
  static const String uploadYourIdTitle = 'upload your ID';
  static const String uploadYourIdSubtitle =
      'Upload a clear photo of the front and back of your national ID card.';
  static const String frontOfId = 'Front of ID';
  static const String backOfId = 'Back of ID';
  static const String tapToUploadPhoto = 'Tap to upload a photo';
  static const String tapToTakePhoto = 'Tap to take a photo';
  static const String tipFlatSurface = 'Place the card on a flat surface';
  static const String tipReadableText = 'Make sure all the text is readable';
  static const String tipAvoidGlare = 'Avoid glare and shadows';
  static const String verifyYourIdentityTitle = 'Verify Your Identity';
  static const String verifyYourIdentitySubtitle =
      'Now, we just need to make sure it’s really you.';
  static const String frontOfIdAdded = 'Front of ID added';
  static const String backOfIdAdded = 'Back of ID added';
  static const String replacePhoto = 'Replace photo';
  static const String bothSidesRequired =
      'Both sides are required. Add the back of your ID to continue.';

  // Action Required / Retake ID Screen (Figma Frame 1:2004)
  static const String retakeYourIdPhotoTitle = 'Retake Your ID Photo';
  static const String retakeYourIdPhotoSubtitle =
      'We couldn’t read the text on your ID photo. Identity verification needs a clearer photo before it can continue.';
  static const String actionRequired = 'Action required';
  static const String idPhotoRejectedNotice =
      'ID photo rejected: text is blurry or obscured by glare.';
  static const String tipKeepCornersVisible =
      'Keep all four corners visible and text in focus';
  static const String tipGoodLighting =
      'Use good lighting; avoid glare and shadows';
  static const String retakeIdPhotoButton = 'Retake ID Photo';
  static const String backToIdPhotos = 'Back to ID photos';

  // Selfie with ID Screen (Figma Frame 1:2030)
  static const String takeSelfieWithIdTitle = 'Take A Selfie With Your ID';
  static const String takeSelfieWithIdSubtitle =
      'Hold your ID next to your face so we can see both clearly.';
  static const String selfieWithYourId = 'Selfie With Your ID';
  static const String selfieAdded = 'Selfie with your ID added';
  static const String tipLookStraight = 'Look straight at the camera';
  static const String tipKeepIdVisible =
      'Keep your ID fully visible and readable';
  static const String tipUseGoodLighting = 'Use good lighting';
  static const String authenticate = 'Authenticate';
  static const String selfieRequired =
      'Please take or upload a selfie with your ID to continue.';

  // Uploading Photos State (Figma Frames 1:2065 & 1:2095)
  static const String uploadingYourPhotosTitle = 'Uploading Your Photos';
  static const String uploadingYourPhotosSubtitle =
      'Your photos are still transferring. Keep Memora open until the upload is complete.';
  static const String sendingPhotos = 'Sending photos';
  static const String transferred = 'Transferred';
  static const String waiting = 'Waiting';
  static const String uploadingDisclaimer =
      'Verification hasn’t started yet. Uploading is not identity approval.';
  static const String uploadingButton = 'Uploading...';

  // Photos Uploaded / Done Screen (Figma Frame 1:1957)
  static const String photosUploadedTitle = 'Photos Uploaded';
  static const String photosUploadedSubtitle =
      'We are reviewing them now. You will get a notification once the clinic confirms it is you.';
  static const String underReview = 'Under review';

  // Forgot Password Screen (Figma Frame 1:1085)
  static const String forgotPasswordTitle = 'forgot password';
  static const String forgotPasswordSubtitle =
      'We need your E-mail so we can send you the password reset code.';
  static const String sendCode = 'send code';

  // Create New Password Screen (Figma Frames 1:1006 & 1:1157)
  static const String createPasswordTitle = 'create password';
  static const String createPasswordSubtitle =
      'The password should have at least 6 characters .';
  static const String confirmPassword = 'Confirm Password';
  static const String createNewPassword = 'create new password';
  static const String passwordsDoNotMatch =
      'Passwords don’t match. Re-enter the same password.';
  static const String enterConfirmPassword = 'Please confirm your password';

  // Validation Messages
  static const String enterNationalId = 'Please enter your National ID';
  static const String invalidNationalId =
      'National ID must be exactly 14 digits';
  static const String enterEmailOrPhone =
      'Please enter your email or mobile number';
  static const String invalidEmailOrPhone =
      'Please enter a valid Gmail address or Egyptian phone number';
  static const String invalidPhoneLength =
      'Phone number must be exactly 11 digits';
  static const String invalidPhonePrefix =
      'Phone number must start with 010, 011, 012, or 015';
  static const String invalidGmailDomain =
      'Email address must end with @gmail.com';
  static const String invalidGmail = 'Please enter a valid Gmail address';
  static const String enterPassword = 'Please enter your password';
  static const String passwordLength =
      'Password must be between 6 and 10 characters';
  static const String passwordUppercase =
      'Password must include at least one uppercase letter';
  static const String passwordLowercase =
      'Password must include at least one lowercase letter';
  static const String passwordNumber =
      'Password must include at least one number';
  static const String passwordSpecialChar =
      'Password must include at least one special character';

  // Auth States & Notices (Figma Frames 1:908 & 1:954)
  static const String invalidCredentialsNotice =
      'We couldn’t sign you in. Check your details and try again.';
  static const String signingInGuidance = 'Signing you in. Please wait…';
  static const String tryAgain = 'Try Again';
  static const String logInSubmitting = 'log in...';

  // Verify Code Screen (Figma Frames 1:876, 1:1099, 1:1037, 1:1126)
  static const String verifyCodeTitle = 'Verify Code';
  static const String verifyCodeSubtitle =
      'You need to enter 5-digit code we send to your e-mail.';
  static const String verify = 'verify';
  static const String timerInitial = '00:59';
  static const String timerZero = '00:00';
  static const String didntReceiveCode = 'Didn’t receive the code?';
  static const String resend = 'Resend';
  static const String codeDoesNotMatch =
      'The code doesn’t match. Check all five digits and try again.';
  static const String codeExpiresGuidance = 'Code expires in minutes : seconds';
  static const String codeExpiredMessage =
      'This code has expired. Resend to get a new code.';
  static const String codeExpiredGuidance = 'Code expired · Request a new code';
  static const String newCodeSentNotice =
      'A new code has been sent to your e-mail.';
  static const String enterNewCodeGuidance = 'Enter the new five-digit code.';
  static const String resendCooldownGuidance =
      'You can resend when the countdown ends.';

  // Done / Verified Screen (Figma Frame 1:897)
  static const String verifiedTitle = 'Verified !';
  static const String verifiedSubtitle =
      'Your account has been verified. You’re all set to continue.';
  static const String done = 'Done';

  // Home Screen, Loading & Offline States (Figma Frames 1:2868, 1:2238, 1:2194)
  static const String homeHelloPrefix = 'Hello, ';
  static const String defaultUserName = 'Noah';
  static const String defaultLocation = 'Mansoura, Dakahlia, Egypt';
  static const String finishHealthQuestionsPrompt = 'Finish your health questions';
  static const String finishQuestionsEstimate = 'Takes 1 min';
  static const String yourHealthDiary = 'Your Health Diary';
  static const String healthDiarySubtitle =
      'Log your daily health updates to help your doctors understand your condition better';
  static const String addNew = 'Add New';
  static const String lastUpdatedYesterday = 'Last updated Yesterday';
  static const String lastUpdatedPrefix = 'Last updated ';
  static const String seeAll = 'See all';
  static const String lastVisitedDoctors = 'Last Visited Doctors';
  static const String onlineDoctors = 'Online Doctors';
  static const String doctorsNearYou = 'Doctors Near You';
  static const String recommendedDoctors = 'Recommended Doctors';
  static const String viewProfile = 'View Profile';
  static const String casesNeedYourHelp = 'Cases Need Your Help';
  static const String donateNow = 'Donate Now';
  static const String seeMore = '...See More';
  static const String seeLess = ' See Less';
  static const String kmAwaySuffix = 'km away';
  static const String yrsExperienceSuffix = 'yrs experience';

  // Bottom Navigation Items
  static const String navHome = 'Home';
  static const String navDoctors = 'Doctors';
  static const String navChat = 'Chat';
  static const String navDonation = 'Donation';
  static const String navProfile = 'Profile';

  // Home Offline State (Figma Frame 1:2194)
  static const String offlineHealthDiaryMessage =
      'We couldn’t load your diary. Reconnect to see your health updates.';
  static const String addNewUnavailableOffline = 'Add New · Unavailable offline';
  static const String unableToLoadHomeTitle = 'Unable To Load Home';
  static const String unableToLoadHomeSubtitle =
      'You appear to be offline. Connect to Wi-Fi or mobile data, then try again.';
  static const String offlineFooterNotice =
      'Records and doctor recommendations aren’t available until your connection is restored.';

  // Doctor Details Screen (Figma Frame 1:2124)
  static const String doctorProfile = 'Doctor Profile';
  static const String about = 'About';
  static const String onlineAvailability = 'Online Availability';
  static const String availableNow = 'Available now';
  static const String clinicAddress = 'Clinic Address';
  static const String available = 'Available';
  static const String unavailable = 'Unavailable';
  static const String callNow = 'Call Now';

  // Find a Doctor Screen (Figma Frame 1:2572)
  static const String findDoctor = 'Find a doctor';

  // Chat Feature (Figma Frames 1:2673 & 1:2618)
  static const String chats = 'Chats';
  static const String typing = 'Typing...';
  static const String typeAMessage = 'Type a message...';
  static const String online = 'Online';
  static const String offline = 'Offline';

  // Donation Screen (Figma Frame 1:2784)
  static const String donation = 'Donation';
  static const String savedToBookmarks = 'Saved to bookmarks';
  static const String removedFromBookmarks = 'Removed from bookmarks';

  // Profile & Patient QR (Figma Frames 1:2314 & 1:2289)
  static const String profile = 'Profile';
  static const String defaultProfileUserName = 'Noah Hassan';
  static const String editProfile = 'Edit Profile';
  static const String medicalHistory = 'Medical History';
  static const String accountInformation = 'Account Information';
  static const String changePassword = 'Change Password';
  static const String deleteAccount = 'Delete Account';
  static const String notifications = 'Notifications';
  static const String language = 'Language';
  static const String darkMode = 'Dark Mode';
  static const String locationSettings = 'Location Settings';
  static const String privacySettings = 'Privacy Settings';
  static const String contactUs = 'Contact Us';
  static const String faqs = 'FAQs';
  static const String reportAProblem = 'Report a Problem';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsAndConditions = 'Terms & Conditions';
  static const String aboutUs = 'About Us';
  static const String appVersion = 'App Version';
  static const String defaultAppVersion = '1.0.0';
  static const String logOut = 'log out';
  static const String previewAsDoctor = 'Preview as doctor';
  static const String previewAsDoctorSubtitle =
      'A limited, read-only view of your record';
  static const String patientQrNotice =
      'For doctors who use the app. They scan it once and your shared record is linked to their account.';
  static const String patientQr = 'Patient QR';

  // Patient Medical Record (Figma Frames 1:2797 & 1:2835)
  static const String patientMedicalRecord = 'Patient Medical Record';
  static const String callAction = 'Call';
  static const String messageAction = 'Message';
  static const String newVisitAction = 'New visit';
  static const String addAction = 'Add';
  static const String viewReportAction = 'View report';
  static const String latestVitals = 'Latest Vitals';
  static const String allergiesTitle = 'Allergies';
  static const String conditionsAndDiagnoses = 'Conditions & Diagnoses';
  static const String currentMedications = 'Current Medications';
  static const String labResultsTitle = 'Lab Results';
  static const String imagingAndStudies = 'Imaging & Studies';
  static const String surgicalHistory = 'Surgical History';
  static const String familyAndHereditaryHistory = 'Family & Hereditary History';
  static const String visitsAndHospitalizations = 'Visits & Hospitalizations';
  static const String immunizationsTitle = 'Immunizations';
  static const String lifestyleTitle = 'Lifestyle';
  static const String contactsAndInsurance = 'Contacts & Insurance';
  static const String doctorNotesTitle = 'Doctor Notes';
}
