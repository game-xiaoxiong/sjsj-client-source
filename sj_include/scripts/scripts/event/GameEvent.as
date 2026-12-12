package event
{
   import flash.events.Event;
   
   public class GameEvent extends ParameterEvent
   {
      
      public static const MAX_HIT_NUM_CHANGE:String = "MAX_HIT_NUM_CHANGE";
      
      public static const MISSION_CHANGE:String = "MISSION_CHANGE";
      
      public static const PASS_ADD_MONSTER:String = "PASS_ADD_MONSTER";
      
      public static const GAME_SELECT_SERVER:String = "GAME_SELECT_SERVER";
      
      public static const GAME_START_CONNECT:String = "GAME_START_CONNECT";
      
      public static const GAME_ALLOW_CREATE:String = "gameAllowCreate";
      
      public static const GAME_START:String = "gameStart";
      
      public static const GAME_INIT_PLAYER_INFO:String = "gameInit";
      
      public static const GAME_LOGIN_OK:String = "gameLoginOk";
      
      public static const GAME_LOGIN_FAILED:String = "gameLoginFailed";
      
      public static const GAME_LOGIN_REMEM:String = "gameLoginRemem";
      
      public static const GAME_KICKED:String = "gameKicked";
      
      public static const GAME_DISCONNECT_NORMALLY:String = "gameDisconnectNormally";
      
      public static const GAME_JOIN_CITY:String = "GAME_JOIN_CITY";
      
      public static const GAME_PLAY_ENTER:String = "Game_Play_Enter";
      
      public static const GAME_PLAYER_DETAIL_DATA:String = "GAME_PLAYER_DETAIL_DATA";
      
      public static const GAME_REQ_AREA:String = "GAME_REQ_AREA";
      
      public static const GAME_SWITCH_CITY_TO_CITY_NO_SERVER:String = "GAME_JOIN_AREA";
      
      public static const GAME_JOIN_INSTANCE:String = "GAME_JOIN_INSTANCE";
      
      public static const GAME_LEAVE_INSTANCE:String = "gameLeaveInstance";
      
      public static const GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS:String = "GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS";
      
      public static const GAME_SWITCH_CITY_TO_INSTANCE_SUCCESS:String = "GAME_SWITCH_CITY_TO_INSTANCE_SUCCESS";
      
      public static const GAME_SWITCH_INSTANCE:String = "GAME_SWITCH_INSTANCE";
      
      public static const GAME_SWITCH_INSTANCE_TO_INSTANCE_SUCCESS:String = "GAME_SWITCH_INSTANCE_TO_INSTANCE_SUCCESS";
      
      public static const GAME_SWITCH_CITY_TO_CITY_SERVER:String = "GAME_SWITCH_CITY_TO_CITY_SERVER";
      
      public static const GAME_SWITCH_MAP_SUCCESS_BEFORE_PLAYER_DATA:String = "GAME_SWITCH_MAP_SUCCESS_BEFORE_PLAYER_DATA";
      
      public static const GAME_SWITCH_CITY_TO_PK_SUCCESS:String = "GAME_SWITCH_CITY_TO_PK_SUCCESS";
      
      public static const GAME_SWITCH_PK_TO_CITY_SUCCESS:String = "GAME_SWITCH_PK_TO_CITY_SUCCESS";
      
      public static const GAME_SWITCH_CITY_TO_TD_SUCCESS:String = "GAME_SWITCH_CITY_TO_TD_SUCCESS";
      
      public static const GAME_SWITCH_TD_TO_CITY_SUCCESS:String = "GAME_SWITCH_TD_TO_CITY_SUCCESS";
      
      public static const GAME_SWITCH_COMMON_TO_CITY_SUCCESS:String = "GAME_SWITCH_COMMON_TO_CITY_SUCCESS";
      
      public static const GAME_SWITCH_COMMON_TO_INSTANCE_SUCCESS:String = "GAME_SWITCH_COMMON_TO_INSTANCE_SUCCESS";
      
      public static const GAME_SWITCH_CITY_TO_COMMON_SUCCESS:String = "GAME_SWITCH_CITY_TO_COMMON_SUCCESS";
      
      public static const GAME_SWITCH_INSTANCE_TO_COMMON_SUCCESS:String = "GAME_SWITCH_INSTANCE_TO_COMMON_SUCCESS";
      
      public static const GAME_SCENETYPE_SUCCESS_CHANGE:String = "GAME_SCENETYPE_SUCCESS_CHANGE";
      
      public static const GAME_SWITCH_FAILED:String = "GAME_SWITCH_FAILED";
      
      public static const GAME_ROLE_MOVE:String = "GAME_ROLE_MOVE";
      
      public static const GAME_SKILL_READ:String = "GAME_SKILL_READ";
      
      public static const TEST_SKILL:String = "TEST_SKILL";
      
      public static const GAME_LEARN_SKILL:String = "GAME_LEARN_SKILL";
      
      public static const GAME_FORGET_SKILL:String = "GAME_FORGET_SKILL";
      
      public static const GAME_PLAY_THROW:String = "GAME_PLAY_THROW";
      
      public static const GAME_FLY_HIT:String = "GAME_FLY_HIT";
      
      public static const GAME_PLAY_ATTACT:String = "GAME_PLAY_ATTACT";
      
      public static const GAME_PLAY_HELP:String = "GAME_PLAY_HELP";
      
      public static const GAME_CLOSE_MAPDIALOG:String = "GAME_CLOSE_MAPDIALOG";
      
      public static const GAME_PLAYER_LV_UP:String = "GAME_CLOSE_MAPDIALOG";
      
      public static const BESET_CALL_C:String = "BESET_CALL_C";
      
      public static const UNWEAVE_CALL_C:String = "UNWEAVE_CALL_C";
      
      public static const STARFIT_CALL_C:String = "STARFIT_CALL_C";
      
      public static const SYNTH_STONE_C:String = "SYNTH_STONE_C";
      
      public static const MIDMAP_BTN_CLICKED:String = "MIDMAP_BTN_CLICKED";
      
      public static const PK_PLAYER_ESCAPE:String = "PK_PLAYER_ESCAPE";
      
      public static const SKILL_POINT_CHANGE:String = "SKILL_POINT_CHANGE";
      
      public static const GUIDE_SHOW_UI:String = "SHOW_GUIDE_UI";
      
      public static const GUIDE_CLOSE_UI:String = "GUIDE_CLOSE_UI";
      
      public static const GUIDE_NEXT_SECTION:String = "GUIDE_NEST_SECTION";
      
      public static const GUIDE_CLOSE_TOOPTIP_UI:String = "GUIDE_CLOSE_TOOPTIP_UI";
      
      public static const GUIDE_SEND_STEP:String = "GUIDE_SEND_STEP";
      
      public static const GUIDE_SHOW_UI_TIP:String = "SHOW_GUIDE_UI_TIP";
      
      public static const EVENT_TYPE_MONSTER_DIE:String = "monster_die";
      
      public static const EVENT_TYPE_THROWFLY_ITEMS:String = "throwFlyItem";
      
      public static const GUIDE_SCENE_TIP_TEXT_OVER:String = "GUIDE_SCENE_TIP_TEXT_OVER";
      
      public static const GUIDE_ESC_CLICK:String = "GUIDE_ESC_CLICK";
      
      public static const GUIDE_OPEN_NPC_PANEL:String = "GUIDE_OPEN_NPC_PANEL";
      
      public static const GUIDE_TRIGGER_FINISH:String = "GUIDE_TRIGGER_FINISH";
      
      public static const GUIDE_CLOSE_NPC_PANEL:String = "GUIDE_CLOSE_NPC_PANEL";
      
      public static const GUIDE_CHOOSE_SOUL_BUTTON:String = "GUIDE_CHOOSE_SOUL_BUTTON";
      
      public static const GUIDE_DREAM_CHOOSE_OPEN:String = "GUIDE_DREAM_CHOOSE_OPEN";
      
      public static const GUIDE_DREAM_CHOOSE_SELECT:String = "GUIDE_DREAM_CHOOSE_SELECT";
      
      public static const GUIDE_DREAM_CHOOSE_CLOSE:String = "GUIDE_DREAM_CHOOSE_CLOSE";
      
      public static const GUIDE_DREAM_CHOOSE_SELECT2:String = "GUIDE_DREAM_CHOOSE_SELECT2";
      
      public static const GUIDE_REWARD_BOX_CHOOSE:String = "GUIDE_REWARD_BOX_CHOOSE";
      
      public static const GUIDE_CLOSE_REWARD_PANEL:String = "GUIDE_CLOSE_REWARD_PANEL";
      
      public static const GUIDE_CHOOSE_REWARD_BOX:String = "GUIDE_CHOOSE_REWARD_BOX";
      
      public static const GUIDE_EXIT_PASS:String = "GUIDE_EXIT_PASS";
      
      public static const GUIDE_UPDATA_NPC_PANEL:String = "GUIDE_UPDATA_NPC_PANEL";
      
      public static const GUIDE_OPEN_BACKPACK:String = "GUIDE_OPEN_BACKPACK";
      
      public static const GUIDE_PASS_INSTANCE:String = "GUIDE_PASS_INSTANCE";
      
      public static const GUIDE_OPEN_TASK_PANEL:String = "GUIDE_OPEN_TASK_PANEL";
      
      public static const GUIDE_CLOSE_TASK_PANEL:String = "GUIDE_CLOSE_TASK_PANEL";
      
      public static const GUIDE_LEARN_SKILL:String = "GUIDE_LEARN_SKILL";
      
      public static const GUIDE_EXE_TASK:String = "GUIDE_EXE_TASK";
      
      public static const GUIDE_FINISH_TASK:String = "GUIDE_FINISH_TASK";
      
      public static const GUIDE_OPEN_SOUL_PANEL:String = "GUIDE_OPEN_SOUL_PANEL";
      
      public static const GUIDE_SELECT_SOUL:String = "GUIDE_SELECT_SOUL";
      
      public static const GUIDE_SET_SOUL:String = "GUIDE_SET_SOUL";
      
      public static const GUIDE_CLOSE_SOUL_PANEL:String = "GUIDE_CLOSE_SOUL_PANEL";
      
      public static const GUIDE_SELECT_SKILL:String = "GUIDE_SELECT_SKILL";
      
      public static const GUIDE_CLICK_UP_SKILL:String = "GUIDE_CLICK_UP_SKILL";
      
      public static const GUIDE_CLICK_CONFIRM_UP_SKILL:String = "GUIDE_CLICK_CONFIRM_UP_SKILL";
      
      public static const GUIDE_OPEN_FORGE_PANEL:String = "GUIDE_OPEN_FORGE_PANEL1";
      
      public static const GUIDE_CLICK_SOUL_BTN:String = "GUIDE_CLICK_SOUL_BTN";
      
      public static const GUIDE_SET_SOUL_BOOK:String = "GUIDE_SET_SOUL_BOOK";
      
      public static const GUIDE_CLICK_MAKE_SOUL:String = "GUIDE_CLICK_MAKE_SOUL";
      
      public static const GUIDE_CLOSE_FORGE_PANEL:String = "GUIDE_CLOSE_FORGE_PANEL";
      
      public static const GUIDE_SET_STAR_STONE:String = "GUIDE_SET_STAR_STONE";
      
      public static const GUIDE_CLICK_ADD_STAR:String = "GUIDE_CLICK_ADD_STAR";
      
      public static const GUIDE_OPEN_BACKUP_PANEL:String = "GUIDE_OPEN_BACKUP_PANEL";
      
      public static const GUIDE_BACKUP_CLICK_ITEM:String = "GUIDE_BACKUP_CLICK_ITEM";
      
      public static const GUIDE_CONFIRM_EQUIP_ITEM:String = "GUIDE_CONFIRM_EQUIP_ITEM";
      
      public static const GUIDE_CLOSE_BACKUP_PANEL:String = "GUIDE_CLOSE_BACKUP_PANEL";
      
      public static const GUIDE_OPEN_CHARACTER_PANEL:String = "GUIDE_OPEN_CHARACTER_PANEL";
      
      public static const GUIDE_CLICK_FEED_BTN:String = "GUIDE_CLICK_FEED_BTN";
      
      public static const GUIDE_INPUT_EXP:String = "GUIDE_INPUT_EXP";
      
      public static const GUIDE_CLOSE_FEED_PANEL:String = "GUIDE_CLOSE_CHARACTER_PANEL";
      
      public static const GUIDE_ENTER_GUIDE_SCENE:String = "GUIDE_ENTER_GUIDE_SCENE";
      
      public static const GUIDE_MISSION_COMPLETE:String = "GUIDE_MISSION_COMPLETE";
      
      public static const ADJUST_ITEM_BAG:String = "ADJUST_ITEM_BAG";
      
      public static const EQUIP_SOULBALL:String = "EQUIP_SOULBALL";
      
      public static const TD_JOIN_TD:String = "TD_JOIN_TD";
      
      public static const TD_LEAVE_TD:String = "TD_LEAVE_TD";
      
      public static const GET_COMMENTS:String = "GET_COMMENTS";
      
      public static const ADD_SUPPORT:String = "ADD_SUPPORT";
      
      public static const ADD_COMMENT:String = "ADD_COMMENT";
      
      public static const LOGIN_CREATE_SUCCESS:String = "loginCreateSuccess";
      
      public static const LOGIN_DELETE_SUCCESS:String = "loginDeleteSuccess";
      
      public static const SYSTEM_SET:String = "SYSTEM_SET";
      
      public static const DREAM_PASS:String = "DREAM_PASS";
      
      public static const GAME_POINT_CHANGE:String = "GAME_POINT_CHANGE";
      
      public static const ROLE_SELECT_CHANGE:String = "MONSTER_SELECT_CHANGE";
      
      public static const STORY_TEST:String = "STORY_TEST";
      
      public static const STORY_TEXT_END:String = "STORY_TEXT_END";
      
      public static const STORY_SWITCH_MAP:String = "STORY_SWITCH_MAP";
      
      public static const STORY_MONSTER_DIE:String = "STORY_MONSTER_DIE";
      
      public static const STORY_CLOSE_REWARD:String = "STORY_CLOSE_REWARD";
      
      public static const STORY_MONSTER_LIST:String = "STORY_MONSTER_LIST";
      
      public static const NEW_GUIDE_GUIDE_END:String = "NEW_GUIDE_GUIDE_END";
      
      public static const NEW_GUIDE_CHANGE_SOUL:String = "NEW_GUIDE_CHANGE_SOUL";
      
      public static const NEW_GUIDE_OPEN_FEED_PANEL:String = "NEW_GUIDE_OPEN_FEED_PANEL";
      
      public static const NEW_GUIDE_CLOSE_FEED_PANEL:String = "NEW_GUIDE_CLOSE_FEED_PANEL";
      
      public static const NEW_GUIDE_OPEN_WORLD_MAP:String = "NEW_GUIDE_OPEN_WORLD_MAP";
      
      public static const NEW_GUIDE_CLICK_CITY_BUTTON:String = "NEW_GUIDE_CLICK_CITY_BUTTON";
      
      public static const NEW_GUIDE_FEED_SUCCESS:String = "NEW_GUIDE_FEED_SUCCESS";
      
      public static const NEW_GUIDE_SORT_BACKPACK:String = "NEW_GUIDE_SORT_BACKPACK";
      
      public static const NEW_GUIDE_EQUIP_SOUL_BALL:String = "NEW_GUIDE_EQUIP_SOUL_BALL";
      
      public static const NEW_GUIDE_MAKE_SOUL_COMPLETE:String = "NEW_GUIDE_MAKE_SOUL_COMPLETE";
      
      public static const NEW_GUIDE_CLICK_MERGE_SOUL:String = "NEW_GUIDE_CLICK_MERGE_SOUL";
      
      public static const NEW_GUIDE_OPEN_MAKE_SOUL:String = "NEW_GUIDE_OPEN_MAKE_SOUL";
      
      public static const NEW_GUIDE_CLOSE_MAKE_SOUL:String = "NEW_GUIDE_CLOSE_MAKE_SOUL";
      
      public static const NEW_GUIDE_GPHONE_SOUL_OPEN:String = "NEW_GUIDE_GPHONE_SOUL_OPEN";
      
      public static const NEW_GUIDE_BACKPACK_CLICK_EQUIP:String = "NEW_GUIDE_BACKPACK_CLICK_EQUIP";
      
      public static const DEBUG_KEY_NUM4:String = "DEBUG_KEY_NUM4";
      
      public static const DEBUG_KEY_NUM5:String = "DEBUG_KEY_NUM5";
      
      public static const DEBUG_KEY_NUM6:String = "DEBUG_KEY_NUM6";
      
      public static const DEBUG_KEY_NUM7:String = "DEBUG_KEY_NUM7";
      
      public static const DEBUG_KEY_NUM8:String = "DEBUG_KEY_NUM8";
      
      public static const DEBUG_KEY_NUM9:String = "DEBUG_KEY_NUM9";
      
      public static const NEW_GUIDE_OPEN_HUNTER_SOUL:String = "NEW_GUIDE_OPEN_HUNTER_SOUL";
      
      public static const NEW_GUIDE_CLOSE_HUNTER_SOUL:String = "NEW_GUIDE_CLOSE_HUNTER_SOUL";
      
      public static const NEW_GUIDE_HUNTER_SOUL_ENTER_PASS:String = "NEW_GUIDE_HUNTER_SOUL_ENTER_PASS";
      
      public static const NEW_GUIDE_HUNTER_SOUL_PRESS_START:String = "NEW_GUIDE_HUNTER_SOUL_PRESS_START";
      
      public static const NEW_GUIDE_HUNTER_SOUL_RETURN:String = "NEW_GUIDE_HUNTER_SOUL_RETURN";
      
      public static const NEW_GUIDE_CATCH_SOUL:String = "NEW_GUIDE_CATCH_SOUL";
      
      public static const NEW_GUIDE_OPEN_PALACE:String = "NEW_GUIDE_OPEN_PALACE";
      
      public static const NEW_GUIDE_ClOSE_PALACE:String = "NEW_GUIDE_ClOSE_PALACE";
      
      public static const NEW_GUIDE_OPEN_CATCH_SOUL:String = "NEW_GUIDE_OPEN_CATCH_SOUL";
      
      public static const NEW_GUIDE_OPEN_GIVE_WINE:String = "NEW_GUIDE_OPEN_GIVE_WINE";
      
      public static const NEW_GUIDE_DEAD_IN_PASS:String = "NEW_GUIDE_DEAD_IN_PASS";
      
      public static const NEW_GUIDE_FIGHT_LOADING_CLOSE:String = "NEW_GUIDE_FIGHT_LOADING_CLOSE";
      
      public static const NEW_GUIDE_CATCH_SOUL_ANIMATION_COMPLETE:String = "NEW_GUIDE_CATCH_SOUL_ANIMATION_COMPLETE";
      
      public static const NEW_GUIDE_OPEN_SKILL_PANEL:String = "NEW_GUIDE_OPEN_SKILL_PANEL";
      
      public static const UPDATE_SOUL_INT:String = "update_soul_int";
      
      public static const SHOW_DRUMS:String = "show_drums";
      
      public static const CLICK_ORBMENT_PANEL:String = "Click_Orbment_Panel";
      
      public static const OPEN_ADVENTURE_MAP:String = "OPEN_ADVENTURE_MAP";
      
      public static const OPEN_ACTIVITY:String = "OPEN_ACTIVITY";
      
      public static const CLOSE_ACTIVITY:String = "CLOSE_ACTIVITY";
      
      public static const ORBMENT_GUIDE_END:String = "Orbment_Guide_End";
      
      public static const ADVENTURE_TARGET_CHANGE:String = "ADVENTURE_TARGET_CHANGE";
      
      public static const GUIDE_MC_CLOSE:String = "GUIDE_MC_CLOSE";
      
      public static const GP_REWARD_CHANGE:String = "GP_REWARD_CHANGE";
      
      public static const ADD_CATCH_CONTAINER:String = "ADD_CATCH_CONTAINER";
      
      public static const ADD_EXCHANGE:String = "ADD_EXCHANGE";
      
      public static const ADD_EXCHANGENUM:String = "ADD_EXCHANGENUM";
      
      public static const CHANGE_SOULLOCK:String = "CHANGE_SOULLOCK";
      
      public static const CHANGE_SOULLOCK_STATE:String = "CHANGE_SOULLOCK_STATE";
      
      public static const ADD_TASK:String = "ADD_TASK";
      
      public static const CLOSE_PANEL:String = "CLOSE_PANEL";
      
      public static const NEW_EXCHANGE:String = "NEW_EXCHANGE";
      
      public static const NEW_TASK:String = "NEW_TASK";
      
      public static const NEW_CLOSE_PANEL:String = "NEW_CLOSE_PANEL";
      
      public static const GOLDWEAPON_CLOSE_PANEL:String = "GOLDWEAPON_CLOSE_PANEL";
      
      public static const HURT_HIT_BLOCK:String = "HURT_HIT_BLOCK";
      
      public static const BAD_NAME_NUM:String = "BAD_NAME_NUM";
      
      public static const BATCH_USE:String = "BATCH_USE";
      
      public static const ADVENTURE_MATCH_BATTLE:String = "ADVENTURE_MATCH_BATTLE";
      
      public static const ADVENTURE_BEAST:String = "ADVENTURE_BEAST";
      
      public function GameEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function clone() : Event
      {
         return new GameEvent(type);
      }
   }
}

