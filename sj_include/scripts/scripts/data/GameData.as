package data
{
   import data.mail.MailData;
   import data.passData.ComPassList;
   import data.player.PlayerModel;
   import data.propData.GoodsList;
   import data.propData.NewPropDataList;
   import data.propData.PropChestData;
   import data.propData.PropList;
   import data.propData.WeaponGhostList;
   import data.reward.REWARD_DATA;
   import data.skill.SkillData;
   import data.skill.SkillList;
   import data.soul.SoulModel;
   import errors.SystemError;
   import flash.utils.Dictionary;
   import utils.HashMap;
   
   public class GameData
   {
      
      private static var m_meDataCopy:PlayerData;
      
      public static var g_rewardData:REWARD_DATA;
      
      public static var g_isClassicMode:Boolean;
      
      public static var g_deathFakeRelive:Boolean;
      
      private static var m_rID:int;
      
      private static var m_onlineFriend:int;
      
      private static var m_societyList:HashMap;
      
      public static var g_chestData:PropChestData;
      
      public static var g_fromSceneToHere:int;
      
      public static var g_createTime:int;
      
      public static var g_musicSelect:int;
      
      private static var m_monsterList:MonsterList = new MonsterList();
      
      public static var g_petList:HashMap = new HashMap();
      
      public static var g_sceneDropItemDataList:HashMap = new HashMap();
      
      public static var g_loginType:int = 0;
      
      public static var g_isNewPlayer:Boolean = false;
      
      public static var g_SkillCd:int = 0;
      
      public static var g_CopyCd1:Array = [0,0,0];
      
      public static var g_ActKey:Array = [];
      
      public static var g_preMp:Array = [0,0];
      
      public static var g_KeyNextSkill:Array = [[0,0],[0,0],[0,0],[0,0],[0,0]];
      
      public static var g_nextSkillShoot:Array = [];
      
      public static var g_nextSkillBuff:Array = [];
      
      public static var g_MSStiffSKill:int = 0;
      
      public static var g_ActKeyList2:Array = [];
      
      public static var g_checkSkillCdAddBuff:Array = [0,0];
      
      private static var m_skillList:SkillList = new SkillList();
      
      private static var m_skillKeyBox:HashMap = new HashMap();
      
      private static var m_skillSortList:HashMap = new HashMap();
      
      private static var m_tempSkillList:SkillList = new SkillList();
      
      private static var _m_passKeyBox:HashMap = new HashMap();
      
      private static var _m_dreamKeyBox:HashMap = new HashMap();
      
      private static var _m_vipOpenKeyBox:HashMap = new HashMap();
      
      private static var _m_vipLvKeyBox:HashMap = new HashMap();
      
      private static var _m_limitGroupBox:HashMap = new HashMap();
      
      private static var _m_counterKeyBox:HashMap = new HashMap();
      
      private static var _m_soulList:Array = new Array();
      
      private static var _m_skinItemList:Array = new Array();
      
      private static var _m_comPassList:ComPassList = new ComPassList();
      
      private static var _m_dreamList:Array = new Array();
      
      private static var m_shootList:ShootList = new ShootList();
      
      private static var m_quiverList:HashMap = new HashMap();
      
      private static var m_friendList:HashMap = new HashMap();
      
      private static var m_enemyList:HashMap = new HashMap();
      
      private static var m_blackList:HashMap = new HashMap();
      
      private static var m_recentList:HashMap = new HashMap();
      
      private static var m_newList:HashMap = new HashMap();
      
      private static var m_recList:HashMap = new HashMap();
      
      private static var m_goodsList:GoodsList = new GoodsList();
      
      private static var m_weaponGhostList:WeaponGhostList = new WeaponGhostList();
      
      private static var m_limitItemsList:HashMap = new HashMap();
      
      public static var g_orbmentList:Dictionary = new Dictionary();
      
      private static var m_waitingMessage:HashMap = new HashMap();
      
      public static var g_sceneItemDataList:HashMap = new HashMap();
      
      public static var g_propSerial:Array = [];
      
      public static var g_propCool:HashMap = new HashMap();
      
      public static var g_mailData:MailData = new MailData();
      
      public static var g_weaponMaterial:HashMap = new HashMap();
      
      public static var g_musicList:Array = ["mainUI03","mainUI","mainUI02","riverOfDream"];
      
      private static var g_weaponGhostReward:int = -1;
      
      public static var g_holiday:Boolean = false;
      
      public function GameData()
      {
         super();
         throw new SystemError(SystemError.SYS_ABSTRACT_CLASS);
      }
      
      public static function get holiday() : Boolean
      {
         return g_holiday;
      }
      
      public static function set holiday(param1:Boolean) : void
      {
         g_holiday = param1;
      }
      
      public static function get g_limitGroupBox() : HashMap
      {
         return _m_limitGroupBox;
      }
      
      public static function get g_limitItemsList() : HashMap
      {
         return m_limitItemsList;
      }
      
      public static function get weaponGhostReward() : int
      {
         return g_weaponGhostReward;
      }
      
      public static function set weaponGhostReward(param1:int) : void
      {
         g_weaponGhostReward = param1;
      }
      
      public static function get g_dreamList() : Array
      {
         return _m_dreamList;
      }
      
      public static function get g_comPassList() : ComPassList
      {
         return _m_comPassList;
      }
      
      public static function get g_passKeyBox() : HashMap
      {
         return _m_passKeyBox;
      }
      
      public static function get g_dreamKeyBox() : HashMap
      {
         return _m_dreamKeyBox;
      }
      
      public static function get g_soulList() : Array
      {
         return _m_soulList;
      }
      
      public static function get g_skinItemList() : Array
      {
         return _m_skinItemList;
      }
      
      public static function get g_counterKeyBox() : HashMap
      {
         return _m_counterKeyBox;
      }
      
      public static function get g_soulKeyBox() : HashMap
      {
         return SoulModel.getInstance().getAttrKeyBox();
      }
      
      public static function get g_vipOpenKeyBox() : HashMap
      {
         return _m_vipOpenKeyBox;
      }
      
      public static function get g_vipLvKeyBox() : HashMap
      {
         return _m_vipLvKeyBox;
      }
      
      public static function get g_id() : int
      {
         return PlayerModel.m_id;
      }
      
      public static function set g_id(param1:int) : void
      {
         PlayerModel.m_id = param1;
      }
      
      public static function get g_rID() : int
      {
         return m_rID;
      }
      
      public static function set g_rID(param1:int) : void
      {
         m_rID = param1;
      }
      
      public static function get g_playerList() : PlayerList
      {
         return PlayerModel.m_playerList;
      }
      
      public static function get g_audienceList() : PlayerList
      {
         return PlayerModel.m_audienceList;
      }
      
      public static function get g_monsterList() : MonsterList
      {
         return m_monsterList;
      }
      
      public static function get g_propList() : PropList
      {
         return NewPropDataList.g_propList;
      }
      
      public static function get g_goodsList() : GoodsList
      {
         return m_goodsList;
      }
      
      public static function get g_weaponGhostList() : WeaponGhostList
      {
         return m_weaponGhostList;
      }
      
      public static function get me() : PlayerData
      {
         return PlayerModel.me;
      }
      
      public static function set me(param1:PlayerData) : void
      {
         PlayerModel.me = param1;
      }
      
      public static function get g_skillAll() : SkillList
      {
         return SkillData.skillAll;
      }
      
      public static function get g_skillList() : SkillList
      {
         return m_skillList;
      }
      
      public static function get g_tempSkillList() : SkillList
      {
         return m_tempSkillList;
      }
      
      public static function get g_shootList() : ShootList
      {
         return m_shootList;
      }
      
      public static function get g_skillKeyBox() : HashMap
      {
         return m_skillKeyBox;
      }
      
      public static function get g_skillSortList() : HashMap
      {
         return m_skillSortList;
      }
      
      public static function get quiverList() : HashMap
      {
         return m_quiverList;
      }
      
      public static function get g_friendList() : HashMap
      {
         return m_friendList;
      }
      
      public static function get g_enemyList() : HashMap
      {
         return m_enemyList;
      }
      
      public static function get g_blackList() : HashMap
      {
         return m_blackList;
      }
      
      public static function get g_recentList() : HashMap
      {
         return m_recentList;
      }
      
      public static function get g_newList() : HashMap
      {
         return m_newList;
      }
      
      public static function get g_recList() : HashMap
      {
         return m_recList;
      }
      
      public static function set g_onlineFriend(param1:int) : void
      {
         m_onlineFriend = param1;
      }
      
      public static function get g_onlineFriend() : int
      {
         return m_onlineFriend;
      }
      
      public static function get g_societyList() : HashMap
      {
         return null;
      }
      
      public static function invalidateSocietyList() : void
      {
         m_societyList = null;
      }
      
      public static function get g_waitingMessage() : HashMap
      {
         return m_waitingMessage;
      }
      
      public static function get meDataCopy() : PlayerData
      {
         return m_meDataCopy;
      }
      
      public static function set meDataCopy(param1:PlayerData) : void
      {
         m_meDataCopy = param1;
      }
   }
}

