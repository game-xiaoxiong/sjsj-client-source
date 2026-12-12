package event
{
   public class LocalEvent extends ParameterEvent
   {
      
      public static const TIME_CHANGE:String = "TIME_CHANGE";
      
      public static const TIME_CHANGE_DEBUG:String = "TIME_CHANGE_DEBUG";
      
      public static const CHANGE_LINE:String = "CHANGE_LINE";
      
      public static const ROLE_CHANGE_SOCIAL:String = "ROLE_CHANGE_SOCIAL";
      
      public static const NEW_SOCKET_CONNECT:String = "NEW_SOCKET_CONNECT";
      
      public static const CLOSE_OLD_SOCKET:String = "CLOSE_OLD_SOCKET";
      
      public static const CLOSE_ALL_SOCKET:String = "CLOSE_ALL_SOCKET";
      
      public static const INIT_CHAT_DATA:String = "INIT_CHAT_DATA";
      
      public static const LOGON_OUT:String = "LOGON_OUT";
      
      public static const ERRORCFG_EVENT:String = "errorCfgEvent";
      
      public static const UPDATE_GAME_MONEY:String = "updateGameMoney";
      
      public static const UPDATE_GOLD_BRICK:String = "updateGoldBrick";
      
      public static const UPDATE_MENTAL_METHOD_DATA:String = "updateMentalMethodData";
      
      public static const UPDATE_AUCTION_PASS_DATA:String = "UPDATE_AUCTION_PASS_DATA";
      
      public static const PLAYER_SUIT_EQUIP_CHANGE:String = "player_suit_equip_change";
      
      public static const PLAYER_VETERAN_RETURN_CHANGE:String = "player_veteran_return_change";
      
      public static const ACTIVITY_DATA_CHANGE:String = "activity_data_change";
      
      public static const UPDATE_MEATTR_NOWMP:String = "UPDATE_MEATTR_NOWMP";
      
      public static const UPDATE_MEATTR_NOWHP:String = "UPDATE_MEATTR_NOWHP";
      
      public static const BUFF_RELEASE_EXTRA_SKILL:String = "BUFF_RELEASE_EXTRA_SKILL";
      
      public static const BUFF_CHANGE_SKILL:String = "BUFF_CHANGE_SKILL";
      
      public static const UPDATE_S_ATTACK_KEYCODE_DOWN:String = "UPDATA_S_ATTACK_KEYCODE_DOWN";
      
      public static const UPDATE_TOKEN_NUM:String = "updateTokenNum";
      
      public static const UPDATE_TEAM_LEADER:String = "updateTeamLeader";
      
      public static const UPDATE_GAME_PROPS:String = "updateGameProps";
      
      public static const UPDATE_KEY_PANEL_GRID:String = "updateKeyPanelGrid";
      
      public static const SWITCH_INSTANCE_ANIMATION_END:String = "switchInstanceAnimationEnd";
      
      public static const SWITCH_INSTANCE_ANIMATION_MID:String = "switchInstanceAnimationMid";
      
      public static const SWITCH_AREA_ANIMATION_END:String = "switchAreaAnimationEnd";
      
      public static const SCENE_CHANGE:String = "scene_change";
      
      public static const CLOSE_LEAVEWORDPAN:String = "CLOSE_LEAVEWORDPAN";
      
      public static const BROCAST_TEAM_LEADER:String = "brocastTeamleader";
      
      public static const RECIVE_TEXT_MSG:String = "RECIVE_TEXT_MSG";
      
      public static const SOUL_SELECT_ZHAOYUN:String = "SoulSelectZhaoYun";
      
      public static const SOUL_SELECT_SUNSHANGXIANG:String = "SoulSelectSunShangXiang";
      
      public static const SOUL_SELECT_LIUBEI:String = "SoulSelectLiuBei";
      
      public static const SOUL_SKILL_CHANGE:String = "Soul_Skill_Change";
      
      public static const HAS_NEW_MAIL:String = "HAS_NEW_MAIL";
      
      public static const RECEIVE_BACKPACK_BASIC_INFO:String = "RECEIVE_BACKPACK_BASIC_INFO";
      
      public static const RECEIVE_BACKPACK_INFO:String = "RECEIVE_BACKPACK_INFO";
      
      public static const RECEIVE_BASIC_INFO:String = "RECEIVE_BASIC_INFO";
      
      public static const GAMETEXT_EVENT:String = "GAMETEXT_EVENT";
      
      public static const SOUL_CHANGE:String = "SOUL_CHANGE";
      
      public static const VIT_CHANGE:String = "VIT_CHANGE";
      
      public static const COUNTER_ENERGY_CHANGE:String = "counter_energy_change";
      
      public static const ADVENTURE_EXPEND_CHANGE:String = "adventure_expend_change";
      
      public static const MAX_SOUL_LEVEL_CHANGE:String = "MAX_SOUL_LEVEL_CHANGE";
      
      public static const UPDATE_PACKBACK_NUM:String = "updatePackNum";
      
      public static const UPDATE_ACTIVITY_NUM:String = "updateActivityNum";
      
      public static const UPDATE_WAREHOUSE_NUM:String = "updateWarehouseNum";
      
      public static const POOL_SOUL_ITEM_CLICK:String = "POOL_SOUL_ITEM_CLICK";
      
      public static const POOL_SOUL_ITEM_DBCLICK:String = "POOL_SOUL_ITEM_DBCLICK";
      
      public static const POOL_EQUIP_ITEM_CLICK:String = "POOL_EQUIP_ITEM_CLICK";
      
      public static const POOL_EQUIP_ITEM_DBCLICK:String = "POOL_EQUIP_ITEM_DBCLICK";
      
      public static const FEED_ID_SUCESS:String = "FEED_SELF_SUCESS";
      
      public static const NOW_EXP_CHANGED:String = "NOW_EXP_CHANGED";
      
      public static const SOUL_EQUIP_CHANGED:String = "SOUL_EQUIP_CHANGED";
      
      public static const SOUL_SUIT_CHANGE:String = "SOUL_SUIT_CHANGE";
      
      public static const SOUL_LEVEL_CHANGED:String = "SOUL_LEVEL_CHANGED";
      
      public static const SOUL_EQUIP_LOCKED:String = "SOUL_LOCK_EQUIPED";
      
      public static const SOUL_LIST_CHANGED:String = "SOUL_LIST_CHANGED";
      
      public static const SOUL_WAS_CHANGED_BY_SEAL:String = "SOUL_WAS_CHANGED_BY_SEAL";
      
      public static const FEED_SOUL_CONFIRM_NOW:String = "FEED_SOUL_CONFIRM_NOW";
      
      public static const FEED_SOUL_CONFIRM_LATER:String = "FEED_SOUL_CONFIRM_LATER";
      
      public static const GOLD_CHANGED:String = "GOLD_CHANGED";
      
      public static const ORBMENT_CHANGED:String = "ORBMENT_CHANGED";
      
      public static const VIP_STATUS_CHANGED:String = "VIP_STATUS_CHANGED";
      
      public static const PLAYER_SEX_CHANGED:String = "PLAYER_SEX_CHANGED";
      
      public static const VIP_DAYS_CHANGED:String = "VIP_DAYS_CHANGED";
      
      public static const VIP_POWER_CHANGED:String = "VIP_POWER_CHANGED";
      
      public static const VIP_LV_CHANGED:String = "VIP_LV_CHANGED";
      
      public static const VIP_REVIVAL:String = "VIP_REVIVAL";
      
      public static const CLOSE_REVIVAL:String = "CLOSE_REVIVAL";
      
      public static const PK_SHOWPROFILE:String = "PK_SHOWPROFILE";
      
      public static const PK_SHOWOTHERSLOT:String = "PK_SHOWOTHERSLOT";
      
      public static const PK_SWITCHSTATE:String = "PK_SWITCHSTATE";
      
      public static const PK_TIMEOUT_RES:String = "PK_TIMEOUT_RES";
      
      public static const PK_THEEND:String = "PK_THEEND";
      
      public static const PK_SHOWRESULTVIEW:String = "PK_SHOWRESULTVIEW";
      
      public static const PK_VIBRATE:String = "PK_VIBRATE";
      
      public static const PK_SELECTTIMEOUT:String = "PK_SELECTTIMEOUT";
      
      public static const PLAYER_RELIVE:String = "PLAYER_RELIVE";
      
      public static const PLAYER_DEAD:String = "PLAYER_DEAD";
      
      public static const MONSTER_DEAD:String = "MONSTER_DEAD";
      
      public static const SOUL_MAKE_RESULT:String = "SOUL_MAKE_RESULT";
      
      public static const ACHIEVE_GET_REMAIN_TIME:String = "ACHIEVE_GET_REMAIN_TIME";
      
      public static const ACHIEVE_GET_REMAIN_ACT:String = "ACHIEVE_GET_REMAIN_ACT";
      
      public static const ACHIEVE_GET_REMAIN_MED:String = "ACHIEVE_GET_REMAIN_MED";
      
      public static const ACHIEVE_GET_REMAIN_ACH:String = "ACHIEVE_GET_REMAIN_ACH";
      
      public static const ACHIEVE_POINT_UP:String = "ACHIEVE_POINT_UP";
      
      public static const MEDAL_LIST_CHANGED:String = "MEDAL_LIST_CHANGED";
      
      public static const AWARD_CHANGE:String = "AWARD_CHANGE";
      
      public static const REVENANT_HELP:String = "REVENANT_HELP";
      
      public static const QUICKKEY_CHANGED:String = "QUICKKEY_CHANGED";
      
      public static const HUNT_SOUL_LINK_FIGHTSERVER_SUCCESS:String = "HUNT_SOUL_LINK_FIGHTSERVER_SUCCESS";
      
      public static const ROOM_LINK_FIGHTSERVER_SUCCESS:String = "ROOM_LINK_FIGHTSERVER_SUCCESS";
      
      public static const ROOM_MATCH_LINK_FIGHTSERVER_SUCCESS:String = "ROOM_MATCH_LINK_FIGHTSERVER_SUCCESS";
      
      public static const HUNT_SOUL_RETURN_GAME_SERVER:String = "HUNT_SOUL_RETURN_GAME_SERVER";
      
      public static const ROOM_RETURN_GAME_SERVER:String = "ROOM_RETURN_GAME_SERVER";
      
      public static const CONQUER_RESOURCE_LOADING_COMPLETE:String = "CONQUER_RESOURCE_LOADING_COMPLETE";
      
      public static const CONQUER_RETURN:String = "CONQUER_RETURN";
      
      public static const CONQUER_START_GAME:String = "CONQUER_START_GAME";
      
      public static const OPEN_PRACTICE_TOWER:String = "OPEN_PRACTICE_TOWER";
      
      public static const HUNTER_SOUL_ENTER_FAIL:String = "HUNTER_SOUL_ENTER_FAIL";
      
      public static const REWARD_CLICK_ITEM:String = "REWARD_CLICK_ITEM";
      
      public static const REWARD_FLIP_ITEM:String = "REWARD_FLIP_ITEM";
      
      public static const CONQUER_KILLING_ANIMATION_END:String = "CONQUER_KILLING_ANIMATION_END";
      
      public static const REQUEST_LEAVE_PASS:String = "REQUEST_LEAVE_PASS";
      
      public static const TWEEN_SLOW_DOWN_OVER:String = "TWEEN_SLOW_DOWN_OVER";
      
      public static const SLOW_DOWN_ANIMATION_OVER:String = "SLOW_DOWN_ANIMATION_OVER";
      
      public static const EVALUATE_PANEL_CLOSE:String = "EVALUATE_PANEL_CLOSE";
      
      public static const EVALUATE_PANEL_OPEN:String = "EVALUATE_PANEL_OPEN";
      
      public static const TEAM_EVALUATE_PANEL_CLOSE:String = "TEAM_EVALUATE_PANEL_CLOSE";
      
      public static const REWARD_FLYIN_ANIMATION_OVER:String = "REWARD_FLYIN_ANIMATION_OVER";
      
      public static const REWARD_SHUFFLE_ANIMATION_OVER:String = "REWARD_SHUFFLE_ANIMATION_OVER";
      
      public static const GUIDE_SOUL_SELECT_SELECT_SOUL:String = "GUIDE_SOUL_SELECT_SELECT_SOUL";
      
      public static const ADVENTURE_UPDATE_LISET:String = "ADVENTURE_UPDATE_LISET";
      
      public static const UPDATE_COMPETE_LEVEL:String = "UPDATE_COMPETE_LEVEL";
      
      public static const UPDATE_COMPETE_EXP:String = "UPDATE_COMPETE_EXP";
      
      public static const UPDATE_COMPETE_VALUE:String = "UPDATE_COMPETE_VALUE";
      
      public static const UPDATE_ASSIST_FIGHT_CHANGE:String = "UPDATE_ASSIST_FIGHT_CHANGE";
      
      public static const SYS_MARK_BUTTON_CLICK:String = "SYS_MARK_BUTTON_CLICK";
      
      public static const SYS_MARK_PANEL_OPEN:String = "SYS_MARK_PANEL_OPEN";
      
      public static const SYS_MARK_PANEL_CLOSE:String = "SYS_MARK_PANEL_CLOSE";
      
      public static const NEW_GUIDE_OVER:String = "NEW_GUIDE_OVER";
      
      public static const CLOSE_HERO_POST:String = "CLOSE_HERO_POST";
      
      public static const LAST_LOGIN_REFRESH:String = "LAST_LOGIN_REFRESH";
      
      public static const CATCH_CAT_SUGGEST_REFRESH:String = "CATCH_CAT_SUGGEST_REFRESH";
      
      public static const LOTTERY_RESPONSE:String = "LOTTERY_RESPONSE";
      
      public static const LOTTERY_RESPONSE_SOULSOLVING:String = "LOTTERY_RESPONSE_SOULSOLVING";
      
      public static const LOTTERY_RESPONSE_GOLDWEAPONRISE:String = "LOTTERY_RESPONSE_GOLDWEAPONRISE";
      
      public static const TASK_REFRESH_FUNCTION:String = "TASK_REFRESH_FUNCTION";
      
      public static const SPORTS_SCORE_CHANGE:String = "SPORTS_SCORE_CHANGE";
      
      public static const RECEIVE_SPORTS_ADVENTURE_DATA:String = "RECEIVE_SPORTS_ADVENTURE_DATA";
      
      public static const RECEIVE_SPORTS_ADVENTURE_REWARD:String = "RECEIVE_SPORTS_ADVENTURE_REWARD";
      
      public static const FASHION_CHANGED:String = "FASHION_CHANGED";
      
      public static const FLASH_SO_POPUP:String = "FLASH_SO_POPUP";
      
      public static const FLASH_SO_CLOSE:String = "FLASH_SO_CLOSE";
      
      public static const LINK_CHATSERVER_SUCCESS:String = "LINK_CHATSERVER_SUCCESS";
      
      public static const KILL_GHOST_CUTDOWN_TREES_SUCCESS:String = "KILL_GHOST_CUTDOWN_TREES_SUCCESS";
      
      public static const KILL_GHOST_AXECOUNT_CHANGED_REFRESH:String = "KILL_GHOST_AXECOUNT_CHANGED_REFRESH";
      
      public static const HALLOWEEN_EXPLOIT_CHANGED:String = "HALLOWEEN_EXPLOIT_CHANGED";
      
      public static const MENGHUOCITY_OPEN_BOX_SUCCESS:String = "MENGHUOCITY_OPEN_BOX_SUCCESS";
      
      public static const MENGHUOCITY_DEFEAT_TRUE_GAID:String = "MENGHUOCITY_DEFEAT_TRUE_GAID";
      
      public static const CHANGE_CHANNEL:String = "CHANGE_CHANNEL";
      
      public static const GET_HUN_YU_TIME:String = "GET_HUN_YU_TIME";
      
      public static const GET_HUN_YU_STATE:String = "GET_HUN_YU_STATE";
      
      public static const CHANGE_AMP:String = "CHANGE_AMP";
      
      public static const CHANGE_SPV:String = "CHANGE_SPV";
      
      public static const KONGMING_LATERN_SHOWMOVIE:String = "Kongming_Latern_ShowMovie";
      
      public static const WEAPON_GHOST_BAG_CHANGE:String = "WeaponGhostBagChange";
      
      public static const WEAPON_GHOST_SEARCH_TIMES:String = "WeaponGhostSearchTimes";
      
      public static const QIHUN_ITEM_COUNT_UPDATE:String = "QiHunItemCountUpdate";
      
      public static const WEAPON_GHOST_SEARCH_RESULT:String = "WeaponGhostSearchResult";
      
      public static const CHECK_OUT_CHEAT:String = "CheckoutCheat";
      
      public static const CHANGE_TRAVELER:String = "CHANGE_TRAVELER";
      
      public static const CHANGE_TRAVELER_WASH:String = "CHANGE_TRAVELER_WASH";
      
      public static const CHANGE_TRAVELER_REVENGE:String = "CHANGE_TRAVELER_REVENGE";
      
      public static const UPDATE_KINGDOM_INFO:String = "UPDATE_KINGDOM_INFO";
      
      public static const UPDATE_OLD_PLAYER_SING:String = "UPDATE_OLD_PLAYER_SING";
      
      public static const GODCAMP_ACTIVITY_CLICK:String = "GODCAMP_ACTIVITY_CLICK";
      
      public static const SUBPAGE_CLOSE:String = "SUBPAGE_CLOSE";
      
      public static const SOULSKIN_CHANGED:String = "SOULSKIN_CHANGED";
      
      public static const AUCTION_PANEL_CLOSE:String = "AUCTION_PANEL_CLOSE";
      
      public static const AUCTION_GOODS_UPDATE:String = "AUCTION_GOODS_UPDATE";
      
      public static const TEAM_MEMBER_RELATION_UPDATE:String = "TEAM_MEMBER_RELATION_UPDATE";
      
      public static const GET_RELATION_REWARD_UPDATE:String = "GET_RELATION_REWARD_UPDATE";
      
      public static const SELECT_PASS_GRID_UPDATE:String = "SELECT_PASS_GRID_UPDATE";
      
      public static const TEAM_LEADER_NAME_UPDATE:String = "TEAM_LEADER_NAME_UPDATE";
      
      public static const SELECT_SECT_GRID_UPDATE:String = "SELECT_SECT_GRID_UPDATE";
      
      public static const SELECT_SOUL_HEAD_GRID_UPDATE:String = "SELECT_SOUL_HEAD_GRID_UPDATE";
      
      public static const WIND_CLOUD_REWARD_UPDATE:String = "WIND_CLOUD_REWARD_UPDATE";
      
      public static const ACHIEVE_BACK_UPDATE:String = "ACHIEVE_BACK_UPDATE";
      
      public static const SOUL_CUR_SLOT_CHANGE:String = "SOUL_CUR_SLOT_CHANGE";
      
      public static const DRIG_BOTTLE:String = "DRIG_BOTTLE";
      
      public static const DRIG_BOTTLE_OPEN:String = "DRIG_BOTTLE_OPEN";
      
      public function LocalEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

