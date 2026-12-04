# Economy base code

set(SERVER_ECON_BASE_DEFINES
	USES_ECON_ITEMS
)

set(SERVER_ECON_BASE_INCLUDES
	${ENGINE_SRC_DIR}/gcsdk
	${ENGINE_SRC_DIR}/gcsdk/steamextra
	${SHARED_DIR}/econ
)

set(SERVER_ECON_BASE_SRC
	${SHARED_DIR}/econ/econ_item_view.cpp
	${SHARED_DIR}/econ/econ_item_interface.cpp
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
	${SHARED_DIR}/econ/item_selection_criteria.cpp
	
	gc_serversystem.cpp
	${SHARED_DIR}/gc_user.cpp
	${SHARED_DIR}/gc_replicated_convars.cpp
	${SHARED_DIR}/econ/localization_provider.cpp
)