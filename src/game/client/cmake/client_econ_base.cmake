# Economy base code

set(CLIENT_ECON_BASE_DEFINES
	USES_ECON_ITEMS
)

set(CLIENT_ECON_BASE_INCLUDES
	econ
	${SHARED_DIR}/econ
	${ENGINE_SRC_DIR}/gcsdk
	${ENGINE_SRC_DIR}/gcsdk/steamextra
)

set(CLIENT_ECON_BASE_LIBRARIES
	gcsdk
	jpeglib
	libpng
	zlib
)

set(CLIENT_ECON_BASE_SRC
	${SHARED_DIR}/econ/econ_item_view.cpp
	${SHARED_DIR}/econ/econ_item_interface.cpp
	${SHARED_DIR}/econ/econ_item_description.cpp
	${SHARED_DIR}/econ/econ_item_system.cpp
	${SHARED_DIR}/econ/attribute_manager.cpp
	${SHARED_DIR}/econ/econ_entity.cpp
	${SHARED_DIR}/econ/econ_entity_creation.cpp
	${SHARED_DIR}/econ/econ_item_inventory.cpp
	${SHARED_DIR}/econ/econ_gcmessages.cpp
	${SHARED_DIR}/econ/econ_wearable.cpp
	${SHARED_DIR}/econ/econ_holidays.cpp
	${SHARED_DIR}/econ/econ_item.cpp
	${SHARED_DIR}/econ/econ_item_preset.cpp
	${SHARED_DIR}/econ/econ_item_constants.cpp
	${SHARED_DIR}/econ/econ_item_schema.cpp
	${SHARED_DIR}/econ/econ_item_tools.cpp
	${SHARED_DIR}/econ/econ_crafting_recipe.cpp
	${SHARED_DIR}/econ/econ_store.cpp
	${SHARED_DIR}/econ/econ_trading_session.cpp
	${SHARED_DIR}/econ/item_selection_criteria.cpp
	
	econ/econ_consumables.cpp
	gc_clientsystem.cpp
	${SHARED_DIR}/gc_user.cpp
	${SHARED_DIR}/gc_replicated_convars.cpp
	${SHARED_DIR}/econ/localization_provider.cpp
	
	# For item image stamping
	${ENGINE_SRC_DIR}/common/imageutils.cpp
	
	# Economy Client
	econ/backpack_panel.cpp
	econ/base_loadout_panel.cpp
	econ/item_model_panel.cpp
	econ/item_pickup_panel.cpp
	econ/confirm_dialog.cpp
	econ/confirm_delete_dialog.cpp
	econ/item_confirm_delete_dialog.cpp
	econ/item_style_select_dialog.cpp
	econ/econ_controls.cpp
	game_controls/navigationpanel.cpp
	
	# Store
	econ/store/store_page.cpp
	econ/store/store_page_new.cpp
	econ/store/store_panel.cpp
	econ/store/store_preview_item.cpp
	econ/store/store_viewcart.cpp
	
	# Tool Items
	econ/tool_items/tool_items.cpp
	econ/tool_items/rename_tool_ui.cpp
	econ/tool_items/decoder_ring_tool.cpp
	econ/tool_items/paint_can_tool.cpp
	econ/tool_items/custom_texture_cache.cpp
	econ/tool_items/custom_texture_tool.cpp
	econ/tool_items/gift_wrap_tool.cpp
	econ/tool_items/collection_tool_ui.cpp
)