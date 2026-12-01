import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memora/core/router/app_routes.dart';
import 'package:memora/features/auth/presentation/forgot_password/views/forgot_password_view.dart';
import 'package:memora/features/auth/presentation/forgot_password/views/new_password_view.dart';
import 'package:memora/features/auth/presentation/gateway/views/auth_gateway_view.dart';
import 'package:memora/features/records/domain/models/uploaded_file_item.dart';
import 'package:memora/features/records/presentation/camera/views/camera_access_denied_view.dart';
import 'package:memora/features/records/presentation/camera/views/camera_capture_view.dart';
import 'package:memora/features/records/presentation/input_method/views/choose_input_method_view.dart';
import 'package:memora/features/records/presentation/upload_file/views/upload_files_view.dart';
import 'package:memora/features/records/presentation/ai_data_extraction/views/ai_data_extraction_view.dart';
import 'package:memora/features/auth/presentation/identity/views/authenticate_id_view.dart';
import 'package:memora/features/auth/presentation/identity/views/id_photo_action_required_view.dart';
import 'package:memora/features/auth/presentation/identity/views/identity_photos_uploaded_done_view.dart';
import 'package:memora/features/auth/presentation/identity/views/take_selfie_with_id_view.dart';
import 'package:memora/features/auth/presentation/identity/views/uploading_photos_view.dart';
import 'package:memora/features/auth/presentation/identity/views/verify_identity_step_view.dart';
import 'package:memora/features/auth/presentation/login/views/login_view.dart';
import 'package:memora/features/auth/presentation/patient_qa/views/children_details_view.dart';
import 'package:memora/features/auth/presentation/patient_qa/views/patient_qa_view.dart';
import 'package:memora/features/auth/presentation/persona/views/persona_view.dart';
import 'package:memora/features/auth/presentation/register/views/register_view.dart';
import 'package:memora/features/auth/presentation/shared/views/auth_done_view.dart';
import 'package:memora/features/auth/presentation/verification/views/verify_code_view.dart';
import 'package:memora/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:memora/features/splash/presentation/views/splash_view.dart';
import 'package:memora/features/home/presentation/views/home_loading_view.dart';
import 'package:memora/features/home/presentation/views/home_offline_view.dart';
import 'package:memora/features/doctor_details/domain/models/doctor_details_model.dart';
import 'package:memora/features/doctor_details/presentation/views/doctor_details_view.dart';
import 'package:memora/features/chat/domain/models/chat_conversation_model.dart';
import 'package:memora/features/chat/presentation/views/chat_detail_view.dart';
import 'package:memora/features/medical_record/presentation/views/patient_medical_record_view.dart';
import 'package:memora/features/profile/presentation/views/patient_qr_view.dart';
import 'package:memora/main_screen.dart';

/// Top-level GoRouter instance configuration.
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const OnboardingView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: AppRoutes.authGateway,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const AuthGatewayView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordView(),
      ),
      GoRoute(
        path: AppRoutes.newPassword,
        builder: (context, state) => const NewPasswordView(),
      ),
      GoRoute(
        path: AppRoutes.verifyCode,
        builder: (context, state) {
          final fromForgot = state.uri.queryParameters['from'] == 'forgot';
          return VerifyCodeView(
            onVerified: fromForgot
                ? () => context.push(AppRoutes.newPassword)
                : null,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.authDone,
        builder: (context, state) => const AuthDoneView(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterView(),
      ),
      GoRoute(
        path: AppRoutes.persona,
        builder: (context, state) => const PersonaView(),
      ),
      GoRoute(
        path: AppRoutes.patientQa,
        builder: (context, state) => const PatientQaView(),
      ),
      GoRoute(
        path: AppRoutes.childrenDetails,
        builder: (context, state) => const ChildrenDetailsView(),
      ),
      GoRoute(
        path: AppRoutes.chooseInputMethod,
        builder: (context, state) => const ChooseInputMethodView(),
      ),
      GoRoute(
        path: AppRoutes.cameraCapture,
        builder: (context, state) => const CameraCaptureView(),
      ),
      GoRoute(
        path: AppRoutes.scanDocuments,
        builder: (context, state) => const CameraCaptureView(),
      ),
      GoRoute(
        path: AppRoutes.cameraPermissionDenied,
        builder: (context, state) => const CameraAccessDeniedView(),
      ),
      GoRoute(
        path: AppRoutes.uploadFile,
        builder: (context, state) {
          final initialFiles = state.extra as List<UploadedFileItem>?;
          return UploadFilesView(initialFiles: initialFiles);
        },
      ),
      GoRoute(
        path: AppRoutes.aiDataExtraction,
        builder: (context, state) => const AiDataExtractionView(),
      ),
      GoRoute(
        path: AppRoutes.authenticateId,
        builder: (context, state) => const AuthenticateIdView(),
      ),
      GoRoute(
        path: AppRoutes.verifyIdentityStep,
        builder: (context, state) => const VerifyIdentityStepView(),
      ),
      GoRoute(
        path: AppRoutes.idPhotoActionRequired,
        builder: (context, state) {
          final message = state.extra as String?;
          return IdPhotoActionRequiredView(customRejectionMessage: message);
        },
      ),
      GoRoute(
        path: AppRoutes.takeSelfieWithId,
        builder: (context, state) => const TakeSelfieWithIdView(),
      ),
      GoRoute(
        path: AppRoutes.uploadingPhotos,
        builder: (context, state) => const UploadingPhotosView(),
      ),
      GoRoute(
        path: AppRoutes.identityPhotosUploadedDone,
        builder: (context, state) => const IdentityPhotosUploadedDoneView(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const MainScreen(initialIndex: 0),
      ),
      GoRoute(
        path: AppRoutes.findDoctor,
        builder: (context, state) => const MainScreen(initialIndex: 1),
      ),
      GoRoute(
        path: AppRoutes.chats,
        builder: (context, state) => const MainScreen(initialIndex: 2),
      ),
      GoRoute(
        path: AppRoutes.chatDetail,
        builder: (context, state) {
          final conversation = state.extra as ChatConversation?;
          return ChatDetailView(conversation: conversation);
        },
      ),
      GoRoute(
        path: AppRoutes.donation,
        builder: (context, state) => const MainScreen(initialIndex: 3),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const MainScreen(initialIndex: 4),
      ),
      GoRoute(
        path: AppRoutes.patientQr,
        builder: (context, state) => const PatientQrView(),
      ),
      GoRoute(
        path: AppRoutes.patientMedicalRecord,
        builder: (context, state) => const PatientMedicalRecordView(),
      ),
      GoRoute(
        path: AppRoutes.doctorMedicalRecordPreview,
        builder: (context, state) =>
            const PatientMedicalRecordView(isDoctorView: true),
      ),
      GoRoute(
        path: AppRoutes.main,
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeLoading,
        builder: (context, state) => const HomeLoadingView(),
      ),
      GoRoute(
        path: AppRoutes.homeOffline,
        builder: (context, state) => const HomeOfflineView(),
      ),
      GoRoute(
        path: AppRoutes.doctorDetails,
        builder: (context, state) {
          final doctor = state.extra as DoctorDetailsModel?;
          return DoctorDetailsView(doctor: doctor);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.uri.toString()}'),
      ),
    ),
  );
}
