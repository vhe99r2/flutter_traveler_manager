import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/config/router/app_router.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/services/media/media_service.dart';
import 'package:tmo_institution/core/services/permission/permission_handler_permission_service.dart';
import 'package:tmo_institution/core/services/permission/permission_service.dart';
import 'package:tmo_institution/core/services/user_session_service.dart';
import 'package:tmo_institution/core/theme/bloc/theme_bloc.dart';
import 'package:tmo_institution/features/Activity/data/data_sources/remote/activity_history_remote_data_source.dart';
import 'package:tmo_institution/features/Activity/domain/repositories/activity_history_repository.dart';
import 'package:tmo_institution/features/Activity/domain/use_cases/get_activity_history_details_usecase.dart';
import 'package:tmo_institution/features/Activity/domain/use_cases/get_activity_usecase.dart';
import 'package:tmo_institution/features/Activity/presentation/bloc/activity_bloc.dart';
import 'package:tmo_institution/features/Email_verification/data/data_sources/remote/email_verify_remote_data_source.dart';
import 'package:tmo_institution/features/Email_verification/data/repositories/email_verify_repository_impl.dart';
import 'package:tmo_institution/features/Email_verification/domain/repositories/email_verify_repository.dart';
import 'package:tmo_institution/features/Email_verification/domain/use_cases/email_verify_use_case.dart';
import 'package:tmo_institution/features/Email_verification/domain/use_cases/resend_email_verify_use_case.dart';
import 'package:tmo_institution/features/Email_verification/presentation/bloc/email_verification_bloc.dart';
import 'package:tmo_institution/features/analytics/presentation/bloc/analytics_bloc.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/upload_three_d_usecases.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/data/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_3D_detail/presentation/bloc/collection_three_dimension_detail_bloc.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/data_sources/remote/collection_acquisition_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/repositories/collection_acquisition_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/repositories/collection_acquisition_repository.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/delete_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/get_collection_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/update_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/presentation/bloc/collection_acquisition_bloc.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/data/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/get_collection_detail_create_new_item_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/presentation/bloc/collection_create_new_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/domain/usecases/check_plan_access_usecase.dart';
import 'package:tmo_institution/features/collection/collection_item_number/presentation/bloc/collection_item_number_bloc.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/data_sources/remote/collection_movement_history_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/repositories/collection_move_this_item_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/repositories/collection_move_this_item_repository.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_source_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/delete_collection_move_this_item_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_item_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/update_collection_move_this_item_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/presentation/bloc/collection_move_this_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/data_sources/remote/collection_movement_history_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/repositories/collection_movement_history_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/repositories/collection_movement_history_repository.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/create_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/delete_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/get_collection_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/update_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/presentation/bloc/collection_movement_history_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/data_sources/remote/source_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/repositories/source_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/create_source_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/get_source_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/delete_source_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/update_source_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/presentation/bloc/source_bloc.dart';
import 'package:tmo_institution/features/collection/collection_3D/data/repositories/repositories.dart';

import 'package:tmo_institution/features/collection/collection_3D/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_3D/presentation/bloc/collection_three_dimension_bloc.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/delete_attachment_usercases.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/update_attachment_usecases.dart';
import 'package:tmo_institution/features/collection/collection_attachment/presentation/bloc/collection_attachment_bloc.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/data_sources/remote/collection_barcode_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/repositories/collection_barcode_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/repositories/collection_barcode_repository.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/use_cases/create_collection_barcode_usecase.dart';
import 'package:tmo_institution/features/collection/collection_barcode/domain/use_cases/get_collection_barcode_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_barcode/presentation/bloc/collection_barcode_bloc.dart';
import 'package:tmo_institution/features/collection/collection_category/data/data_sources/remote/collection_category_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/repositories/collection_category_repository.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/create_collection_category__usecase.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/delete_category_usecase.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/get_collection_category_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/update_category_usecase.dart';
import 'package:tmo_institution/features/collection/collection_category/presentation/bloc/collection_category_bloc.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/data_sources/remote/collection_condition_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/repositories/collection_condition_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/repositories/collection_condition_repository.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/create_collection_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/delete_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/get_collection_condition_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/update_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_condition/presentation/bloc/collection_condition_bloc.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/data/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/usecases/get_task_photo_status_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/presentation/bloc/collection_create_three_dimension_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item/data/data_sources/remote/collection_item_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_item/domain/repositories/collection_item_repository.dart';
import 'package:tmo_institution/features/collection/collection_item/domain/usecases/delete_collection_list_item_usecase.dart';
import 'package:tmo_institution/features/collection/collection_item/presentation/bloc/collection_item_bloc.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/data_sources/remote/collection_item_type_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/repositories/collection_item_type_repository.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/use_cases/create_collection_item_type_usecase.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/use_cases/get_collection_item_type_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_item_type/presentation/bloc/collection_item_type_bloc.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/delete_source_usecase.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/update_source_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/collection_media/data/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_media/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_media/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_media/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_media/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_media/presentation/bloc/collection_media_bloc.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/data/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_media_detail/presentation/bloc/collection_media_detail_bloc.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/data_sources/remote/collection_owner_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/repositories/collection_owner_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/repositories/collection_owner_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/create_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/delete_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/update_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/presentation/bloc/collection_owner_bloc.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/data_sources/remote/collection_parent_set_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/repositories/collection_parent_set_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/repositories/collection_parent_set_repository.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/use_cases/create_collection_parent_set_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/use_cases/get_collection_parent_set_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/presentation/bloc/collection_parent_set_bloc.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/delete_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/update_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_view/data/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_set_of_items.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/get_collection_detail_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/collection_view_bloc.dart';
import 'package:tmo_institution/features/collection/collection_view/presentation/bloc/individual_collection_view_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/repositories/source_contact_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/get_source_contact_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/data_sources/remote/source_contact_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/repositories/source_contact_repository_impl.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/delete_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/update_source_contact_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/presentation/bloc/source_contact_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/data_sources/remote/source_contact_entity_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/repositories/source_contact_entity_repository_impl.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/repositories/source_contact_entity_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/delete_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/get_source_contact_entity_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/update_source_contact_entity_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/presentation/bloc/source_contact_entity_bloc.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/data_sources/remote/source_entity_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/repositories/source_entity_repository_impl.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/repositories/source_entity_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/delete_source_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/update_source_entity_usecase%20copy.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/presentation/bloc/source_entity_bloc.dart';
import 'package:tmo_institution/features/dashboard/data/data_sources/local/user_local_data_source.dart';
import 'package:tmo_institution/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:tmo_institution/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:tmo_institution/features/dashboard/domain/use_cases/get_cached_clear_usecase.dart';
import 'package:tmo_institution/features/dashboard/domain/use_cases/get_cached_user_usecase.dart';
import 'package:tmo_institution/features/dashboard/presentation/bloc/bottom_navigation_bloc.dart';
import 'package:tmo_institution/features/direction/data/repositories/direction_repository_impl.dart';
import 'package:tmo_institution/features/direction/domain/use_cases/get_steps_use_case.dart';
import 'package:tmo_institution/features/direction/presentation/bloc/direction_screen_bloc.dart';
import 'package:tmo_institution/features/explore/domain/use_cases/search_by_photo_album_name_usecase.dart';
import 'package:tmo_institution/features/collection/collection_location/data/data_source/remote/collection_location_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_location/data/repositories/collection_location_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/repositories/collection_location_repository.dart';
import 'package:tmo_institution/features/collection/collection_location/domain/usecases/create_location_usecase.dart';
import 'package:tmo_institution/features/me_profile/data/data_sources/local/me_profile_local_data_source.dart';
import 'package:tmo_institution/features/me_profile/domain/repositories/me_profile_repository.dart';
import 'package:tmo_institution/features/me_profile/presentation/bloc/me_profile_bloc.dart';
import 'package:tmo_institution/features/organization/presentation/bloc/organization_bloc.dart';
import 'package:tmo_institution/features/organization_dashboard/data/data_sources/remote/organization_dashboard_remote_data_source.dart';
import 'package:tmo_institution/features/organization_dashboard/data/repositories/organization_dashboard_repository_impl.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/repositories/organization_dashboard_repository.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/usecases/delete_organization_dashboard_list_item_usecase.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/usecases/get_organization_dashboard_list_usecase.dart';
import 'package:tmo_institution/features/organization_dashboard/presentation/bloc/organization_dashboard_bloc.dart';
import 'package:tmo_institution/features/organization_data/data/data_sources/export_data_remote_data_source.dart';
import 'package:tmo_institution/features/organization_data/data/repositories/export_file_repository_impl.dart';
import 'package:tmo_institution/features/organization_data/domain/repositories/export_file_repository.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/delete_in_out_method_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/download_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/generate_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/presentation/bloc/organization_data_bloc.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/data_sources/remote/organization_permission_remote_data_source.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/repositories/organization_permission_repository_impl.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/repositories/organization_permission_repository.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/create_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/delete_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_admin_modules_usecase%20copy.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_detail_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/presentation/bloc/organization_permission_bloc.dart';
import 'package:tmo_institution/features/organization_roles/data/data_sources/remote/organization_role_remote_data_source.dart';
import 'package:tmo_institution/features/organization_roles/data/repositories/organization_role_repository_impl.dart';
import 'package:tmo_institution/features/organization_roles/domain/repositories/organization_role_repository.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/create_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/delete_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_detail_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/update_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/presentation/bloc/organization_role_bloc.dart';
import 'package:tmo_institution/features/organization_settings/data/data_sources/organization_setting_remote_data_source.dart';
import 'package:tmo_institution/features/organization_settings/domain/repositories/organization_setting_repository.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/delete_user_email_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/get_org_description_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/institute_home_banner_logo_delete_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/institute_home_banner_logo_upload_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/update_city_country_usecase.dart';
import 'package:tmo_institution/features/organization_user/data/data_sources/remote/organization_user_remote_data_source.dart';
import 'package:tmo_institution/features/organization_user/data/repositories/organization_user_repository_impl.dart';
import 'package:tmo_institution/features/organization_user/domain/repositories/organization_user_repository.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/delete_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_admin_modules_usecase%20copy.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_detail_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/resend_oganization_user_login_email_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/update_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/presentation/bloc/organization_user_bloc.dart';
import 'package:tmo_institution/features/outdoorSitePreview/presentation/bloc/outdoor_site_preview_bloc.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/data_sources/remote/plan_and_usage_licenses_remote_data_source.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/data/repositories/plan_and_usage_licenses_repository_impl.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/repositories/collection_plan_and_usage_licenses_repository.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/create_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/delete_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_licenses_payment_intent_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_licenses_subscription_list_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/get_plan_and_usage_licenses_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/domain/use_cases/licenses_verify_payment_status_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/licenses/presentation/bloc/plan_and_usage_licenses_bloc.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/data_sources/remote/organization_plan_and_usage_remote_data_source.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/repositories/iap_repository_impl.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/data/repositories/organization_plan_and_usage_repository_impl.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/iap_repository.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/repositories/organization_plan_and_usage_repository.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/buy_subscription_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/create_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/delete_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_data_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_plan_and_usage_detail_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/restore_subscription_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/subscription_plan_purchase_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/update_organization_plan_and_usage_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/domain/use_cases/verify_payment_status_usecase.dart';
import 'package:tmo_institution/features/plan_and_usage/organization_plan_and_usage/presentation/bloc/organization_plan_and_usage_bloc.dart';
import 'package:tmo_institution/features/profile/data/data_sources/local/profile_local_data_source.dart';
import 'package:tmo_institution/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:tmo_institution/features/profile/domian/use_case/change_password_usecase.dart';
import 'package:tmo_institution/features/profile/domian/use_case/delete_account_usecase.dart';
import 'package:tmo_institution/features/profile/domian/use_case/get_team_member_usecase.dart';
import 'package:tmo_institution/features/profile/domian/use_case/get_your_role_usecase.dart';
import 'package:tmo_institution/features/profile/domian/use_case/signout_usecase.dart';
import 'package:tmo_institution/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_organization_collection_size_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_organization_size_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_organization_types_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_primary_use_of_app_usecase.dart';
import 'package:tmo_institution/features/signup/domain/use_cases/get_your_role_usecase.dart';
import 'package:tmo_institution/features/sitePreview/data/data_sources/local/user_local_data_source.dart';
import 'package:tmo_institution/features/sitePreview/data/repositories/site_preview_repository_impl.dart';
import 'package:tmo_institution/features/sitePreview/domain/repositories/site_preview_repository.dart';
import 'package:tmo_institution/features/sitePreview/domain/use_cases/get_qrcode_generated_usecase.dart';
import 'package:tmo_institution/features/sitePreview/domain/use_cases/site_preview_usecase.dart';
import 'package:tmo_institution/features/sitePreview/presentation/bloc/site_preview_bloc.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/data_sources/remote/sub_collection_list_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/repositories/sub_collection_list_repository_impl.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/repositories/sub_collection_list_repository.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/create_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/get_sub_collection_list_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/presentation/bloc/sub_collection_list_bloc.dart';
import 'package:tmo_institution/features/siteVisitor/data/sources/sources.dart';
import 'package:tmo_institution/features/siteVisitor/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/siteVisitor/domain/use_cases/get_site_visitor_usecases.dart';
import 'package:tmo_institution/features/siteVisitor/presentation/bloc/site_visitor_bloc.dart';
import 'package:tmo_institution/features/sites/site_create/data/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_create/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_create/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_region_level_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/get_site_name_avaiablity_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_create/presentation/bloc/site_create_bloc.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_duplicate/presentation/bloc/site_duplicate_bloc.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/presentation/bloc/site_edit_image_details_bloc.dart';
import 'package:tmo_institution/features/sites/site_item/data/data_sources/remote/site_item_remote_data_source.dart';
import 'package:tmo_institution/features/sites/site_item/data/repositories/site_item_repository_impl.dart';
import 'package:tmo_institution/features/sites/site_item/domain/repositories/site_item_repository.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/delete_site_list_item_usecase.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/duplicate_site_create_usecase.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';
import 'package:tmo_institution/features/sites/site_item/presentation/bloc/site_item_bloc.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/delete_tmo_site_photo_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/get_site_media_items_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/presentation/bloc/site_media_Items_bloc.dart';
import 'package:tmo_institution/features/sites/site_message/data/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_message/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_message/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_message/domain/usecases/get_site_create_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_message/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_message/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_message/presentation/bloc/site_message_bloc.dart';
import 'package:tmo_institution/features/sites/site_review_item/data/data_sources/remote/site_review_item_remote_data_source.dart';
import 'package:tmo_institution/features/sites/site_review_item/data/repositories/site_review_item_repository_impl.dart';
import 'package:tmo_institution/features/sites/site_review_item/domain/repositories/site_item_repository.dart';
import 'package:tmo_institution/features/sites/site_review_item/domain/usecases/get_review_site_list_usecase.dart';
import 'package:tmo_institution/features/sites/site_review_item/presentation/bloc/site_review_item_bloc.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_select_audio/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/get_voice_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/generate_text_to_speech_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_select_audio/presentation/bloc/site_select_audio_bloc.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/sources/sources.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_images_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_objects_site_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_site_select_media_detail_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_generate_image_video_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/presentation/bloc/site_select_media_bloc.dart';
import 'package:tmo_institution/features/sites/specific_users/data/data_sources/remote/specific_user_remote_data_source.dart';
import 'package:tmo_institution/features/sites/specific_users/domain/repositories/specific_user_repository.dart';
import 'package:tmo_institution/features/sites/specific_users/domain/use_cases/get_specific_users_usecases.dart';
import 'package:tmo_institution/features/sites/specific_users/presentation/bloc/specific_users_bloc.dart';
import 'package:tmo_institution/features/verifyOtp/domain/use_cases/send_a_push_notification_usecase.dart';
import 'package:tmo_institution/features/version/data/repository/version_repository_impl.dart';
import 'package:tmo_institution/features/version/domain/repository/version_repository.dart';
import 'package:tmo_institution/features/version/presentation/bloc/version_bloc.dart';
import '../../features/Activity/data/repositories/activity_history_repository_impl.dart';
import '../../features/collection/collection_3D/data/data_sources/sources.dart';
import '../../features/collection/collection_view/domain/usecases/upload_thumbnail_usecase.dart';
import '../../features/collection/source/collelction_source/data/repositories/source_repository_impl.dart';
import '../../features/collection/collection_category/data/repositories/collection_category_repository_impl.dart';
import '../../features/collection/collection_item/data/repositories/collection_item_repository_impl.dart';
import '../../features/collection/collection_item/domain/usecases/get_collection_list_usecase.dart';
import '../../features/collection/collection_item_type/data/repositories/collection_item_type_repository_impl.dart';
import '../../features/confirmOtp/data/data_sources/remote/confirm_otp_remote_data_source.dart';
import '../../features/confirmOtp/data/repositories/confirm_otp_repository_impl.dart';
import '../../features/confirmOtp/domain/repositories/confirm_otp_repository.dart';
import '../../features/confirmOtp/domain/use_cases/confirm_otp_usecase.dart';
import '../../features/confirmOtp/domain/use_cases/resend_otp_usecase.dart';
import '../../features/confirmOtp/presentation/bloc/confirm_otp_bloc.dart';
import '../../features/direction/data/data_sources/remote/direction_remote_data_source.dart';
import '../../features/direction/domain/repositories/direction_repository.dart';
import '../../features/direction/domain/use_cases/get_shortes_path_use_case.dart';
import '../../features/explore/data/data_sources/location_data_source.dart';
import '../../features/explore/data/data_sources/remote/explore_remote_data_source.dart';
import '../../features/explore/data/repositories/location_repository_impl.dart';
import '../../features/explore/domain/repositories/location_repository.dart';
import '../../features/explore/domain/use_cases/get_cached_user_usecase.dart';
import '../../features/explore/domain/use_cases/get_current_location_use_case.dart';
import '../../features/explore/domain/use_cases/get_near_by_sites_use_case.dart';
import '../../features/explore/domain/use_cases/get_shortes_path_use_case.dart';
import '../../features/explore/presentation/bloc/explore_bloc.dart';
import '../../features/forgotPassword/data/data_sources/remote/forget_password_remote_data_source.dart';
import '../../features/forgotPassword/data/repositories/forget_password_repository_impl.dart';
import '../../features/forgotPassword/domain/repositories/forget_password_repository.dart';
import '../../features/forgotPassword/domain/use_cases/forget_password_usecase.dart';
import '../../features/forgotPassword/presentation/bloc/forget_password_bloc.dart';
import '../../features/collection/collection_location/domain/usecases/get_location_list_usecase.dart';
import '../../features/collection/collection_location/presentation/bloc/location_bloc.dart';
import '../../features/localization/data/loaders/remote_asset_loader.dart';
import '../../features/localization/data/local/local_locale_ds.dart';
import '../../features/localization/data/remote/remote_locale_ds.dart';
import '../../features/localization/data/repositories/locale_repository_impl.dart';
import '../../features/localization/domain/repositories/locale_repository.dart';
import '../../features/localization/domain/use_case/load_local_translations.dart';
import '../../features/localization/domain/use_case/sync_remote_translations.dart';
import '../../features/localization/presentation/bloc/locale_bloc.dart';
import '../../features/me_profile/data/repositories/me_profile_repository_impl.dart';
import '../../features/me_profile/domain/use_cases/get_cached_oragnization_detail_usecase.dart';
import '../../features/notification/data/repository/notification_repository_impl.dart';
import '../../features/notification/domain/repository/notification_repository.dart';
import '../../features/notification/domain/usecase/get_fcm_token_usecase.dart';
import '../../features/notification/domain/usecase/initialize_notifications_usecase.dart';
import '../../features/notification/presentation/bloc/notification_bloc.dart';
import '../../features/organization_data/domain/use_cases/add_in_out_method_usecase.dart';
import '../../features/organization_permission_sets/domain/use_cases/update_organization_permission_usecase.dart';
import '../../features/organization_settings/data/repositories/organization_setting_repository_impl.dart';
import '../../features/organization_settings/domain/use_cases/create_organization_description_usecase.dart';
import '../../features/organization_settings/domain/use_cases/create_user_email_usecase.dart';
import '../../features/organization_settings/domain/use_cases/delete_organization_description_usecase.dart';
import '../../features/organization_settings/domain/use_cases/get_user_email_usecase.dart';
import '../../features/organization_settings/presentation/bloc/organization_setting_bloc.dart';
import '../../features/organization_user/presentation/bloc/createNewUser/organization_create_new_user_bloc.dart';
import '../../features/outdoor_immersive_content/presentation/bloc/outdoor_immersive_content_bloc.dart';
import '../../features/plan_and_usage/organization_plan_and_usage/data/data_sources/remote/IapLocalDataSource.dart';
import '../../features/plan_and_usage/organization_plan_and_usage/domain/use_cases/get_products_usecase.dart';
import '../../features/plan_and_usage/organization_plan_and_usage/domain/use_cases/listen_purchases_usecase.dart';
import '../../features/profile/data/data_sources/remote/profile_remote_data_source.dart.dart';
import '../../features/profile/domian/repositories/profile_repository.dart';
import '../../features/profile/domian/use_case/get_curator_profile_detail_usecase.dart';
import '../../features/profile/domian/use_case/institute_profile_update_usecase.dart';
import '../../features/profile/domian/use_case/personal_setting_update_usecase.dart';
import '../../features/purachase_history/data/data_sources/remote/purchase_history_remote_data_source.dart';
import '../../features/purachase_history/data/repositories/purchase_history_repository_impl.dart';
import '../../features/purachase_history/domain/repositories/purchase_history_repository.dart';
import '../../features/purachase_history/domain/use_case/get_purchase_history_usecase.dart';
import '../../features/purachase_history/presentation/bloc/purchase_history_bloc.dart';
import '../../features/resetPassword/data/data_sources/remote/reset_password_remote_data_source.dart';
import '../../features/resetPassword/data/repositories/reset_password_repository_impl.dart';
import '../../features/resetPassword/domain/repositories/reset_password_repository.dart';
import '../../features/resetPassword/domain/use_cases/Reset_password_usecase.dart';
import '../../features/resetPassword/presentation/bloc/reset_password_bloc.dart';
import '../../features/signin/data/data_sources/local/signin_local_data_source.dart';
import '../../features/signin/data/data_sources/remote/signin_remote_data_source.dart';
import '../../features/signin/data/repositories/signin_repository_impl.dart';
import '../../features/signin/domain/repositories/signin_repository.dart';
import '../../features/signin/domain/use_cases/sign_in_usecase.dart';
import '../../features/signin/presentation/bloc/signin_bloc.dart';
import '../../features/signup/data/data_sources/local/signup_local_data_source.dart';
import '../../features/signup/data/data_sources/remote/signup_remote_data_source.dart';
import '../../features/signup/data/repositories/signup_repository_impl.dart';
import '../../features/signup/domain/repositories/signup_repository.dart';
import '../../features/signup/domain/use_cases/institution_sign_up_usecase.dart';
import '../../features/signup/presentation/bloc/signup_bloc.dart';
import '../../features/sitePreview/data/data_sources/remote/site_preview_remote_data_source.dart';
import '../../features/sitePreview/domain/use_cases/get_cached_user_usecase.dart';
import '../../features/siteVisitor/data/repositories/repositories.dart';
import '../../features/sites/siteMapPreview/presentation/bloc/site_map_preview_bloc.dart';
import '../../features/sites/site_review_item/domain/usecases/UpdateTmoSiteStatusUsecase.dart';
import '../../features/sites/site_select_audio/domain/usecases/delete_audio_usecase.dart';
import '../../features/sites/site_select_audio/domain/usecases/fetch_org_audio_usecase.dart';
import '../../features/sites/site_select_audio/domain/usecases/update_audio_name_param_usecase.dart';
import '../../features/sites/site_select_media/domain/usecases/get_video_site_usecase.dart';
import '../../features/sites/specific_users/data/repositories/specific_user_repository_impl.dart';
import '../../features/verifyOtp/data/data_sources/local/verify_otp_local_data_source.dart';
import '../../features/verifyOtp/data/data_sources/remote/verify_otp_remote_data_source.dart';
import '../../features/verifyOtp/data/repositories/verify_otp_repository_impl.dart';
import '../../features/verifyOtp/domain/repositories/verify_otp_repository.dart';
import '../../features/verifyOtp/domain/use_cases/verify_otp_usecase.dart';
import '../../features/verifyOtp/presentation/bloc/verify_otp_bloc.dart';
import '../../features/version/domain/use_cases/get_version_usecase.dart';
import '../network/api_call_logging.dart';
import '../network/network_info.dart';
import 'audio_service.dart';
import 'media/media_service_interface.dart';
import 'notification_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final dir = await getApplicationSupportDirectory();
  sl.registerSingleton<PermissionService>(PermissionHandlerPermissionService());
  sl.registerSingleton<MediaServiceInterface>(MediaService());

  sl.registerLazySingleton<AudioService>(() => AudioService());
  //sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio();
    dio.options.baseUrl = baseUrl;
    dio.interceptors.add(ApiLogging(secureStorage: sl(), goRouter: sl()));
    return dio;
  });

  sl.registerSingleton<Directory>(dir);
  // Localization
  sl.registerLazySingleton(
        () => RemoteLocaleDataSource(sl()),
  );

  sl.registerLazySingleton(
        () => LocalLocaleDataSource(sl()),
  );

  sl.registerLazySingleton<LocaleRepository>(
        () => LocaleRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<IapLocalDataSource>(() => IapLocalDataSource());

  sl.registerLazySingleton(
        () => LoadLocalTranslations(sl()),
  );

  sl.registerLazySingleton(
        () => SyncRemoteTranslations(sl()),
  );

  sl.registerLazySingleton(
        () => LocaleBloc(sl(),sl<SharedPreferences>()),
  );

  sl.registerLazySingleton(
        () => RemoteAssetLoader(sl()),
  );

  sl.registerSingleton<GoRouter>(AppRouter.router);
  sl.registerLazySingleton<UserSessionService>(() => UserSessionService()..isRegional=false);

  sl.registerLazySingleton(
    () => ThemeBloc(sl()),
  );
  // BLoC
  sl.registerFactory(() => NotificationBloc(
    initializeNotifications: sl(),
    getToken: sl(),
    // subscribeToTopic: sl(),
  ));

  // Use cases
  sl.registerLazySingleton(() => InitializeNotifications(sl()));
  sl.registerLazySingleton(() => GetToken(sl()));
  // sl.registerLazySingleton(() => SubscribeToTopic(sl()));

  // Repository
  sl.registerLazySingleton<NotificationRepository>(
          () => NotificationRepositoryImpl(sl()));

  // Services
  sl.registerLazySingleton(() => NotificationService(
    onNotificationTap: (route, data) {
      // This will be replaced when initialized
      print('Default handler, should be replaced: $route, $data');
    },
  ));
  //Features -dashboard
  //Bloc
  sl.registerLazySingleton(
    () => BottomNavigationBloc(sl(), sl(),sl()),
  );
// Use cases
  sl.registerLazySingleton(() => DashboardGetCachedUserUseCase(sl()));
  sl.registerLazySingleton(() => ClearCachedUserUseCase(sl()));

  // Repository
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<DashboardLocalDataSource>(
    () => DashboardLocalDataSourceImpl(
        sharedPreferences: sl(), secureStorage: sl()),
  );
  //Features - Explore
  // Bloc

  sl.registerFactory<ExploreBloc>(
    () => ExploreBloc(sl(), sl(), sl(), sl(), sl(),sl<BottomNavigationBloc>(),sl()),
  );

// Use cases
  sl.registerLazySingleton(() => GetNearBySitesUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentLocationUseCase(sl()));
  sl.registerLazySingleton(() => SearchByPhotoAlbumNameUsecase(sl()));
  sl.registerLazySingleton(() => GetShortesPathUseCase(sl()));
  sl.registerLazySingleton(() => LocalDataTokenUseCase(sl()));

  // Repository
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(
        locationDataSource: sl(),
        remoteDataSource: sl(),
        networkInfo: sl(),
        localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<LocationDataSource>(
    () => LocationDataSourceImpl(),
  );
  sl.registerLazySingleton<ExploreRemoteDataSource>(
    () => ExploreRemoteDataSourceImpl(client: sl()),
  );

  // PurchaseHistoryScreen
  //Bloc
  sl.registerFactory(() => PurchaseHistoryBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => GetPurchaseHistoryUseCase(sl()));

  // Repository
  sl.registerLazySingleton<PurchaseHistoryRepository>(
        () => PurchaseHistoryRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources

  sl.registerLazySingleton<PurchaseHistoryRemoteDataSource>(
          () => PurchaseHistoryRemoteDataSourceImpl(client: sl()));



  //Features - Outdoor Immersive Content
  //Bloc
  sl.registerFactory(() => OutdoorImmersiveContentBloc());



  //Feature -Outdoor Site Preview
  //Bloc
  sl.registerFactory(
    () => OutdoorSitePreviewBloc(sl(), sl()),
  );

  //Feature -Site Preview
  //Bloc
  sl.registerFactory(
    () => SitePreviewBloc(sl(), sl(),sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => SitePreviewUseCase(sl()));
  sl.registerLazySingleton(() => LocalDataUserUseCase(sl()));
  sl.registerLazySingleton(() => GetQrcodeGeneratedUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SitePreviewRepository>(
    () => SitePreviewRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<SitePreviewRemoteDataSource>(
    () => SitePreviewRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<PreviewLocalDataSource>(
    () => PreviewLocalDataSourceImpl(
        sharedPreferences: sl(), secureStorage: sl()),
  );

  //Features - User
  // Bloc
  sl.registerFactory(
    () => SignInBloc(sl()),
  );
  // Use cases
  sl.registerLazySingleton(() => SignInUseCase(sl()));

  // sl.registerLazySingleton(() => SignOutUseCase(sl()));
  // Repository
  sl.registerLazySingleton<SignInRepository>(
    () => SignInRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data source
  sl.registerLazySingleton<SignInLocalDataSource>(
    () => UserLocalDataSourceImpl(sharedPreferences: sl(), secureStorage: sl()),
  );
  sl.registerLazySingleton<SignInRemoteDataSource>(
    () => UserRemoteDataSourceImpl(client: sl()),
  );

//Features - Home
  // Bloc
  // sl.registerFactory(()=>HomeBloc());

  //Features - Forget
  // Bloc
  sl.registerFactory(() => ForgetPasswordBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => ForgetPasswordUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ForgetPasswordRepository>(
    () => ForgetPasswordRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<ForgetPasswordRemoteDataSource>(
    () => ForgetPasswordRemoteDataSourceImpl(client: sl()),
  );

  //Features - confirm otp
  // Bloc
  sl.registerFactory(() => ConfirmOtpBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => ConfirmOtpUsecase(sl()));
  sl.registerLazySingleton(() => ResendOtpUsecase(sl()));

  // Repository
  sl.registerLazySingleton<ConfirmOtpRepository>(
    () => ConfirmOtpRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<ConfirmOtpRemoteDataSource>(
    () => ConfirmOtpRemoteDataSourceImpl(client: sl()),
  );

  //Features - reset password
  // Bloc
  sl.registerFactory(() => ResetPasswordBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ResetPasswordRepository>(
    () => ResetPasswordRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<ResetPasswordRemoteDataSource>(
    () => ResetPasswordRemoteDataSourceImpl(client: sl()),
  );

  //Features - Signup
  // Bloc
  sl.registerFactory(() => SignupBloc(sl(), sl(), sl(), sl(), sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => ConsumerSignUpUsecase(sl()));
  sl.registerLazySingleton(() => GetPrimaryUseOfAppUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationSizeUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationCollectionSizeUsecase(sl()));
  sl.registerLazySingleton(() => GetYourRoleUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationTypesUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SignupRepository>(
    () => SignupRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<SignupLocalDataSource>(
    () =>
        SignupLocalDataSourceImpl(sharedPreferences: sl(), secureStorage: sl()),
  );
  sl.registerLazySingleton<SignupRemoteDataSource>(
    () => SignupRemoteDataSourceImpl(client: sl()),
  );

  //Features - Email verification
  // Bloc
  sl.registerFactory(() => EmailVerificationBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => EmailVerifyUseCase(sl()));
  sl.registerLazySingleton(() => ResendEmailVerifyUseCase(sl()));

  // Repository
  sl.registerLazySingleton<EmailVerifyRepository>(
    () => EmailVerifyRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<EmailVerifyRemoteDataSource>(
    () => EmailVerifyRemoteDataSourceImpl(client: sl()),
  );

  //Features - Sub Collection List
  // Bloc
  sl.registerFactory(() => SubCollectionListBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSubCollectionListUsecase(sl()));
  sl.registerLazySingleton(() => CreateSubcollectionUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSubCollectionUsecase(sl()));
  sl.registerLazySingleton(() => DeleteSubCollectionUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SubCollectionListRepository>(
    () => SubCollectionListRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SubCollectionListRemoteDataSource>(
    () => SubCollectionListRemoteDataSourceImpl(client: sl()),
  );

  //Features - Category List
  // Bloc
  sl.registerFactory(() => CollectionCategoryBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionCategoryListUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionCategoryUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCategoryUsecase(sl()));
  sl.registerLazySingleton(() => DeleteCategoryUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionCategoryRepository>(
    () => CollectionCategoryRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionCategoryRemoteDataSource>(
    () => CollectionCategoryRemoteDataSourceImpl(client: sl()),
  );

  //Features - Collection Condition List
  // Bloc
  sl.registerFactory(() => CollectionConditionBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionConditionListUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionConditionUseCase(sl()));
  sl.registerLazySingleton(() => UpdateConditionUsecase(sl()));
  sl.registerLazySingleton(() => DeleteConditionUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionConditionRepository>(
    () => CollectionConditionRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionConditionRemoteDataSource>(
    () => CollectionConditionRemoteDataSourceImpl(client: sl()),
  );

//Features - Collection Owner List
  // Bloc
  sl.registerFactory(() => CollectionOwnerBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionOwnerUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionOwnerUsecase(sl()));
  sl.registerLazySingleton(() => UpdateOwnerUsecase(sl()));
  sl.registerLazySingleton(() => DeleteOwnerUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionOwnerRepository>(
    () => CollectionOwnerRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionOwnerRemoteDataSource>(
    () => CollectionOwnerRemoteDataSourceImpl(client: sl()),
  );

//Features - Collection CollectionAcquisitionScreen List
  // Bloc
  sl.registerFactory(() => CollectionAcquisitionBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionAcquisitionUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionAcquisitionUsecase(sl()));
  sl.registerLazySingleton(() => UpdateAcquisitionUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAcquisitionUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionAcquisitionRepository>(
    () => CollectionAcquisitionRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionAcquisitionRemoteDataSource>(
    () => CollectionAcquisitionRemoteDataSourceImpl(client: sl()),
  );
  //Features - Collection ParentSet List
  // Bloc
  sl.registerFactory(() => CollectionParentSetBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionParentSetListUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionParentSetUseCase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionParentSetRepository>(
    () => CollectionParentSetRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionParentSetRemoteDataSource>(
    () => CollectionParentSetRemoteDataSourceImpl(client: sl()),
  );

  //Features - Collection Item Type
  // Bloc
  sl.registerFactory(() => CollectionItemTypeBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionItemTypeListUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionItemTypeUseCase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionItemTypeRepository>(
    () => CollectionItemTypeRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionItemTypeRemoteDataSource>(
    () => CollectionItemTypeRemoteDataSourceImpl(client: sl()),
  );

  //Features - Collection Barcode List
  // Bloc
  sl.registerFactory(() => CollectionBarcodeBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionBarcodeListUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionBarcodeUseCase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionBarcodeRepository>(
    () => CollectionBarcodeRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionBarcodeRemoteDataSource>(
    () => CollectionBarcodeRemoteDataSourceImpl(client: sl()),
  );

  //Features - Collection Source List
  // Bloc
  sl.registerFactory(() => SourceBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSourceListUsecase(sl()));
  sl.registerLazySingleton(() => CreateSourceUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSourceUsecase(sl()));
  sl.registerLazySingleton(() => DeleteSourceUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SourceRepository>(
    () => SourceRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SourceRemoteDataSource>(
    () => SourceRemoteDataSourceImpl(client: sl()),
  );

//Features - Collection Source Entity
  // Bloc
  sl.registerFactory(() => SourceEntityBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSourceEntityListUsecase(sl()));
  sl.registerLazySingleton(() => CreateSourceEntityUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSourceEntityUsecase(sl()));
  sl.registerLazySingleton(() => DeleteSourceEntityUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SourceEntityRepository>(
    () => SourceEntityRepositoryImpl(
      remoteDataSourceEntity: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SourceEntityRemoteDataSourceEntity>(
    () => SourceEntityRemoteDataSourceEntityImpl(client: sl()),
  );

  //Features - Collection Source Contact
  // Bloc
  sl.registerFactory(() => SourceContactBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSourceContactListUsecase(sl()));
  sl.registerLazySingleton(() => CreateSourceContactUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSourceContactUsecase(sl()));
  sl.registerLazySingleton(() => DeleteSourceContactUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SourceContactRepository>(
    () => SourceContactRepositoryImpl(
      remoteDataSourceContact: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SourceContactEntityRemoteDataSourceContactEntity>(
    () => SourceContactEntityRemoteDataSourceContactEntityImpl(client: sl()),
  );

  //Features - Collection Source Contact
  // Bloc
  sl.registerFactory(() => SourceContactEntityBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSourceContactEntityListUsecase(sl()));
  sl.registerLazySingleton(() => CreateSourceContactEntityUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSourceContactEntityUsecase(sl()));
  sl.registerLazySingleton(() => DeleteSourceContactEntityUsecase(sl()));

  // Repository
  sl.registerLazySingleton<SourceContactEntityRepository>(
    () => SourceContactEntityRepositoryImpl(
      remoteDataSourceContactEntity: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SourceContactRemoteDataSourceContact>(
    () => SourceContactRemoteDataSourceContactImpl(client: sl()),
  );
  //Features - Organization
  // Bloc
  sl.registerFactory(() => OrganizationBloc(sl()));

//collection item Number
  // Bloc
  sl.registerFactory(() => CollectionItemNumberBloc());

  //Features - collection item list
  // Bloc
  sl.registerFactory(
      () => CollectionItemBloc(sl(), sl(), sl(), sl(), sl(), sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionListUsecase(sl()));
  sl.registerLazySingleton(() => CheckPlanAccessUsecase(sl()));
  sl.registerLazySingleton(() => DeleteCollectionListItemUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionItemRepository>(
    () => CollectionItemRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionItemRemoteDataSource>(
    () => CollectionItemRemoteDataSourceImpl(client: sl()),
  );

  //Features - OrganizationDashboard item list
  // Bloc
  sl.registerFactory(() => OrganizationDashboardBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetOrganizationDashboardListUsecase(sl()));
  sl.registerLazySingleton(
      () => DeleteOrganizationDashboardListItemUsecase(sl()));
  sl.registerLazySingleton(
          () => GetUserEmailUseCase(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationDashboardRepository>(
    () => OrganizationDashboardRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<OrganizationDashboardRemoteDataSource>(
    () => OrganizationDashboardRemoteDataSourceImpl(client: sl()),
  );

  //Features - Activity History
  // Bloc
  sl.registerFactory(() => VersionBloc(sl()));

  //use case
  sl.registerLazySingleton(() => GetVersionUsecase(sl()));

  // Repository
  sl.registerLazySingleton<VersionRepository>(
        () => VersionRepositoryImpl(),
  );

  //Features - Activity History
  // Bloc
  sl.registerFactory(() => ActivityBloc(sl(), sl()));

  //Features - Organization Setting
  // Bloc
  sl.registerFactory(() => OrganizationSettingsBloc(sl(),sl(),sl(), sl(),sl(),sl(),sl(),sl(),sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => CreateUserEmailUseCase(sl()));
  sl.registerLazySingleton(() => InstituteHomeBannerLogoUploadUsecase(sl()));
  sl.registerLazySingleton(() => InstituteHomeBannerLogoDeleteUsecase(sl()));
  sl.registerLazySingleton(() => DeleteUserEmailUseCase(sl()));
  sl.registerLazySingleton(() => CreateOrganizationDescriptionUsecase(sl()));
  sl.registerLazySingleton(() => DeleteOrganizationDescriptionUsecase(sl()));
  sl.registerLazySingleton(() => GetOrgDescriptionUsecase(sl()));
  sl.registerLazySingleton(() => UpdateCityCountryUsecase(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationSettingRepository>(
    () => OrganizationSettingRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<OrganizationSettingRemoteDataSource>(
    () => OrganizationSettingRemoteDataSourceImpl(client: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetActivityUseCase(sl()));
  sl.registerLazySingleton(() => GetActivityHistoryDetailsUsecase(sl()));

  // Repository
  sl.registerLazySingleton<ActivityHistoryRepository>(
    () => ActivityHistoryRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<ActivityHistoryRemoteDataSource>(
    () => ActivityHistoryRemoteDataSourceImpl(client: sl()),
  );
  // Bloc CollectionMedia
  sl.registerFactory(() => CollectionMediaBloc(
      addPhotoCollectionMediaUsecase: sl(),
      deletePhotoCollectionMediaUsecase: sl()));

  // Repository
  sl.registerLazySingleton<CollectionMediaRepository>(
    () => CollectionMediaRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<CollectionMediaRemoteDataSource>(
      () => CollectionMediaRemoteDataSourceImpl(client: sl()));

// Use cases
  sl.registerLazySingleton(() => AddPhotoCollectionMediaUsecase(sl()));
  sl.registerLazySingleton(() => DeletePhotoCollectionMediaUsecase(sl()));

  // Bloc CollectionMediaDetail
  sl.registerFactory(() => CollectionMediaDetailBloc(
      addPhotoCollectionMediaDetailUsecase: sl(),
      deletePhotoCollectionMediaDetailUsecase: sl()));

  // Repository
  sl.registerLazySingleton<CollectionMediaDetailRepository>(
    () => CollectionMediaDetailRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<CollectionMediaDetailRemoteDataSource>(
      () => CollectionMediaDetailRemoteDataSourceImpl(client: sl()));

// Use cases
  sl.registerLazySingleton(() => AddPhotoCollectionMediaDetailUsecase(sl()));
  sl.registerLazySingleton(() => DeletePhotoCollectionMediaDetailUsecase(sl()));

  // Bloc CollectionAttachment
  sl.registerFactory(() => CollectionAttachmentBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => AddAttachmentCollectionUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAttachmentCollectionUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionAttachmentRepository>(
    () => CollectionAttachmentRepositoryImpl(
      remoteDataSource: sl(),

      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionAttachmentRemoteDataSource>(
    () => CollectionAttachmentRemoteDataSourceImpl(client: sl()),
  );

  // Bloc Collection three dimension
  sl.registerFactory(() => CollectionThreeDimensionBloc(
      addPhotoCollectionThreeDimensionUsecase: sl(),
      deletePhotoCollectionThreeDimensionUsecase: sl(),uploadThreeDUsecases: sl()));

  // Repository
  sl.registerLazySingleton<CollectionThreeDimensionRepository>(
    () => CollectionThreeDimensionRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<CollectionThreeDimensionRemoteDataSource>(
      () => CollectionThreeDimensionRemoteDataSourceImpl(client: sl()));

// Use cases
  sl.registerLazySingleton(() => AddPhotoCollectionThreeDimensionUsecase(sl()));
  sl.registerLazySingleton(() => UploadThreeDUsecases(sl()));
  sl.registerLazySingleton(
      () => DeletePhotoCollectionThreeDimensionUsecase(sl()));

  // Bloc Collection three dimension detail
  sl.registerFactory(() => CollectionThreeDimensionDetailBloc(
      deletePhotoCollectionThreeDimensionDetailUsecase: sl()));

  // Repository
  sl.registerLazySingleton<CollectionThreeDimensionDetailRepository>(
    () => CollectionThreeDimensionDetailRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<CollectionThreeDimensionDetailRemoteDataSource>(
      () => CollectionThreeDimensionDetailRemoteDataSourceImpl(client: sl()));

// Use cases
  sl.registerLazySingleton(
      () => DeletePhotoCollectionThreeDimensionDetailUsecase(sl()));

  // Bloc Collection create three dimension
  sl.registerFactory(() => CollectionCreateThreeDimensionBloc(
      addPhotoCollectionCreateThreeDimensionUsecase: sl(),
      deletePhotoCollectionCreateThreeDimensionUsecase: sl(),
      getTaskPhotoStatusUsecases: sl()));


  // Repository
  sl.registerLazySingleton<CollectionCreateThreeDimensionRepository>(
    () => CollectionCreateThreeDimensionRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<CollectionCreateThreeDimensionRemoteDataSource>(
      () => CollectionCreateThreeDimensionRemoteDataSourceImpl(client: sl()));

// Use cases
  sl.registerLazySingleton(
      () => AddPhotoCollectionCreateThreeDimensionUsecase(sl()));
  sl.registerLazySingleton(
      () => DeletePhotoCollectionCreateThreeDimensionUsecase(sl()));
  sl.registerLazySingleton(() => GetTaskPhotoStatusUsecases(sl()));

  //Features - collection location List

  // Bloc
  sl.registerFactory(() => LocationBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetLocationListUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionLocationUsecase(sl()));
  sl.registerLazySingleton(() => UpdateLocationUsecase(sl()));
  sl.registerLazySingleton(() => DeleteLocationUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionLocationRepository>(
    () => CollectionLocationRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionLocationRemoteDataLocation>(
    () => CollectionLocationRemoteDataLocationImpl(client: sl()),
  );

  //Features - Collection MovementHistory List
  // Bloc
  sl.registerFactory(
      () => CollectionMovementHistoryBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionMovementHistoryUsecase(sl()));
  sl.registerLazySingleton(() => CreateCollectionMovementHistoryUsecase(sl()));
  sl.registerLazySingleton(() => UpdateMovementHistoryUsecase(sl()));
  sl.registerLazySingleton(() => DeleteMovementHistoryUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionMovementHistoryRepository>(
    () => CollectionMovementHistoryRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionMovementHistoryRemoteDataSource>(
    () => CollectionMovementHistoryRemoteDataSourceImpl(client: sl()),
  );

//Features - Collection MoveThisItem List
  // Bloc
  sl.registerFactory(() => CollectionMoveThisItemBloc(sl(), sl(), sl(), sl(),sl(),sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => GetCollectionMoveThisItemUsecase(sl()));
  sl.registerLazySingleton(() => GetCollectionMoveThisSourceUsecase(sl()));
  sl.registerLazySingleton(() => UpdateMoveThisItemUsecase(sl()));
  sl.registerLazySingleton(() => DeleteMoveThisItemUsecase(sl()));

  // Repository
  sl.registerLazySingleton<CollectionMoveThisItemRepository>(
    () => CollectionMoveThisItemRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<CollectionMoveThisItemRemoteDataSource>(
    () => CollectionMoveThisItemRemoteDataSourceImpl(client: sl()),
  );

//Features - Site item list
  // Bloc
  sl.registerFactory(() => SiteItemBloc(sl(), sl(), sl(), sl(), sl(),sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSiteListUsecase(sl()));
  sl.registerLazySingleton(() => DeleteSiteListItemUsecase(sl()));
  sl.registerLazySingleton(() => DuplicateSiteCreateUseCase(sl()));

  // Repository
  sl.registerLazySingleton<SiteItemRepository>(
    () => SiteItemRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SiteItemRemoteDataSource>(
    () => SiteItemRemoteDataSourceImpl(client: sl()),
  );

  //Features - Forget
  // Bloc
  sl.registerFactory(() => VerifyOtpBloc(sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => VerifyOtpUseCase(sl()));
  sl.registerLazySingleton(() => SendPushUseCase(sl()));

  // Repository
  sl.registerLazySingleton<VerifyOtpRepository>(
    () => VerifyOtpRepositoryImpl(
      remoteDataSource: sl(),
      locatDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Data sources
  sl.registerLazySingleton<VerifyOtpLocalDataSource>(
    () => VerifyOtpLocalDataSourceImpl(
        sharedPreferences: sl(), secureStorage: sl()),
  );
  sl.registerLazySingleton<VerifyOtpRemoteDataSource>(
    () => VerifyOtpRemoteDataSourceImpl(client: sl()),
  );
  //Features - Collection Create New Item
  sl.registerFactory<CollectionCreateNewItemBloc>(() =>
      CollectionCreateNewItemBloc(
          collectionCreateNewItemUseCase: sl(),
          updateCollectionCreateNewItemUsecase: sl(),
          getCollectionCreateNewItemDetailUsecases: sl()));

// Use cases
  sl.registerLazySingleton(() => CollectionCreateNewItemUsecase(sl()));
  sl.registerLazySingleton(() => UpdateCollectionCreateNewItemUsecase(sl()));
  sl.registerLazySingleton(
      () => GetCollectionCreateNewItemDetailUsecases(sl()));

  // Repository
  sl.registerLazySingleton<CollectionCreateNewItemRepository>(
    () => CollectionCreateNewItemRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<CollectionCreateNewItemRemoteDataSource>(
      () => CollectionCreateNewItemRemoteDataSourceImpl(client: sl()));

  //Features - <CollectionViewPopup
  sl.registerFactory<CollectionViewBloc>(() => CollectionViewBloc(
      collectionViewUseCase: sl(),
      addPhotoCollectionViewUsecase: sl(),
      updateCollectionViewUsecase: sl(),
      deletePhotoCollectionViewUsecase: sl(),
      getCollectionDetailUsecases: sl(),
      collectionChildViewUseCase: sl(),
      updateCollectionChildViewUsecase: sl(),
      addThumbnailCollectionViewUsecase: sl(),
      deleteSetOfItemsPhotoUsecase: sl()
  ));

  sl.registerFactory<IndividualCollectionViewBloc>(() => IndividualCollectionViewBloc(
      collectionViewUseCase: sl(),
      addPhotoCollectionViewUsecase: sl(),
      updateCollectionViewUsecase: sl(),
      deletePhotoCollectionViewUsecase: sl(),
      getCollectionDetailUsecases: sl(),
      collectionChildViewUseCase: sl(),
      updateCollectionChildViewUsecase: sl(),
      addThumbnailCollectionViewUsecase: sl()
  ));

// Use cases
  sl.registerLazySingleton(() => CollectionViewUsecase(sl()));
  sl.registerLazySingleton(() => UpdateCollectionViewUsecase(sl()));
  sl.registerLazySingleton(() => CollectionChildViewUsecase(sl()));
  sl.registerLazySingleton(() => UpdateCollectionChildViewUsecase(sl()));
  sl.registerLazySingleton(() => AddPhotoCollectionViewUsecase(sl()));
  sl.registerLazySingleton(() => DeletePhotoCollectionViewUsecase(sl()));
  sl.registerLazySingleton(() => GetCollectionDetailUsecases(sl()));
   sl.registerLazySingleton(() => AddThumbnailCollectionViewUsecase(sl()));
  sl.registerLazySingleton(() => DeleteSetOfItemsPhotoUsecase(sl()));


  // Repository
  sl.registerLazySingleton<CollectionViewRepository>(
    () =>
        CollectionViewRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<CollectionViewRemoteDataSource>(
      () => CollectionViewRemoteDataSourceImpl(client: sl()));

//Features - Site Create
  sl.registerFactory<SiteCreateBloc>(() => SiteCreateBloc(
      siteCreateUseCase: sl(),
      getSiteNameAvailabilityUsecases: sl(),
      updateSiteCreateUsecase: sl(),
      getSiteCreateDetailUsecases: sl(),
      getCurrentLocationUseCase: sl(),
  getRegionLevelUsecase: sl(),
  getSiteDuplicateLanguagesDetailUsecases: sl()
  ));

// Use cases
  sl.registerLazySingleton(() => SiteCreateUsecase(sl()));
  sl.registerLazySingleton(() => GetSiteNameAvailabilityUsecases(sl()));
  sl.registerLazySingleton(() => UpdateSiteCreateUsecase(sl()));
  sl.registerLazySingleton(() => GetSiteCreateDetailUsecases(sl()));
  sl.registerLazySingleton(() => GetRegionLevelUsecases(sl()));

  // Repository
  sl.registerLazySingleton<SiteCreateRepository>(
    () => SiteCreateRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteCreateRemoteDataSource>(
      () => SiteCreateRemoteDataSourceImpl(client: sl()));

//Features - Site Select Media
  sl.registerFactory<SiteSelectMediaBloc>(() => SiteSelectMediaBloc(
      generateImageSiteSelectMediaUsecase: sl(),
      generateImageVideoSelectMediaUsecase: sl(),
      getSiteSelectMediaDetailUsecases: sl(),
      getImagesSiteUsecases: sl(),
      getVideosSiteUsecases: sl(),
      getObjectsSiteUsecases: sl(),deleteTmoSitePhotoUsecases: sl()));

// Use cases
  sl.registerLazySingleton(() => GenerateImageSiteSelectMediaUsecase(sl()));
  sl.registerLazySingleton(() => GenerateImageVideoSelectMediaUsecase(sl()));
  sl.registerLazySingleton(() => GetSiteSelectMediaDetailUsecases(sl()));
  sl.registerLazySingleton(() => GetImagesSiteUsecases(sl()));
  sl.registerLazySingleton(() => GetVideosSiteUsecases(sl()));
  sl.registerLazySingleton(() => GetObjectsSiteUsecases(sl()));

  // Repository
  sl.registerLazySingleton<SiteSelectMediaRepository>(
    () => SiteSelectMediaRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteSelectMediaRemoteDataSource>(
      () => SiteSelectMediaRemoteDataSourceImpl(client: sl()));

//Features - Specific User list
  sl.registerFactory<SpecificUsersBloc>(() => SpecificUsersBloc(sl()));

// Use cases
  sl.registerLazySingleton(() => GetSpecificUsersUsecases(sl()));

  // Repository
  sl.registerLazySingleton<SpecificUserRepository>(
    () => SpecificUserRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SpecificUserRemoteDataSource>(
      () => SpecificUserRemoteDataSourceImpl(client: sl()));

  //Features - Site Media
  sl.registerFactory<SiteMediaItemsBloc>(() => SiteMediaItemsBloc(
      siteMediaItemsUseCase: sl(),
      updateSiteMediaItemsUsecase: sl(),
      getSiteMediaItemsDetailUsecases: sl(),
    deleteTmoSitePhotoUsecases: sl()));

// Use cases
  sl.registerLazySingleton(() => SiteMediaItemsUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSiteMediaItemsUsecase(sl()));
  sl.registerLazySingleton(() => GetSiteMediaItemsDetailUsecases(sl()));
  sl.registerLazySingleton(() => DeleteTmoSitePhotoUsecases(sl()));

  // Repository
  sl.registerLazySingleton<SiteMediaItemsRepository>(
    () =>
        SiteMediaItemsRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteMediaItemsRemoteDataSource>(
      () => SiteMediaItemsRemoteDataSourceImpl(client: sl()));

//Features - Site Message
  sl.registerFactory<SiteMessageBloc>(() => SiteMessageBloc(
      siteMessageUseCase: sl(),

      updateSiteMessageUsecase: sl(),
      getSiteMessageDetailUsecases: sl(),
     getCurrentLocationUseCase: sl(),));

// Use cases
  sl.registerLazySingleton(() => SiteMessageUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSiteMessageUsecase(sl()));
  sl.registerLazySingleton(() => GetSiteMessageDetailUsecases(sl()));

  // Repository
  sl.registerLazySingleton<SiteMessageRepository>(
    () => SiteMessageRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteMessageRemoteDataSource>(
      () => SiteMessageRemoteDataSourceImpl(client: sl()));

//Features - Site Duplicate
  sl.registerFactory<SiteDuplicateBloc>(() => SiteDuplicateBloc(
      siteDuplicateUseCase: sl(),
      updateSiteDuplicateUsecase: sl(),
      getSiteDuplicateLanguagesDetailUsecases: sl()));

// Use cases
  sl.registerLazySingleton(() => SiteDuplicateUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSiteDuplicateUsecase(sl()));
  sl.registerLazySingleton(() => GetSiteDuplicateLanguagesDetailUsecases(sl()));

  // Repository
  sl.registerLazySingleton<SiteDuplicateRepository>(
    () =>
        SiteDuplicateRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteDuplicateRemoteDataSource>(
      () => SiteDuplicateRemoteDataSourceImpl(client: sl()));

//Features - Site Review Item
  sl.registerFactory<SiteReviewItemBloc>(
      () => SiteReviewItemBloc(siteListUsecase: sl(), siteStatusUseCase: sl()));

// Use cases
  sl.registerLazySingleton(() => GetReviewSiteListUsecase(sl()));
  sl.registerLazySingleton(() => UpdateTmoSiteStatusUseCase(sl()));

  // Repository
  sl.registerLazySingleton<SiteReviewItemRepository>(
    () =>
        SiteReviewItemRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteReviewItemRemoteDataSource>(
      () => SiteReviewItemRemoteDataSourceImpl(client: sl()));

//Features - Site Select Audio
  sl.registerFactory<SiteSelectAudioBloc>(() => SiteSelectAudioBloc(
      uploadSelectAudioUseCase: sl(),
      generateTextToSpeechSiteSelectAudioUsecase: sl(),
      getVoiceTmoSiteUsecases: sl(),
      fetchOrgAudioUsecase:sl(),
      updateAudioNameUsecase:sl(),
      deleteAudioUsecase:sl()));

// Use cases
  sl.registerLazySingleton(() => UploadSelectAudioUsecase(sl()));
  sl.registerLazySingleton(() => UpdateAudioNameUsecase(sl()));
  sl.registerLazySingleton(() => GenerateTextToSpeechSiteSelectAudioUsecase(sl()));
  sl.registerLazySingleton(() => GetVoiceTmoSiteUsecases(sl()));
  sl.registerLazySingleton(() => FetchOrgAudioUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAudioUsecase(sl()));


  // Repository
  sl.registerLazySingleton<SiteSelectAudioRepository>(
    () => SiteSelectAudioRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteSelectAudioRemoteDataSource>(
      () => SiteSelectAudioRemoteDataSourceImpl(client: sl()));

//Features - Site EditImageDetails
  sl.registerFactory<SiteEditImageDetailsBloc>(() => SiteEditImageDetailsBloc(
      siteEditImageDetailsUseCase: sl(),
      updateSiteEditImageDetailsUsecase: sl(),
      getSiteEditImageDetailsDetailUsecases: sl(),
      getCurrentLocationUseCase: sl()));

// Use cases
  sl.registerLazySingleton(() => SiteEditImageDetailsUsecase(sl()));
  sl.registerLazySingleton(() => UpdateSiteEditImageDetailsUsecase(sl()));
  sl.registerLazySingleton(() => GetSiteEditImageDetailsDetailUsecases(sl()));

  // Repository
  sl.registerLazySingleton<SiteEditImageDetailsRepository>(
    () => SiteEditImageDetailsRepositoryImpl(
        remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<SiteEditImageDetailsRemoteDataSource>(
      () => SiteEditImageDetailsRemoteDataSourceImpl(client: sl()));

  //Features - me
  // Bloc
  sl.registerFactory(() => SiteMapPreviewBloc(sl(), sl()));

  //Features - Analytics
  // Bloc
  sl.registerFactory(() => AnalyticsBloc());

    //Features - Organization data
    // Bloc
    sl.registerFactory(() => OrganizationDataBloc(sl(), sl(), sl(), sl(), sl()));

  // Bloc Create user
  sl.registerFactory(
          () => OrganizationCreateNewUserBloc( sl(), sl(), sl(), sl(),sl()));

//Features -  Organization User
  // Bloc
  sl.registerFactory(
      () => OrganizationUserBloc(sl(), sl(), sl(), sl(), sl(), sl(),sl()));



  // Use cases
  sl.registerLazySingleton(() => GetOrganizationUserUsecase(sl()));
  sl.registerLazySingleton(() => AddInOutMethodUsecase(sl()));
  sl.registerLazySingleton(() => DeleteInOutMethodUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationUserDetailUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationUserAdminModulesUsecase(sl()));
  sl.registerLazySingleton(() => CreateOrganizationUserUsecase(sl()));
  sl.registerLazySingleton(() => UpdateOrganizationUserUsecase(sl()));
  sl.registerLazySingleton(() => DeleteOrganizationUserUsecase(sl()));
  sl.registerLazySingleton(() => ResendOganizationUserLoginEmailUsecase(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationUserRepository>(
    () => OrganizationUserRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<OrganizationUserRemoteDataSource>(
    () => OrganizationUserRemoteDataSourceImpl(client: sl()),
  );

  //Features -  Organization Role
  // Bloc
  sl.registerFactory(() => OrganizationRoleBloc(sl(), sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetOrganizationRoleUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationRoleDetailUsecase(sl()));
  sl.registerLazySingleton(() => CreateOrganizationRoleUsecase(sl()));
  sl.registerLazySingleton(() => UpdateOrganizationRoleUsecase(sl()));
  sl.registerLazySingleton(() => DeleteOrganizationRoleUsecase(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationRoleRepository>(
    () => OrganizationRoleRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<OrganizationRoleRemoteDataSource>(
    () => OrganizationRoleRemoteDataSourceImpl(client: sl()),
  );
  //Features -  Organization Permission set
  // Bloc
  sl.registerFactory(
      () => OrganizationPermissionBloc(sl(), sl(), sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetOrganizationPermissionUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationPermissionDetailUsecase(sl()));
  sl.registerLazySingleton(
      () => GetOrganizationPermissionAdminModulesUsecase(sl()));
  sl.registerLazySingleton(() => CreateOrganizationPermissionUsecase(sl()));
  sl.registerLazySingleton(() => UpdateOrganizationPermissionUsecase(sl()));
  sl.registerLazySingleton(() => DeleteOrganizationPermissionUsecase(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationPermissionRepository>(
    () => OrganizationPermissionRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<OrganizationPermissionRemoteDataSource>(
    () => OrganizationPermissionRemoteDataSourceImpl(client: sl()),
  );

  //Features -  Organization PlanAndUsage
  // Bloc
  sl.registerFactory(
      () => OrganizationPlanAndUsageBloc(sl(), sl(), sl(), sl(), sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => GetOrganizationPlanAndUsageUsecase(sl()));
  sl.registerLazySingleton(() => RestoreSubscriptionUsecase(sl()));
  sl.registerLazySingleton(() => SubscriptionPlanPurchaseUsecase(sl()));
  sl.registerLazySingleton(() => GetOrganizationDataUsageUsecase(sl()));
  sl.registerLazySingleton(
      () => GetOrganizationPlanAndUsageDetailUsecase(sl()));
  sl.registerLazySingleton(() => CreateOrganizationPlanAndUsageUsecase(sl()));
  sl.registerLazySingleton(() => UpdateOrganizationPlanAndUsageUsecase(sl()));
  sl.registerLazySingleton(() => DeleteOrganizationPlanAndUsageUsecase(sl()));
  sl.registerLazySingleton(() => BuySubscriptionUseCase(sl()));
  sl.registerLazySingleton(() => GetSubscriptionsUseCase(sl()));
  sl.registerLazySingleton(() => ListenPurchasesUseCase(sl()));
  sl.registerLazySingleton(() => VerifyPaymentStatusUsecase(sl()));

  // Repository
  sl.registerLazySingleton<OrganizationPlanAndUsageRepository>(
    () => OrganizationPlanAndUsageRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Repository
  sl.registerLazySingleton<IapRepository>(
        () => IapRepositoryImpl(sl()),
  );

  // Data sources
  sl.registerLazySingleton<OrganizationPlanAndUsageRemoteDataSource>(
    () => OrganizationPlanAndUsageRemoteDataSourceImpl(client: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GenerateFileUseCase(sl()));
  sl.registerLazySingleton(() => DownloadFileUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ExportFileRepository>(
    () => ExportFileRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<ExportDataRemoteDataSource>(
      () => ExportDataRemoteDataSourceImpl(client: sl()));

//Features - Collection PlanAndUsageLicenses List
  // Bloc
  sl.registerFactory(() => PlanAndUsageLicensesBloc(sl(), sl(), sl(),sl(),sl(),sl(),sl(),sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => GetPlanAndUsageLicensesUsecase(sl()));
  sl.registerLazySingleton(() => CreatePlanAndUsageLicensesUsecase(sl()));
  sl.registerLazySingleton(() => DeletePlanAndUsageLicensesUsecase(sl()));
  sl.registerLazySingleton(() => GetLicensesSubscriptionListUsecase(sl()));
  sl.registerLazySingleton(() => GetLicensesPaymentIntentUsecase(sl()));
  sl.registerLazySingleton(() => LicensesVerifyPaymentStatusUsecase(sl()));

  // Repository
  sl.registerLazySingleton<PlanAndUsageLicensesRepository>(
    () => PlanAndUsageLicensesRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<PlanAndUsageLicensesRemoteDataSource>(
    () => PlanAndUsageLicensesRemoteDataSourceImpl(client: sl()),
  );


  //Features - Site visitor List
  // Bloc
  sl.registerFactory(() => SiteVisitorBloc( getSiteVisitorUsecases: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSiteVisitorUsecases(sl()));


  // Repository
  sl.registerLazySingleton<SiteVisitorRepository>(
        () => SiteVisitorRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SiteVisitorRemoteDataSource>(
        () => SiteVisitorRemoteDataSourceImpl(client: sl()),
  );


  // //Features - Organization Setting
  // // Bloc
  // sl.registerFactory(() => OrganizationSettingBloc());

  //Features - me
  // Bloc
  sl.registerFactory(() => MeProfileBloc(sl()));

  // Use cases
  sl.registerLazySingleton(() => LocalOrganizationDataUseCase(sl()));

  // Repository
  sl.registerLazySingleton<MeProfileRepository>(
    () => MeProfileRepositoryImpl(localDataSource: sl()),
  );
  // Data sources
  sl.registerLazySingleton<MeProfileLocalDataSource>(() =>
      MeProfileLocalDataSourceImpl(
          sharedPreferences: sl(), secureStorage: sl()));

  //Features - Profile
  // Bloc
  sl.registerFactory(
      () => ProfileBloc(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl(),sl(), sl(),sl()));

  // Use cases
  sl.registerLazySingleton(() => ChangePasswordUsecase(sl()));
  sl.registerLazySingleton(() => GetTeamMemberUsecase(sl()));
  sl.registerLazySingleton(() => InstituteProfileUpdateUsecase(sl()));
  sl.registerLazySingleton(() => GetCuratorProfileDetailUsecase(sl()));
  sl.registerLazySingleton(() => GetYourAdminRoleUsecase(sl()));
  sl.registerLazySingleton(() => PersonalSettingUpdateUsecase(sl()));
  sl.registerLazySingleton(() => SignoutUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAccountUsecase(sl()));

  // Repository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
        localDataSource: sl(), remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources
  sl.registerLazySingleton<ProfileLocalDetailSource>(() =>
      ProfileLocalDetailSourceImpl(
          sharedPreferences: sl(), secureStorage: sl()));

  sl.registerLazySingleton<ProfileRemoteDetailSource>(
      () => ProfileRemoteDetailSourceImpl(dio: sl()));

  ///***********************************************
  ///! Core
  /// sl.registerLazySingleton(() => InputConverter());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // DirectionScreen

  sl.registerFactory(() => DirectionScreenBloc(sl(), sl(), sl(), sl()));

  // Use cases
  sl.registerLazySingleton(() => GetShortesPreviewPathUseCase(sl()));
  sl.registerLazySingleton(() => GetStepsUseCase(sl()));

  // Repository
  sl.registerLazySingleton<DirectionRepository>(
    () => DirectionRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()),
  );
  // Data sources

  sl.registerLazySingleton<DirectionsRemoteDataSource>(
      () => DirectionRemoteDataSourceImpl());

  ///! External
  final sharedPreferences = await SharedPreferences.getInstance();
  final secureStorage =  FlutterSecureStorage( aOptions: const AndroidOptions(
    encryptedSharedPreferences: false,
  )
  , iOptions: IOSOptions(
    accessibility: KeychainAccessibility.unlocked_this_device,
    synchronizable: false,
  ));
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => secureStorage);
  sl.registerLazySingleton(() => InternetConnectionChecker());
}
