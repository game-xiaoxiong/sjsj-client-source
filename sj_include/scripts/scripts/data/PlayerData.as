package data
{
   import cfg.Global;
   import cfg.RoleBaseStateCFG;
   import cfg.staticCFG;
   import common.common_define;
   import control.MoneyControl;
   import control.data.PKKingDanData;
   import control.events.DataRoleEvent;
   import data.pet.PetEvent;
   import data.player.PlayerModel;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulSlotData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.events.Event;
   import utils.StringUtil;
   
   public class PlayerData extends RoleData
   {
      
      private var m_rId:int;
      
      private var m_label:String;
      
      private var m_soulName:String;
      
      private var m_modelId:int = 1;
      
      public var atk:int;
      
      public var def:int;
      
      private var m_strength:Number;
      
      private var m_stamina:Number;
      
      private var m_intelligence:Number;
      
      private var m_agile:Number;
      
      public var hit:int;
      
      private var m_knowing:int;
      
      private var m_jouk:int;
      
      public var ten:int;
      
      private var m_token_num:int;
      
      private var m_strictfp:int;
      
      private var m_knowingCrt:int = 4;
      
      private var m_speed:int = 1000;
      
      private var m_physicsAttack:int;
      
      private var m_physicsRecovery:int;
      
      private var m_magicAttack:int;
      
      private var m_magicRecovery:int;
      
      private var m_dexterous:Number = 0;
      
      private var m_siteType:int = 0;
      
      private var m_waterEff:Number = 5;
      
      private var m_fireEff:Number = 6;
      
      private var m_thunderEff:Number = 7;
      
      private var m_poisonEff:Number = 8;
      
      private var m_HPReg:Number;
      
      private var m_MPReg:Number;
      
      private var m_travelerBaseList:Array = [];
      
      private var m_travelerSkillList:Array = [];
      
      private var m_fitHead:int;
      
      private var m_fitNeck:int;
      
      private var m_fitShoulder:int;
      
      private var m_fitBackside:int;
      
      private var m_fitBody:int;
      
      private var m_fitLeg:int;
      
      private var m_fitWaist:int;
      
      private var m_fitHand:int;
      
      private var m_fitFeet:int;
      
      private var m_fitArm:int;
      
      private var m_fitFinger1:int;
      
      private var m_fitFinger2:int;
      
      private var m_headID:int;
      
      private var m_bodyID:int;
      
      private var m_armID:int;
      
      private var m_curArmsID:int;
      
      private var m_stiff:Boolean;
      
      private var m_jump:Boolean;
      
      private var m_framePassTime:int;
      
      private var m_nowExp:int = 0;
      
      private var m_maxExp:int = 0;
      
      private var m_nowVit:int = 0;
      
      private var m_maxVit:int = 0;
      
      private var m_helpCount:uint = 0;
      
      private var m_revievCoin:uint;
      
      private var m_sceneDifficulty:int = 0;
      
      private var m_nowEnergy:int;
      
      private var m_maxEnergy:int;
      
      private var m_woodL:int;
      
      private var m_woodH:int;
      
      private var m_foodL:int;
      
      private var m_foodH:int;
      
      private var m_realySpeed:int;
      
      private var m_titleOption:int;
      
      private var m_titleOptionChanged:Boolean = false;
      
      private var m_soulIntChanged:Boolean = false;
      
      private var m_gamePoint:int;
      
      private var m_vipStatus:int;
      
      private var m_vipLevel:int;
      
      private var m_vipBrooding:int;
      
      private var m_VipSuona:int;
      
      private var m_vipDays:int;
      
      private var m_vipPower:int;
      
      private var m_vipRevival:int;
      
      private var m_vipReward:int;
      
      private var m_vipPetId:int;
      
      private var m_petActivity:int;
      
      private var m_reRwardCount:int = 0;
      
      private var m_daliyMail:int;
      
      public var m_partyName:String = "";
      
      public var mood:String;
      
      public var titles:Array;
      
      public var jumpFlag:Boolean = false;
      
      private var m_skillPoint:int = 0;
      
      public var unionName:String;
      
      public var position:int;
      
      public var isReady:int;
      
      public var pkOrder:int;
      
      public var ringLevel:int;
      
      public var nowRingExp:int;
      
      public var maxRingExp:int = 100;
      
      public var budokaiLevel:int;
      
      public var nowBudokaiExp:int = 100;
      
      public var maxBudokaiExp:int = 200;
      
      public var ringWin:int;
      
      public var ringLose:int;
      
      public var ringDraw:int;
      
      public var ringEscape:int;
      
      public var budokaiWin:int;
      
      public var budoKaiLose:int;
      
      public var budoKaiDraw:int;
      
      public var budoKaiEscape:int;
      
      public var guideStep:int;
      
      public var preventIndulgeTime:int;
      
      private var m_isGhost:Boolean;
      
      private var m_competeLevel:int;
      
      private var m_competeExp:int;
      
      private var m_pkKingValue:int;
      
      private var m_godCampId:int;
      
      private var m_godCampName:String;
      
      private var m_godCampLv:int;
      
      private var m_godCampMemberType:int;
      
      private var m_currentIcon:Array;
      
      private var m_soulInt:int;
      
      private var m_rebirth:int;
      
      public var newYearActReward:int;
      
      public var isNew:int;
      
      private var m_extendAbility:int;
      
      private var m_extendAbilityLevel:int;
      
      private var m_country:int;
      
      private var m_lastLogoutTime:int;
      
      private var m_lastCatchCatSuggestTime:int;
      
      private var m_line:int;
      
      private var m_hasMiss:Boolean;
      
      private var m_hasHitStop:Boolean;
      
      private var m_camp:int;
      
      private var m_maxSoulLevel:int;
      
      private var m_currentSlotData:SoulSlotData;
      
      private var m_currentOrbmentSkill:int;
      
      private var m_sportsTodayScore:int;
      
      private var m_sportsTotalScore:int;
      
      private var m_halloweenExploit:int;
      
      private var m_getHunYuTime:Number;
      
      private var m_iGuanFengState:int;
      
      private var m_superEvolutionType:int;
      
      private var m_awakeLevel:int = -2;
      
      private var m_weaponGhost:Array;
      
      private var m_iTraveler:int;
      
      private var m_fairWinRate:int;
      
      private var m_wheelWinRate:int;
      
      private var m_wheelSoulList:Array = [];
      
      private var m_wheelSoulIndex:int;
      
      private var m_fairRaceSoulList:Array = [];
      
      private var m_fairRaceSoulListState:Array = [];
      
      private var m_fairRaceSoulIndex:int;
      
      private var m_beastWinRate:int;
      
      private var m_isReturn:int;
      
      private var m_bindReward:int;
      
      private var m_isBind:int;
      
      private var m_startStandTime:int;
      
      private var m_curPassTitle:int;
      
      private var m_wheelSportTitle:int;
      
      private var m_emojiId:int;
      
      public function PlayerData()
      {
         super();
         this.m_vipStatus = common_define.VIPS_NONE;
      }
      
      public function get superEvolutionType() : int
      {
         return this.m_superEvolutionType;
      }
      
      public function set wheelSoulIndex(param1:int) : void
      {
         this.m_wheelSoulIndex = param1;
      }
      
      public function get wheelSoulIndex() : int
      {
         return this.m_wheelSoulIndex;
      }
      
      public function set rebirth(param1:int) : void
      {
         this.m_rebirth = param1;
      }
      
      public function get rebirth() : int
      {
         return this.m_rebirth;
      }
      
      public function set beastWinRate(param1:int) : void
      {
         this.m_beastWinRate = param1;
      }
      
      public function get beastWinRate() : int
      {
         return this.m_beastWinRate;
      }
      
      public function set wheelWinRate(param1:int) : void
      {
         this.m_wheelWinRate = param1;
      }
      
      public function get wheelWinRate() : int
      {
         return this.m_wheelWinRate;
      }
      
      public function set fairWinRate(param1:int) : void
      {
         this.m_fairWinRate = param1;
      }
      
      public function get fairWinRate() : int
      {
         return this.m_fairWinRate;
      }
      
      public function set fairRaceSoulListState(param1:Array) : void
      {
         this.m_fairRaceSoulListState = param1;
      }
      
      public function get fairRaceSoulListState() : Array
      {
         return this.m_fairRaceSoulListState;
      }
      
      public function set fairRaceSoulList(param1:Array) : void
      {
         this.m_fairRaceSoulList = param1;
      }
      
      public function get fairRaceSoulList() : Array
      {
         return this.m_fairRaceSoulList;
      }
      
      public function set wheelSoulList(param1:Array) : void
      {
         this.m_wheelSoulList = param1;
      }
      
      public function get wheelSoulList() : Array
      {
         return this.m_wheelSoulList;
      }
      
      public function get currentIcon() : Array
      {
         if(this.m_currentIcon == null)
         {
            this.m_currentIcon = [];
         }
         return this.m_currentIcon;
      }
      
      public function set currentIcon(param1:Array) : void
      {
         this.m_currentIcon = param1;
      }
      
      public function get godCampMemberType() : int
      {
         return this.m_godCampMemberType;
      }
      
      public function set godCampMemberType(param1:int) : void
      {
         this.m_godCampMemberType = param1;
      }
      
      public function get godCampLv() : int
      {
         return this.m_godCampLv;
      }
      
      public function set godCampLv(param1:int) : void
      {
         this.m_godCampLv = param1;
      }
      
      public function get godCampName() : String
      {
         return this.m_godCampName;
      }
      
      public function set godCampName(param1:String) : void
      {
         this.m_godCampName = param1;
      }
      
      public function get godCampId() : int
      {
         return this.m_godCampId;
      }
      
      public function set godCampId(param1:int) : void
      {
         this.m_godCampId = param1;
      }
      
      public function get showGhost() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         for each(_loc3_ in this.m_weaponGhost)
         {
            if(Boolean(_loc3_) && int(_loc3_[2]) > _loc2_)
            {
               _loc1_ = int(_loc3_[0]);
            }
         }
         return _loc1_;
      }
      
      public function set weaponGhost(param1:Array) : void
      {
         this.m_weaponGhost = param1;
         dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_MODEL));
      }
      
      public function get weaponGhost() : Array
      {
         return this.m_weaponGhost;
      }
      
      public function get siteType() : int
      {
         return this.m_siteType;
      }
      
      public function set siteType(param1:int) : void
      {
         this.m_siteType = param1;
      }
      
      public function get hunYuTime() : Number
      {
         return this.m_getHunYuTime;
      }
      
      public function get guanFengState() : int
      {
         return this.m_iGuanFengState;
      }
      
      public function get halloweenExploit() : int
      {
         return this.m_halloweenExploit;
      }
      
      public function get maxSoulLevel() : int
      {
         return this.m_maxSoulLevel;
      }
      
      public function get camp() : int
      {
         return this.m_camp;
      }
      
      public function set camp(param1:int) : void
      {
         this.m_camp = param1;
      }
      
      public function get line() : int
      {
         if(this.id == GameData.g_id)
         {
            return ServerList.lineId;
         }
         return this.m_line;
      }
      
      public function set line(param1:int) : void
      {
         this.m_line = param1;
      }
      
      public function get soulName() : String
      {
         return this.m_soulName;
      }
      
      public function checkActionWhenSwitchSoul() : void
      {
         if(this.actID > 12 && this.actID != 18)
         {
            this.actID = 1;
         }
      }
      
      public function get token_num() : int
      {
         return this.m_token_num;
      }
      
      public function set token_num(param1:int) : void
      {
         this.m_token_num = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_TOKEN_NUM));
      }
      
      public function get gamePoint() : int
      {
         return this.m_gamePoint;
      }
      
      public function set gamePoint(param1:int) : void
      {
         this.m_gamePoint = param1;
      }
      
      public function get reRwardCount() : int
      {
         return this.m_reRwardCount;
      }
      
      public function set reRwardCount(param1:int) : void
      {
         this.m_reRwardCount = param1;
         Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.GAME_POINT_CHANGE,this.m_reRwardCount));
      }
      
      public function get rID() : int
      {
         return this.m_rId;
      }
      
      public function get modelId() : int
      {
         if(this.m_isGhost)
         {
            return common_define.MODEL_GHOST;
         }
         return this.m_modelId;
      }
      
      public function set modelId(param1:int) : void
      {
         if(param1 != this.m_modelId)
         {
            this.m_modelId = param1;
            if(!this.m_isGhost)
            {
               dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_MODEL));
            }
         }
      }
      
      public function set iTraveler(param1:int) : void
      {
         this.m_iTraveler = param1;
      }
      
      public function set travelerBaseList(param1:Array) : void
      {
         this.m_travelerBaseList = param1;
      }
      
      public function set travelerSkillList(param1:Array) : void
      {
         this.m_travelerSkillList = param1;
      }
      
      public function get travelerBaseList() : Array
      {
         return this.m_travelerBaseList;
      }
      
      public function get travelerSkillList() : Array
      {
         return this.m_travelerSkillList;
      }
      
      public function set ghostState(param1:Boolean) : void
      {
         if(this.m_isGhost != param1)
         {
            this.m_isGhost = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_MODEL));
         }
      }
      
      public function set rID(param1:int) : void
      {
         this.m_rId = param1;
      }
      
      public function get lable() : String
      {
         return this.m_label;
      }
      
      public function set lable(param1:String) : void
      {
         this.m_label = param1;
      }
      
      public function get stiff() : Boolean
      {
         if(this.m_hasMiss && !this.m_hasHitStop)
         {
            if(this.m_stiff)
            {
               if(this.m_framePassTime > 150)
               {
                  return true;
               }
               return false;
            }
            return false;
         }
         if(this.pauseTime > 0)
         {
            return false;
         }
         return this.m_stiff;
      }
      
      public function set stiff(param1:Boolean) : void
      {
         this.m_stiff = param1;
      }
      
      public function set jump(param1:Boolean) : void
      {
         this.m_jump = param1;
      }
      
      public function get jump() : Boolean
      {
         return this.m_jump;
      }
      
      public function set framePassTime(param1:int) : void
      {
         this.m_framePassTime = param1;
      }
      
      public function set hasMiss(param1:Boolean) : void
      {
         this.m_hasMiss = param1;
      }
      
      public function set hasHitStop(param1:Boolean) : void
      {
         this.m_hasHitStop = param1;
      }
      
      public function get curArmsID() : int
      {
         return this.m_curArmsID;
      }
      
      public function set curArmsID(param1:int) : void
      {
         this.m_curArmsID = param1;
      }
      
      public function get speed() : int
      {
         return this.m_speed;
      }
      
      public function set speed(param1:int) : void
      {
         super.speedX = param1;
         this.m_speed = param1;
      }
      
      override public function get avatarResId() : int
      {
         if(soulID == 10014)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return 10198;
               case 2:
                  return 10199;
            }
         }
         if(soulID == 10182)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return 101821;
               case 2:
                  return 101822;
            }
         }
         if(soulID == 10405)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return 104051;
               case 2:
                  return 104052;
            }
         }
         var _loc1_:int = this.m_superEvolutionType + (this.m_awakeLevel >= 0 ? 10 : 0);
         if(this.m_awakeLevel < 0)
         {
            if(this.iRevengeStatus > 0)
            {
               _loc1_ += 200;
            }
            if(this.iShieldStatus > 0)
            {
               _loc1_ += 100;
            }
         }
         if(_loc1_ > 99)
         {
            return soulID * 1000 + _loc1_;
         }
         if(_loc1_ > 0)
         {
            return soulID * 100 + _loc1_;
         }
         return soulID;
      }
      
      override public function set isDead(param1:Boolean) : void
      {
         if(isDead == param1)
         {
            return;
         }
         if(param1 == false)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.PLAYER_RELIVE,this.id));
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.PLAYER_DEAD,this));
            if(!(this.actID == RoleBaseStateCFG.DAMAGE_DOWN || this.actID == RoleBaseStateCFG.DEAD || this.actID == RoleBaseStateCFG.DAMAGE_UP))
            {
               if(this.h != 0)
               {
                  this.actID = RoleBaseStateCFG.DAMAGE_DOWN;
               }
               else
               {
                  this.actID = RoleBaseStateCFG.DEAD;
               }
            }
         }
         if(param1)
         {
            this.pauseTime = 0;
            this.addHurtTime = 0;
         }
         super.isDead = param1;
      }
      
      public function set setDead(param1:Boolean) : void
      {
         if(isDead == param1)
         {
            return;
         }
         super.isDead = param1;
      }
      
      public function get vipStatus() : int
      {
         return this.m_vipStatus;
      }
      
      public function set vipStatus(param1:int) : void
      {
         if(this.m_vipStatus == param1)
         {
            return;
         }
         this.m_vipStatus = param1;
         this.m_titleOptionChanged = true;
         if(this.id == GameData.g_id)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.VIP_STATUS_CHANGED));
         }
      }
      
      public function get canGPLevelUp() : Boolean
      {
         return this.m_vipStatus == common_define.VIPS_OPEN || this.m_vipStatus == common_define.VIPS_ONE_DAY;
      }
      
      public function get canGPRelive() : Boolean
      {
         return this.m_vipStatus == common_define.VIPS_OPEN || this.m_vipStatus == common_define.VIPS_ONE_DAY;
      }
      
      public function get IAmGP() : Boolean
      {
         return this.m_vipStatus == common_define.VIPS_OPEN || this.m_vipStatus == common_define.VIPS_ONE_DAY;
      }
      
      public function set competeLevel(param1:int) : void
      {
         this.m_competeLevel = param1;
         if(this.id == GameData.g_id)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_COMPETE_LEVEL));
         }
      }
      
      public function get competeLevel() : int
      {
         return this.m_competeLevel;
      }
      
      public function set competeExp(param1:int) : void
      {
         this.m_competeExp = param1;
         if(this.id == GameData.g_id)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_COMPETE_EXP));
         }
      }
      
      public function get competeExp() : int
      {
         return this.m_competeExp;
      }
      
      public function set pkKingValue(param1:int) : void
      {
         this.m_pkKingValue = param1;
      }
      
      public function get pkKingValue() : int
      {
         return this.m_pkKingValue;
      }
      
      public function get country() : int
      {
         return this.m_country;
      }
      
      public function set country(param1:int) : void
      {
         if(this.m_country != param1)
         {
            this.m_country = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_NATION));
         }
      }
      
      override public function set isTeamleader(param1:int) : void
      {
         param1 = 0;
         if(this.m_isTeamleader == param1)
         {
            return;
         }
         this.m_titleOptionChanged = true;
         super.isTeamleader = param1;
      }
      
      public function get vipLevel() : int
      {
         return this.m_vipLevel;
      }
      
      public function set vipBrooding(param1:int) : void
      {
         this.m_vipBrooding = param1;
      }
      
      public function get vipBrooding() : int
      {
         return this.m_vipBrooding;
      }
      
      public function set vipLevel(param1:int) : void
      {
         if(this.m_vipLevel == param1)
         {
            return;
         }
         this.m_vipLevel = param1;
         this.m_titleOptionChanged = true;
         if(this.id == GameData.g_id)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.VIP_LV_CHANGED));
         }
      }
      
      public function get vipSuona() : int
      {
         return this.m_VipSuona;
      }
      
      public function set vipSuona(param1:int) : void
      {
         this.m_VipSuona = param1;
      }
      
      public function get vipDays() : int
      {
         return this.m_vipDays;
      }
      
      public function set vipDays(param1:int) : void
      {
         this.m_vipDays = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.VIP_DAYS_CHANGED));
      }
      
      public function get vipPower() : int
      {
         return this.m_vipPower;
      }
      
      public function set vipPower(param1:int) : void
      {
         this.m_vipPower = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.VIP_POWER_CHANGED));
      }
      
      public function get vipRevival() : int
      {
         return this.m_vipRevival;
      }
      
      public function set vipRevival(param1:int) : void
      {
         this.m_vipRevival = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.VIP_REVIVAL));
      }
      
      public function get vipReward() : int
      {
         return this.m_vipReward;
      }
      
      public function set vipReward(param1:int) : void
      {
         this.m_vipReward = param1;
         Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.GAME_POINT_CHANGE,this.m_vipReward));
      }
      
      public function get daliyMail() : int
      {
         return this.m_daliyMail;
      }
      
      public function set daliyMail(param1:int) : void
      {
         this.m_daliyMail = param1;
      }
      
      public function get realySpeed() : int
      {
         return this.m_realySpeed;
      }
      
      public function set realySpeed(param1:int) : void
      {
         this.m_realySpeed = param1;
      }
      
      public function get physicsAttack() : int
      {
         return this.m_physicsAttack;
      }
      
      public function set physicsAttack(param1:int) : void
      {
         this.m_physicsAttack = param1;
      }
      
      public function get physicsRecovery() : int
      {
         return this.m_physicsRecovery;
      }
      
      public function set physicsRecovery(param1:int) : void
      {
         this.m_physicsRecovery = param1;
      }
      
      public function get magicAttack() : int
      {
         return this.m_magicAttack;
      }
      
      public function set magicAttack(param1:int) : void
      {
         this.m_magicAttack = param1;
      }
      
      public function get magicRecovery() : int
      {
         return this.m_magicRecovery;
      }
      
      public function set magicRecovery(param1:int) : void
      {
         this.m_magicRecovery = param1;
      }
      
      public function get jouk() : int
      {
         return this.m_jouk;
      }
      
      public function set jouk(param1:int) : void
      {
         this.m_jouk = param1;
      }
      
      public function get knowingCrt() : int
      {
         return this.m_knowingCrt;
      }
      
      public function set knowingCrt(param1:int) : void
      {
         this.m_knowingCrt = param1;
      }
      
      public function get armID() : int
      {
         return this.m_armID;
      }
      
      public function set armID(param1:int) : void
      {
         this.m_armID = param1;
      }
      
      public function get bodyID() : int
      {
         return this.m_bodyID;
      }
      
      public function set bodyID(param1:int) : void
      {
         this.m_bodyID = param1;
      }
      
      public function get headID() : int
      {
         return this.m_headID;
      }
      
      public function set headID(param1:int) : void
      {
         this.m_headID = param1;
      }
      
      public function get fitFinger2() : int
      {
         return this.m_fitFinger2;
      }
      
      public function set fitFinger2(param1:int) : void
      {
         this.m_fitFinger2 = param1;
      }
      
      public function get fitFinger1() : int
      {
         return this.m_fitFinger1;
      }
      
      public function set fitFinger1(param1:int) : void
      {
         this.m_fitFinger1 = param1;
      }
      
      public function get fitArm() : int
      {
         return this.m_fitArm;
      }
      
      public function set fitArm(param1:int) : void
      {
         this.m_fitArm = param1;
      }
      
      public function get fitFeet() : int
      {
         return this.m_fitFeet;
      }
      
      public function set fitFeet(param1:int) : void
      {
         this.m_fitFeet = param1;
      }
      
      public function get fitHand() : int
      {
         return this.m_fitHand;
      }
      
      public function set fitHand(param1:int) : void
      {
         this.m_fitHand = param1;
      }
      
      public function get fitWaist() : int
      {
         return this.m_fitWaist;
      }
      
      public function set fitWaist(param1:int) : void
      {
         this.m_fitWaist = param1;
      }
      
      public function get fitLeg() : int
      {
         return this.m_fitLeg;
      }
      
      public function set fitLeg(param1:int) : void
      {
         this.m_fitLeg = param1;
      }
      
      public function get fitBody() : int
      {
         return this.m_fitBody;
      }
      
      public function set fitBody(param1:int) : void
      {
         this.m_fitBody = param1;
      }
      
      public function get fitBackside() : int
      {
         return this.m_fitBackside;
      }
      
      public function set fitBackside(param1:int) : void
      {
         this.m_fitBackside = param1;
      }
      
      public function get fitShoulder() : int
      {
         return this.m_fitShoulder;
      }
      
      public function set fitShoulder(param1:int) : void
      {
         this.m_fitShoulder = param1;
      }
      
      public function get fitNeck() : int
      {
         return this.m_fitNeck;
      }
      
      public function set fitNeck(param1:int) : void
      {
         this.m_fitNeck = param1;
      }
      
      public function get fitHead() : int
      {
         return this.m_fitHead;
      }
      
      public function set fitHead(param1:int) : void
      {
         this.m_fitHead = param1;
      }
      
      public function get poisonEff() : Number
      {
         return this.m_poisonEff;
      }
      
      public function set poisonEff(param1:Number) : void
      {
         this.m_poisonEff = param1;
      }
      
      public function get thunderEff() : Number
      {
         return this.m_thunderEff;
      }
      
      public function set thunderEff(param1:Number) : void
      {
         this.m_thunderEff = param1;
      }
      
      public function get fireEff() : Number
      {
         return this.m_fireEff;
      }
      
      public function set fireEff(param1:Number) : void
      {
         this.m_fireEff = param1;
      }
      
      public function get waterEff() : Number
      {
         return this.m_waterEff;
      }
      
      public function set waterEff(param1:Number) : void
      {
         this.m_waterEff = param1;
      }
      
      public function get dexterous() : Number
      {
         return this.m_dexterous;
      }
      
      public function set dexterous(param1:Number) : void
      {
         this.m_dexterous = param1;
      }
      
      public function get knowing() : int
      {
         return this.m_knowing;
      }
      
      public function set knowing(param1:int) : void
      {
         this.m_knowing = param1;
      }
      
      public function get strictfp() : int
      {
         return this.m_strictfp;
      }
      
      public function set strictfp(param1:int) : void
      {
         this.m_strictfp = param1;
      }
      
      public function get intelligence() : Number
      {
         return this.m_intelligence;
      }
      
      public function set intelligence(param1:Number) : void
      {
         this.m_intelligence = param1;
      }
      
      public function get agile() : Number
      {
         return this.m_agile;
      }
      
      public function set agile(param1:Number) : void
      {
         this.m_agile = param1;
      }
      
      public function get stamina() : Number
      {
         return this.m_stamina;
      }
      
      public function set stamina(param1:Number) : void
      {
         this.m_stamina = param1;
      }
      
      public function get strength() : Number
      {
         return this.m_strength;
      }
      
      public function set strength(param1:Number) : void
      {
         this.m_strength = param1;
      }
      
      public function get nowExp() : int
      {
         return this.m_nowExp;
      }
      
      public function set nowExp(param1:int) : void
      {
         this.m_nowExp = param1;
         if(this.id == PlayerModel.me.id)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.NOW_EXP_CHANGED));
         }
      }
      
      public function get maxExp() : int
      {
         return this.m_maxExp;
      }
      
      public function set maxExp(param1:int) : void
      {
         if(this.m_maxExp != param1)
         {
            this.m_maxExp = param1;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.NOW_EXP_CHANGED));
         }
      }
      
      public function get nowVit() : int
      {
         return this.m_nowVit;
      }
      
      public function set nowVit(param1:int) : void
      {
         this.m_nowVit = param1;
      }
      
      public function get maxVit() : int
      {
         return this.m_maxVit;
      }
      
      public function set maxVit(param1:int) : void
      {
         this.m_maxVit = param1;
      }
      
      public function get woodL() : int
      {
         return this.m_woodL;
      }
      
      public function get woodH() : int
      {
         return this.m_woodH;
      }
      
      public function get foodL() : int
      {
         return this.m_foodL;
      }
      
      public function get foodH() : int
      {
         return this.m_foodH;
      }
      
      public function get helpCount() : uint
      {
         return this.m_helpCount;
      }
      
      public function set helpCount(param1:uint) : void
      {
         this.m_helpCount = param1;
      }
      
      public function get skillPoint() : int
      {
         return this.m_skillPoint;
      }
      
      public function set skillPoint(param1:int) : void
      {
         this.m_skillPoint = param1;
      }
      
      public function get revievCoin() : uint
      {
         return this.m_revievCoin;
      }
      
      public function set revievCoin(param1:uint) : void
      {
         this.m_revievCoin = param1;
      }
      
      public function get sceneDifficulty() : int
      {
         return this.m_sceneDifficulty;
      }
      
      public function set sceneDifficulty(param1:int) : void
      {
         this.m_sceneDifficulty = param1;
      }
      
      public function get nowEnergy() : int
      {
         return this.m_nowEnergy;
      }
      
      public function set nowEnergy(param1:int) : void
      {
         this.m_nowEnergy = param1;
      }
      
      public function get maxEnergy() : int
      {
         return this.m_maxEnergy;
      }
      
      public function set maxEnergy(param1:int) : void
      {
         this.m_maxEnergy = param1;
      }
      
      public function get lastLogoutTime() : int
      {
         return this.m_lastLogoutTime + 8 * 3600;
      }
      
      override public function set level(param1:int) : void
      {
         if(level == param1)
         {
            return;
         }
         this.titleOptionChanged = true;
         super.level = param1;
         if(Boolean(PlayerModel.me) && this.id == PlayerModel.me.id)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.SOUL_LEVEL_CHANGED,this.slotID));
         }
      }
      
      override public function set actID(param1:int) : void
      {
         param1 = resetActIdByState(param1);
         super.actID = param1;
         if(param1 == 1 || param1 == 4)
         {
            this.m_startStandTime = int(new Date().getTime() / 1000);
         }
      }
      
      override public function set soulID(param1:int) : void
      {
         if(this.soulID == param1)
         {
            return;
         }
         super.soulID = param1;
         if(this.id == PlayerModel.m_id || staticCFG.GameArea == staticCFG.GAME_AREA_PK)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.SOUL_CHANGE,id));
         }
         var _loc2_:PropBaseData = NewPropDataList.g_propList.getProp(this.soulID);
         if(Boolean(_loc2_))
         {
            this.m_soulName = _loc2_.name;
         }
         else
         {
            this.m_soulName = "";
         }
      }
      
      public function set vipPetId(param1:int) : void
      {
         this.m_vipPetId = param1;
         Global.g_LocalEvents.dispatchEvent(new PetEvent(PetEvent.PetChange,id));
      }
      
      public function get vipPetId() : int
      {
         return this.m_vipPetId;
      }
      
      public function set petActivity(param1:int) : void
      {
         if(this.m_petActivity == param1)
         {
            return;
         }
         this.m_petActivity = param1;
         Global.g_LocalEvents.dispatchEvent(new PetEvent(PetEvent.PetStateChange,id));
      }
      
      public function get petActivity() : int
      {
         return this.m_petActivity;
      }
      
      public function get lastCatchCatSuggestTime() : int
      {
         return this.m_lastCatchCatSuggestTime;
      }
      
      public function getTitleAndName(param1:int) : String
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:String = "";
         if(param1 == -1)
         {
            return "<font color=\"#FFFFFF\">" + name + "</font>";
         }
         param1 = 1;
         if(param1 == 2)
         {
            _loc4_ = "<font color=\"#FFFF05\">天下第一虎将</font>\n";
            _loc4_ += "<font color=\"#C3FF4C\">&lt;五虎将联盟&gt;</font>\n";
         }
         if(this.sex == common_define.SEX_MALE)
         {
            _loc4_ += "<font color=\"#00A0E9\">♂ ";
         }
         else
         {
            _loc4_ += "<font color=\"#FF00FF\">♀ ";
         }
         var _loc5_:String = PKKingDanData.instance.getDanName("Name",iDan);
         if(this.id == PlayerModel.m_id)
         {
            _loc4_ = _loc4_ + "</font><font color=\"#FF6600\">" + name;
            _loc4_ = _loc4_ + _loc5_ + "</font>";
         }
         else
         {
            _loc4_ = _loc4_ + "</font><font color=\"#FFFFFF\">" + name;
            _loc4_ = _loc4_ + _loc5_ + "</font>";
         }
         if(this.m_soulName != null && this.m_soulName != "")
         {
            switch(this.soulInt)
            {
               case 100:
                  _loc4_ += "\n<font color=\"#FF00FF\">";
                  break;
               case 98:
                  _loc4_ += "\n<font color=\"#00A0E9\">";
                  break;
               case 96:
                  _loc4_ += "\n<font color=\"#00ff30\">";
                  break;
               default:
                  _loc4_ += "\n<font color=\"#FFFFFF\">";
            }
            if(this.rebirth > 0)
            {
               _loc4_ = _loc4_ + "转·Lv." + this.level + " " + this.getSoulNameNoWuhun(this.m_soulName);
            }
            else
            {
               _loc4_ = _loc4_ + "Lv." + this.level + " " + this.getSoulNameNoWuhun(this.m_soulName);
            }
            _loc4_ += "</font>";
         }
         return _loc4_;
      }
      
      private function getSoulNameNoWuhun(param1:String) : String
      {
         var _loc2_:String = param1;
         return _loc2_.replace(/武魂/g,"");
      }
      
      public function get titleOption() : int
      {
         return this.m_titleOption;
      }
      
      public function set titleOption(param1:int) : void
      {
         if(this.m_titleOption != param1)
         {
            this.m_titleOptionChanged = true;
            this.m_titleOption = param1;
         }
      }
      
      public function get titleOptionChanged() : Boolean
      {
         return this.m_titleOptionChanged;
      }
      
      public function set titleOptionChanged(param1:Boolean) : void
      {
         this.m_titleOptionChanged = param1;
      }
      
      override public function toString() : String
      {
         return "id:" + id + " name:" + name + " x:" + x + " y:" + y + " HP:" + HP + " maxHP:" + maxHP + " MP" + MP + " maxMP" + maxMP + " mapID" + mapID + " 经验：" + this.nowExp + " maxExp" + this.maxExp + "actId:" + actID + "h:" + h + "speed:" + this.speed + " titleOption:" + this.m_titleOption + " mood:" + this.mood + " dir:" + dir + " panelDir:" + panelDir + " ringLevel:" + this.ringLevel + " nowRingExp:" + this.nowRingExp + " maxRingExp:" + this.maxRingExp + " budokaiLevel:" + this.budokaiLevel + " nowBudokaiExp:" + this.nowBudokaiExp + " maxBudokaiExp:" + this.maxBudokaiExp;
      }
      
      private function updateElementEffect() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = this.m_extendAbility;
         _loc2_ = this.m_extendAbilityLevel;
         if(_loc1_ == 0)
         {
            elementBuffEffect = 0;
            elementHurtEffect = 0;
            return;
         }
         elementBuffEffect = SoulAbilityExtend.getInstance().getBuffEff(_loc1_,_loc2_);
         elementHurtEffect = SoulAbilityExtend.getInstance().getHitEff(_loc1_,_loc2_);
      }
      
      private function updateMyAttr(param1:int, param2:int) : void
      {
         if(GameData.g_id != id)
         {
            return;
         }
         switch(param1)
         {
            case common_define.BLUE_BIRD:
               ActivityData.g_birdBlue = param2;
               break;
            case common_define.BLACK_BIRD:
               ActivityData.g_birdBlack = param2;
               break;
            case common_define.RED_BIRD:
               ActivityData.g_birdRed = param2;
               break;
            case common_define.GREEN_BIRD:
               ActivityData.g_birdGreed = param2;
               break;
            case common_define.WHITE_BIRD:
               ActivityData.g_birdWhite = param2;
               break;
            case common_define.YELLOW_BIRD:
               ActivityData.g_birdYellow = param2;
               break;
            case common_define.BIRD_KING:
               ActivityData.g_birdKing = param2;
         }
      }
      
      public function updateAttr(param1:int, param2:int) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         this.updateMyAttr(param1,param2);
         switch(param1)
         {
            case common_define.LV:
               this.level = param2;
               break;
            case common_define.SEX:
               this.sex = param2;
               break;
            case common_define.HP:
               this.HP = param2;
               break;
            case common_define.MP:
               this.MP = param2;
               break;
            case common_define.EXP:
               if(param2 < 0)
               {
                  param2 = 0;
               }
               this.nowExp = param2;
               break;
            case common_define.ATK_ATTR_TYPE:
               break;
            case common_define.VIP:
               this.vipLevel = param2;
               break;
            case common_define.TEAM_LEADER:
               this.isTeamleader = param2;
               break;
            case common_define.WEAPON:
            case common_define.CLOTH:
            case common_define.HORSE:
               break;
            case common_define.SPEED:
               this.speed = param2;
               break;
            case common_define.SOUL:
               this.soulID = param2;
               break;
            case common_define.SLOT:
               this.slotID = param2;
               break;
            case common_define.MAX_HP:
               this.maxHP = param2;
               break;
            case common_define.MAX_MP:
               this.maxMP = param2;
               break;
            case common_define.ATK:
               this.physicsAttack = param2;
               this.magicAttack = param2;
               this.atk = param2;
               break;
            case common_define.DEF:
               this.physicsRecovery = param2;
               this.magicRecovery = param2;
               this.def = param2;
               break;
            case common_define.CRITICAL:
               this.m_knowing = param2;
               break;
            case common_define.PARRY:
               this.jouk = param2;
               break;
            case common_define.TOKEN_NUM:
               this.token_num = param2;
               break;
            case common_define.TEN:
               this.ten = param2;
               break;
            case common_define.HIT:
               this.hit = param2;
               break;
            case common_define.TOTAL_CHARGE:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().chargeGold = param2;
               break;
            case common_define.GOLD:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().gold = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GAME_MONEY));
               break;
            case common_define.BIND_GOLD:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().stamp = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GAME_MONEY));
               break;
            case common_define.TAEL:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().tael = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GAME_MONEY));
               break;
            case common_define.SILVER:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().sycee = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GAME_MONEY));
               break;
            case common_define.MENTAL_METHOD_EXPLOIT:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().exploit = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GAME_MONEY));
               break;
            case common_define.PLAYER_PRESTIGE:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().prestige = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GAME_MONEY));
               break;
            case common_define.BIND_SILVER:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().store = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GAME_MONEY));
               break;
            case common_define.GOLD_BRICK:
               if(id != PlayerModel.me.id)
               {
                  return;
               }
               MoneyControl.getInstance().goldBrick = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_GOLD_BRICK));
               break;
            case common_define.ADVENTURE_WOOD_L:
               this.m_woodL = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ADVENTURE_EXPEND_CHANGE));
               break;
            case common_define.ADVENTURE_FOOD_L:
               this.m_foodL = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ADVENTURE_EXPEND_CHANGE));
               break;
            case common_define.WEAPON_UPGRADE:
            case common_define.CLOTH_UPGRADE:
               break;
            case common_define.CLOTH_HEAD:
               suitHeadId = param2;
               break;
            case common_define.CLOTH_BODY:
               suitSoulId = param2;
               break;
            case common_define.CLOTH_WEAPON:
               suitWeaponId = param2;
               break;
            case common_define.CLOTH_BACK:
               suitBackId = param2;
               break;
            case common_define.CLOTH_SPIRIT:
               this.vipPetId = param2;
               break;
            case common_define.SPIRIT_FOLLOW:
               this.petActivity = param2;
               break;
            case common_define.SOUL_BACKGROUND:
               this.suiteSoulBackground = param2;
               break;
            case common_define.CLOTH_FACE:
               this.suiteFace = param2;
               break;
            case common_define.CLOTH_TROUSERS:
               this.suiteTrousers = param2;
               break;
            case common_define.CLOTH_SHOES:
               this.suiteShoes = param2;
               break;
            case common_define.CLOTH_BACKGROUND:
               this.suiteBackground = param2;
               break;
            case common_define.STR:
               this.strength = param2;
               break;
            case common_define.STA:
               this.stamina = param2;
               break;
            case common_define.DEX:
               this.agile = param2;
               break;
            case common_define.INT:
               this.intelligence = param2;
               break;
            case common_define.VIP_STATUS:
               this.vipStatus = param2;
               break;
            case common_define.PK_LEVEL:
               this.competeLevel = param2;
               break;
            case common_define.NATION:
               this.country = param2;
               break;
            case common_define.CAMP:
               this.camp = param2;
               break;
            case common_define.PKKING_VALUE:
               this.m_pkKingValue = param2;
               break;
            case common_define.REACHED_MAX_LEVEL:
               this.m_maxSoulLevel = param2;
               if(GameData.g_id == this.id)
               {
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.MAX_SOUL_LEVEL_CHANGE));
               }
               break;
            case common_define.SOUL_ABILIT_INDEX:
               this.m_extendAbility = param2;
               this.updateElementEffect();
               break;
            case common_define.SOUL_ABILIT_VALUE:
               this.m_extendAbilityLevel = param2;
               this.updateElementEffect();
               break;
            case common_define.LAST_LOGOUT_TIME:
               this.m_lastLogoutTime = param2;
               if(this.m_lastLogoutTime != 0)
               {
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.LAST_LOGIN_REFRESH));
               }
               break;
            case common_define.HIDE_SUGGEST_TIME:
               this.m_lastCatchCatSuggestTime = param2;
               if(this.m_lastCatchCatSuggestTime != 0)
               {
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CATCH_CAT_SUGGEST_REFRESH));
               }
               break;
            case common_define.FIGHT_CAMP:
               this.social = param2;
               break;
            case common_define.FELL_AXE_CNT:
            case common_define.HEIRLOOM_HAMMER_CNT:
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.KILL_GHOST_AXECOUNT_CHANGED_REFRESH,[param1,param2]));
               break;
            case common_define.ACTIVITY_MAGIC_GUANFENG_STAGE:
               this.m_iGuanFengState = param2;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.GET_HUN_YU_STATE));
               break;
            case common_define.WATER_SOUL:
               if(this.waterProof != param2)
               {
                  this.waterProof = param2;
                  if(this.waterProof > 0)
                  {
                     _loc3_ = Global.g_ResourcesManager.getResXMLObject("propDiyWater");
                     for each(_loc4_ in _loc3_)
                     {
                        if(Boolean(_loc4_) && !(_loc4_ is String))
                        {
                           if(param2 == int(_loc4_["Id"]))
                           {
                              this.waterResId = int(_loc4_["ResId"]);
                              break;
                           }
                        }
                     }
                  }
               }
               break;
            case common_define.SOUL_EXTRA:
               if(this.m_superEvolutionType != param2)
               {
                  this.m_superEvolutionType = param2;
                  this.updateSuitId();
                  this.r_superEvolutionType = param2;
               }
               break;
            case common_define.AWAKE_LEVEL:
               if(this.m_awakeLevel != param2)
               {
                  this.m_awakeLevel = param2;
                  this.updateSuitId();
               }
               break;
            case common_define.AMP:
               this.iCurAMP = param2;
               break;
            case common_define.MAX_AMP:
               this.iMaxAMP = param2;
               break;
            case common_define.SPV:
               this.iCurSPV = param2;
               break;
            case common_define.SPV_MAX:
               this.iMaxSPV = param2;
               break;
            case common_define.SPV_RATE:
               this.iSpvRate = param2;
               break;
            case common_define.BMP:
               this.CurBMP = param2;
               break;
            case common_define.CMP:
               this.curCMP = param2;
               break;
            case common_define.DMP:
               this.curDMP = param2;
               break;
            case common_define.EMP:
               this.curEMP = param2;
               break;
            case common_define.FMP:
               this.curFMP = param2;
               break;
            case common_define.GMP:
               this.curGMP = param2;
               this.m_curGMPTime = 0;
               break;
            case common_define.GMP_STATE:
               this.m_curGMPSTate = param2 == 1;
               break;
            case common_define.REDUCE_ADD_HP_CONSTANT:
               this.hpConstantValue = param2;
               break;
            case common_define.BEAST_SKILL_STATE:
               this.beastSkillState = param2;
               break;
            case common_define.EXTRA_CONSUME_1:
               this.arrowCount = param2;
               break;
            case common_define.SOUL_ACTION_ID:
               this.personalityAction = param2;
               break;
            case common_define.SOUL_ACTION_ID2:
               this.personalityChangeAction = [0,0];
               if(param2 > 0)
               {
                  _loc3_ = Global.g_ResourcesManager.getResXMLObject("propDiyAction");
                  for each(_loc4_ in _loc3_)
                  {
                     if(Boolean(_loc4_) && !(_loc4_ is String))
                     {
                        if(param2 == int(_loc4_["Id"]))
                        {
                           _loc5_ = StringUtil.ToNumberArray(_loc4_["ChangeActId"]);
                           if(Boolean(_loc5_[0]) && _loc5_[0] > 0)
                           {
                              this.personalityChangeAction = [_loc5_[0],_loc5_[1]];
                           }
                           break;
                        }
                     }
                  }
               }
               break;
            case common_define.SOUL_MASK_ID:
               if(this.soulMaskId != param2)
               {
                  this.soulMaskId = param2;
                  dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SOUL_MASK));
               }
               break;
            case common_define.MAX_BMP:
               this.MaxBMP = param2;
               break;
            case common_define.DEITY_WEAPON_ITME:
               this.deityWeaponItem = param2;
               break;
            case common_define.DEITY_WEAPON_QUALITY:
               this.deityWeaponQuality = param2;
               break;
            case common_define.SOUL_HALO_ID:
               if(this.soulHaloId != param2)
               {
                  this.soulHaloId = param2;
                  if(this.soulHaloId > 0)
                  {
                     _loc3_ = Global.g_ResourcesManager.getResXMLObject("propDiyHalo");
                     for each(_loc4_ in _loc3_)
                     {
                        if(Boolean(_loc4_) && !(_loc4_ is String))
                        {
                           if(param2 == int(_loc4_["Id"]))
                           {
                              this.soulHaloResId = int(_loc4_["ResId"]);
                              break;
                           }
                        }
                     }
                  }
               }
               break;
            case common_define.SOUL_FOOT_ID:
               if(this.footId != param2)
               {
                  this.footId = param2;
                  this.leftFootResId = 0;
                  this.rightFootResId = 0;
                  if(this.footId > 0)
                  {
                     _loc3_ = Global.g_ResourcesManager.getResXMLObject("propDiyFoot");
                     for each(_loc4_ in _loc3_)
                     {
                        if(Boolean(_loc4_) && !(_loc4_ is String))
                        {
                           if(param2 == int(_loc4_["Id"]))
                           {
                              this.leftFootResId = int(_loc4_["LeftFootResId"]);
                              this.rightFootResId = int(_loc4_["RightFootResId"]);
                              break;
                           }
                        }
                     }
                  }
               }
               break;
            case common_define.SHIELD_STATUS:
               if(this.iShieldStatus != param2)
               {
                  this.iShieldStatus = param2;
                  this.updateSuitId();
               }
               break;
            case common_define.SHIELD_VAL:
               this.iShieldVal = param2;
               break;
            case common_define.REVENGE_STATUS:
               if(this.iRevengeStatus != param2)
               {
                  this.iRevengeStatus = param2;
                  this.updateSuitId();
               }
               break;
            case common_define.REVENGE_VAL:
               this.iRevenVal = param2;
               break;
            case common_define.PK_DAN_IDX:
               this.iDan = param2;
               break;
            case common_define.CURR_PASS_TITLE:
               this.curPassTitle = param2;
               break;
            case common_define.WHEEL_SPORT_TITLE:
               this.wheelSportTitle = param2;
               break;
            case common_define.EMOJI_VAL:
               this.emojiId = param2;
               break;
            case common_define.SOUL_INT:
               this.soulInt = param2;
               break;
            case common_define.WEAPON_SOUL:
               if(this.weaponSoul != param2)
               {
                  this.weaponSoul = param2;
                  dispatchEvent(new Event("TopPetChange"));
               }
               break;
            case common_define.IS_RETURN:
               this.isReturn = param2;
            case common_define.BUFF_NEW_STORY:
               this.buffNewStory = param2;
         }
      }
      
      public function updateSuitId() : void
      {
         var _loc1_:int = this.m_superEvolutionType + (this.m_awakeLevel >= 0 ? 10 : 0);
         if(iShieldStatus > 0)
         {
            _loc1_ += 100;
         }
         if(iRevengeStatus > 0)
         {
            _loc1_ += 200;
         }
         this.suitBodyId = _loc1_;
      }
      
      public function get currentSlotData() : SoulSlotData
      {
         return this.m_currentSlotData;
      }
      
      public function set currentSlotData(param1:SoulSlotData) : void
      {
         this.m_currentSlotData = param1;
      }
      
      public function get currentOrbmentSkill() : int
      {
         return this.m_currentOrbmentSkill;
      }
      
      public function set currentOrbmentSkill(param1:int) : void
      {
         this.m_currentOrbmentSkill = param1;
         if(Boolean(this.m_currentSlotData))
         {
            this.m_currentSlotData.ball.orbmentSkill = param1;
         }
      }
      
      public function getFashionStr(param1:String) : String
      {
         return param1 + ";" + this.name + ";" + this.level.toString() + ";" + this.sex.toString() + ";" + this.suitHeadId.toString() + "," + this.suiteFace.toString() + "," + this.suitSoulId.toString() + "," + this.suiteTrousers.toString() + "," + this.suitBackId.toString() + "," + this.suitWeaponId.toString() + "," + this.suiteShoes.toString() + "," + this.suiteBackground.toString();
      }
      
      public function get awakeLevel() : int
      {
         return this.m_awakeLevel;
      }
      
      public function get iTraveler() : int
      {
         return this.m_iTraveler;
      }
      
      public function get curPassTitle() : int
      {
         return this.m_curPassTitle;
      }
      
      public function set curPassTitle(param1:int) : void
      {
         this.m_curPassTitle = param1;
         dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_PKKING_DAN));
      }
      
      public function get wheelSportTitle() : int
      {
         return this.m_wheelSportTitle;
      }
      
      public function set wheelSportTitle(param1:int) : void
      {
         this.m_wheelSportTitle = param1;
         dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_PKKING_DAN));
      }
      
      public function get emojiId() : int
      {
         return this.m_emojiId;
      }
      
      public function set emojiId(param1:int) : void
      {
         this.m_emojiId = param1;
      }
      
      public function get startStandTime() : int
      {
         return this.m_startStandTime;
      }
      
      public function set startStandTime(param1:int) : void
      {
         this.m_startStandTime = param1;
      }
      
      public function get soulInt() : int
      {
         return this.m_soulInt;
      }
      
      public function set soulInt(param1:int) : void
      {
         if(this.m_soulInt != param1)
         {
            this.m_soulIntChanged = true;
         }
         this.m_soulInt = param1;
      }
      
      public function get soulIntChanged() : Boolean
      {
         return this.m_soulIntChanged;
      }
      
      public function set soulIntChanged(param1:Boolean) : void
      {
         this.m_soulIntChanged = false;
      }
      
      public function set sportTotalScore(param1:int) : void
      {
         this.m_sportsTotalScore = param1;
      }
      
      public function get sportTotalScore() : int
      {
         return this.m_sportsTotalScore;
      }
      
      public function set isReturn(param1:int) : void
      {
         this.m_isReturn = param1;
      }
      
      public function get isReturn() : int
      {
         return this.m_isReturn;
      }
      
      public function checkInBonFireAction() : Boolean
      {
         return this.actID == RoleBaseStateCFG.BON_FIRE_ACTION || this.actID == RoleBaseStateCFG.BON_FIRE_ACTION + 1 || this.actID == RoleBaseStateCFG.BON_FIRE_ACTION + 2 || this.actID == RoleBaseStateCFG.BON_FIRE_ACTION + 3;
      }
      
      public function set isBind(param1:int) : void
      {
         this.m_isBind = param1;
      }
      
      public function get isBind() : int
      {
         return this.m_isBind;
      }
      
      public function set bindReward(param1:int) : void
      {
         this.m_bindReward = param1;
      }
      
      public function get bindReward() : int
      {
         return this.m_bindReward;
      }
   }
}

