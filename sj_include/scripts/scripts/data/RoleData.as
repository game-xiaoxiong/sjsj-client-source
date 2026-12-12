package data
{
   import cfg.Global;
   import cfg.RoleBaseStateCFG;
   import cfg.staticCFG;
   import control.buff.IBuffContainer;
   import control.events.DataRoleEvent;
   import data.baseData.RolePosData;
   import data.soul.DeityWeaponXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSkinData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class RoleData extends EventDispatcher implements IroleData
   {
      
      private var m_objId:int;
      
      private var m_id:int;
      
      private var m_name:String;
      
      private var m_oldName:String;
      
      private var m_oldNameArr:Array;
      
      private var m_oldNameTime:int;
      
      private var m_account:String;
      
      private var m_sex:int = -1;
      
      private var m_level:int;
      
      protected var m_social:int;
      
      private var m_bioTypeID:int;
      
      private var m_classID:int;
      
      private var m_soulId:int;
      
      private var m_soulXmlData:SoulSlotXmlData;
      
      private var m_slotId:int;
      
      private var m_HP:Number = -1;
      
      private var m_MP:Number = 0;
      
      private var m_maxHP:Number = 0;
      
      private var m_maxMP:Number = 0;
      
      private var m_x:Number = 0;
      
      private var m_y:Number = 0;
      
      private var m_h:Number = 0;
      
      private var m_backup_x:Number;
      
      private var m_backup_y:Number;
      
      private var m_backup_h:Number;
      
      private var m_desPos:RolePosData;
      
      private var m_nextPos:RolePosData;
      
      private var m_findPath:Array;
      
      private var m_speedX:Number = 0;
      
      private var m_speedY:Number = 0;
      
      private var m_speedZ:Number = 0;
      
      private var m_dir:int;
      
      private var m_panelDir:int = 1;
      
      private var m_mapID:int;
      
      private var m_actID:int;
      
      private var m_curSkillID:int;
      
      private var m_curSkillGroup:int;
      
      private var m_bTest:Boolean = false;
      
      private var m_pauseTime:int;
      
      private var m_buffActId:int;
      
      private var m_buffSuitId:int;
      
      private var m_buffSoulId:int;
      
      private var m_bodyEndure:int = 0;
      
      private var m_walkLimit:int = 0;
      
      private var m_lockAction:int = 0;
      
      private var m_lockDefAction:int = 0;
      
      private var m_pauseAction:int = 0;
      
      private var m_actionLimits:Dictionary;
      
      private var m_skillLimits:Dictionary;
      
      private var m_rid:int = 0;
      
      private var m_online:Boolean = true;
      
      private var m_jumpSpeedX:Number = 0;
      
      private var m_buffContainer:IBuffContainer;
      
      private var m_currentColorBuffID:int = -1;
      
      private var m_currentStrokeBuffID:int = -1;
      
      private var m_isRemoveFromStage:Boolean;
      
      private var m_skillReleaseX:int;
      
      private var m_skillReleaseY:int;
      
      private var m_nameHeight:int = -1;
      
      private var m_isDead:Boolean;
      
      private var m_moveSpeedX:int;
      
      private var m_moveSpeedY:int;
      
      private var m_isRiding:Boolean;
      
      private var m_isChangeHeight:Boolean;
      
      private var m_isRideWater:Boolean;
      
      private var m_suitBodyId:int;
      
      private var m_suitWeaponId:int;
      
      private var m_suitHeadId:int;
      
      private var m_suitBackId:int;
      
      private var m_suitSoulId:int = 0;
      
      private var m_suiteSoulBackground:int = 0;
      
      private var m_elementBuffEffect:int;
      
      private var m_elementHurtEffect:int;
      
      private var m_suiteFace:int = 0;
      
      private var m_suiteTrousers:int = 0;
      
      private var m_suiteShoes:int = 0;
      
      private var m_suiteBackground:int = 0;
      
      private var m_teamState:int;
      
      private var m_vibrateX:int;
      
      private var m_vibrateY:int;
      
      protected var m_isTeamleader:int;
      
      private var m_xRange:int;
      
      private var m_yRange:int;
      
      private var m_addHurtTime:int;
      
      private var m_isReal:Boolean = true;
      
      private var m_waterProof:int;
      
      public var waterResId:int;
      
      protected var m_weaponSoul:int;
      
      private var m_iCurAMP:int;
      
      private var m_iMaxAMP:int = 100;
      
      private var m_iCurBMP:int;
      
      private var m_curCMP:int;
      
      private var m_curDMP:int;
      
      private var m_curEMP:int;
      
      private var m_curFMP:int;
      
      private var m_curGMP:int;
      
      public var m_curGMPTime:int;
      
      public var m_curGMPSTate:Boolean;
      
      public var r_superEvolutionType:int;
      
      public var m_curFMPTime:int;
      
      private var m_iMaxBMP:int;
      
      private var m_iCurSPV:int;
      
      private var m_iMaxSPV:int;
      
      private var m_iSpvRate:int;
      
      private var m_iShieldStatus:int = 0;
      
      private var m_iShieldVal:int = 100;
      
      private var m_iRevengeStatus:int = 0;
      
      private var m_iRevenVal:int = 0;
      
      private var m_iDan:int;
      
      private var m_skinItem:int;
      
      private var m_skinSuit:int;
      
      private var m_deityWeaponItem:int;
      
      private var m_deityWeaponQuality:int;
      
      private var m_weaponSuitId:int;
      
      private var m_credit:int = 100;
      
      private var m_assistFight:int = 0;
      
      private var m_advRewardCount:int = 0;
      
      private var m_isRunStart:Boolean;
      
      private var m_isRunning:Boolean;
      
      private var m_isRunTrun:Boolean;
      
      private var m_isRunStop:Boolean;
      
      private var m_isTurn:Boolean;
      
      private var m_finishTurn:Boolean;
      
      private var m_arrowCount:int;
      
      private var m_buffNewStory:int;
      
      private var m_beastSkillState:int;
      
      public var isEditor:Boolean;
      
      public var hpConstantValue:int;
      
      private var m_maxDis:int = 0;
      
      private var m_point:Point;
      
      private var m_spySort:int;
      
      private var m_spyRecall:int;
      
      public var footStep:int;
      
      public var footStepFrame:int;
      
      public var personalityAction:int;
      
      public var personalityChangeAction:Array = [0,0];
      
      public var soulMaskId:int;
      
      public var footId:int;
      
      public var leftFootResId:int;
      
      public var rightFootResId:int;
      
      public var soulHaloId:int;
      
      public var soulHaloResId:int;
      
      public var noForceSysMove:Boolean;
      
      private var m_curSkillSuit:int = -1;
      
      public var buffChangeAct:Array;
      
      private var m_startTime:Number = 0;
      
      public function RoleData()
      {
         super();
         this.m_actionLimits = new Dictionary();
         this.m_skillLimits = new Dictionary();
         this.x = 0;
         this.y = 0;
         this.h = 0;
      }
      
      public function get beastSkillState() : int
      {
         return this.m_beastSkillState;
      }
      
      public function set beastSkillState(param1:int) : void
      {
         if(this.m_beastSkillState == param1)
         {
            return;
         }
         this.m_beastSkillState = param1;
      }
      
      public function get buffNewStory() : int
      {
         return this.m_buffNewStory;
      }
      
      public function set buffNewStory(param1:int) : void
      {
         this.m_buffNewStory == param1;
      }
      
      public function get arrowCount() : int
      {
         return this.m_arrowCount;
      }
      
      public function set arrowCount(param1:int) : void
      {
         if(this.m_arrowCount == param1)
         {
            return;
         }
         this.m_arrowCount = param1;
         if(this.m_arrowCount < 0)
         {
            this.m_arrowCount = 0;
         }
         if(this.id == GameData.g_id)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_MEATTR_NOWMP));
         }
      }
      
      public function get credit() : int
      {
         return this.m_credit;
      }
      
      public function set credit(param1:int) : void
      {
         this.m_credit = param1;
      }
      
      public function get assistFight() : int
      {
         return this.m_assistFight;
      }
      
      public function set assistFight(param1:int) : void
      {
         this.m_assistFight = param1;
      }
      
      public function get advRewardCount() : int
      {
         return this.m_advRewardCount;
      }
      
      public function set advRewardCount(param1:int) : void
      {
         this.m_advRewardCount = param1;
      }
      
      public function get waterProof() : int
      {
         return this.m_waterProof;
      }
      
      public function set waterProof(param1:int) : void
      {
         this.m_waterProof = param1;
      }
      
      public function get isRideWater() : Boolean
      {
         return this.m_isRideWater;
      }
      
      public function set isRideWater(param1:Boolean) : void
      {
         this.m_isRideWater = param1;
      }
      
      public function get elementHurtEffect() : int
      {
         return this.m_elementHurtEffect;
      }
      
      public function set elementHurtEffect(param1:int) : void
      {
         this.m_elementHurtEffect = param1;
      }
      
      public function get elementBuffEffect() : int
      {
         return this.m_elementBuffEffect;
      }
      
      public function set elementBuffEffect(param1:int) : void
      {
         if(this.m_elementBuffEffect == param1)
         {
            return;
         }
         dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_REMOVE_ELEMENT));
         this.m_elementBuffEffect = param1;
         dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_ADD_ELEMENT));
      }
      
      public function get suiteBackground() : int
      {
         return this.m_suiteBackground;
      }
      
      public function set suiteBackground(param1:int) : void
      {
         if(param1 != this.m_suiteBackground)
         {
            this.m_suiteBackground = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_BACKGROUND));
         }
      }
      
      public function get suiteShoes() : int
      {
         return this.m_suiteShoes;
      }
      
      public function set suiteShoes(param1:int) : void
      {
         if(param1 != this.m_suiteShoes)
         {
            this.m_suiteShoes = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_SHOES));
         }
      }
      
      public function get suiteTrousers() : int
      {
         return this.m_suiteTrousers;
      }
      
      public function set suiteTrousers(param1:int) : void
      {
         if(param1 != this.m_suiteTrousers)
         {
            this.m_suiteTrousers = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_TROUSERS));
         }
      }
      
      public function get suiteFace() : int
      {
         return this.m_suiteFace;
      }
      
      public function set suiteFace(param1:int) : void
      {
         if(param1 != this.m_suiteFace)
         {
            this.m_suiteFace = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_FACE));
         }
      }
      
      public function get suiteSoulBackground() : int
      {
         return this.m_suiteSoulBackground;
      }
      
      public function set suiteSoulBackground(param1:int) : void
      {
         if(param1 != this.m_suiteSoulBackground)
         {
            this.m_suiteSoulBackground = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_SOULBACKGROUNG));
         }
      }
      
      public function get isRiding() : Boolean
      {
         return this.m_isRiding;
      }
      
      public function set isRiding(param1:Boolean) : void
      {
         this.m_isRiding = param1;
      }
      
      public function get isChangeHeight() : Boolean
      {
         return this.m_isChangeHeight;
      }
      
      public function set isChangeHeight(param1:Boolean) : void
      {
         this.m_isChangeHeight = param1;
      }
      
      public function get moveSpeedX() : int
      {
         return this.m_moveSpeedX;
      }
      
      public function set moveSpeedX(param1:int) : void
      {
         this.m_moveSpeedX = param1;
      }
      
      public function get moveSpeedY() : int
      {
         return this.m_moveSpeedY;
      }
      
      public function set moveSpeedY(param1:int) : void
      {
         this.m_moveSpeedY = param1;
      }
      
      public function get isDead() : Boolean
      {
         return this.m_isDead;
      }
      
      public function set isDead(param1:Boolean) : void
      {
         this.m_isDead = param1;
      }
      
      public function get isTeamleader() : int
      {
         return this.m_isTeamleader;
      }
      
      public function set isTeamleader(param1:int) : void
      {
         this.m_isTeamleader = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.BROCAST_TEAM_LEADER));
      }
      
      public function get nameHeight() : int
      {
         return this.m_nameHeight;
      }
      
      public function set nameHeight(param1:int) : void
      {
         this.m_nameHeight = param1;
      }
      
      public function get skillReleaseY() : int
      {
         return this.m_skillReleaseY;
      }
      
      public function set skillReleaseY(param1:int) : void
      {
         this.m_skillReleaseY = param1;
      }
      
      public function get skillReleaseX() : int
      {
         return this.m_skillReleaseX;
      }
      
      public function set skillReleaseX(param1:int) : void
      {
         this.m_skillReleaseX = param1;
      }
      
      public function get isRemoveFromStage() : Boolean
      {
         return this.m_isRemoveFromStage;
      }
      
      public function set isRemoveFromStage(param1:Boolean) : void
      {
         this.m_isRemoveFromStage = param1;
      }
      
      public function get jumpSpeedX() : Number
      {
         return this.m_jumpSpeedX;
      }
      
      public function set jumpSpeedX(param1:Number) : void
      {
         this.m_jumpSpeedX = param1;
      }
      
      public function get currentStrokeBuffID() : int
      {
         return this.m_currentStrokeBuffID;
      }
      
      public function set currentStrokeBuffID(param1:int) : void
      {
         this.m_currentStrokeBuffID = param1;
      }
      
      public function get currentColorBuffID() : int
      {
         return this.m_currentColorBuffID;
      }
      
      public function set currentColorBuffID(param1:int) : void
      {
         this.m_currentColorBuffID = param1;
      }
      
      public function get buffContainer() : IBuffContainer
      {
         return this.m_buffContainer;
      }
      
      public function set buffContainer(param1:IBuffContainer) : void
      {
         this.m_buffContainer = param1;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function set id(param1:int) : void
      {
         this.m_id = param1;
      }
      
      public function get name() : String
      {
         return this.m_name;
      }
      
      public function set name(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function get oldName() : String
      {
         return this.m_oldName;
      }
      
      public function set oldName(param1:String) : void
      {
         this.m_oldName = param1;
      }
      
      public function get oldNameArr() : Array
      {
         return this.m_oldNameArr;
      }
      
      public function set oldNameArr(param1:Array) : void
      {
         this.m_oldNameArr = param1;
      }
      
      public function get oldNameTime() : int
      {
         return this.m_oldNameTime;
      }
      
      public function set oldNameTime(param1:int) : void
      {
         this.m_oldNameTime = param1;
      }
      
      public function get account() : String
      {
         return this.m_account;
      }
      
      public function set account(param1:String) : void
      {
         this.m_account = param1;
      }
      
      public function get sex() : int
      {
         return this.m_sex;
      }
      
      public function set sex(param1:int) : void
      {
         if(this.m_sex != param1)
         {
            this.m_sex = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_FACE));
         }
      }
      
      public function get level() : int
      {
         return this.m_level;
      }
      
      public function set level(param1:int) : void
      {
         this.m_level = param1;
      }
      
      public function get social() : int
      {
         return this.m_social;
      }
      
      public function set social(param1:int) : void
      {
         if(this.m_social != param1)
         {
            this.m_social = param1;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.ROLE_CHANGE_SOCIAL,this.m_id));
         }
      }
      
      public function set bioTypeID(param1:int) : void
      {
         this.m_bioTypeID = param1;
      }
      
      public function get bioTypeID() : int
      {
         return this.m_bioTypeID;
      }
      
      public function get classID() : int
      {
         return this.m_classID;
      }
      
      public function set classID(param1:int) : void
      {
         this.m_classID = param1;
      }
      
      public function get soulID() : int
      {
         return this.m_soulId;
      }
      
      public function set soulID(param1:int) : void
      {
         if(this.m_soulId == param1)
         {
            return;
         }
         this.m_soulId = param1;
         this.m_soulXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(this.soulID);
         dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SOUL));
      }
      
      public function set skinItem(param1:int) : void
      {
         var _loc2_:SoulSkinData = null;
         var _loc3_:int = 0;
         this.m_skinItem = param1;
         this.m_skinSuit = 0;
         if(this.m_skinItem > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < GameData.g_skinItemList.length)
            {
               _loc2_ = GameData.g_skinItemList[_loc3_];
               if(this.m_skinItem == _loc2_.propId)
               {
                  this.m_skinSuit = _loc2_.suitId;
                  break;
               }
               _loc3_++;
            }
         }
         dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_BODY));
      }
      
      public function get skinItem() : int
      {
         return this.m_skinItem;
      }
      
      public function set deityWeaponItem(param1:int) : void
      {
         var _loc2_:DeityWeaponXmlData = null;
         if(this.m_deityWeaponItem != param1)
         {
            this.m_deityWeaponItem = param1;
            this.m_weaponSuitId = 0;
            if(this.m_deityWeaponItem > 0)
            {
               _loc2_ = SoulModel.getInstance().getDeityWeapon().getValue(this.m_deityWeaponItem);
               if(Boolean(_loc2_))
               {
                  this.m_weaponSuitId = _loc2_.suitId;
               }
            }
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_DEITY_WEAPON));
         }
      }
      
      public function get deityWeaponItem() : int
      {
         return this.m_deityWeaponItem;
      }
      
      public function set deityWeaponQuality(param1:int) : void
      {
         if(this.m_deityWeaponQuality != param1)
         {
            this.m_deityWeaponQuality = param1;
         }
      }
      
      public function get deityWeaponQuality() : int
      {
         return this.m_deityWeaponQuality;
      }
      
      public function get weaponSuitId() : int
      {
         return this.m_weaponSuitId;
      }
      
      public function set slotID(param1:int) : void
      {
         this.m_slotId = param1;
      }
      
      public function get slotID() : int
      {
         return this.m_slotId;
      }
      
      public function get HP() : Number
      {
         return this.m_HP;
      }
      
      public function set HP(param1:Number) : void
      {
         var param:Number = param1;
         try
         {
            if(this.m_HP != param)
            {
               this.m_HP = param;
               this.dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_HP));
               if(this.m_id == GameData.g_id)
               {
                  Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_MEATTR_NOWHP));
               }
            }
         }
         catch(e:Error)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHECK_OUT_CHEAT,["函数为空",2]));
         }
      }
      
      public function get MP() : Number
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc1_:int = this.soulID;
         if(_loc1_ != 0)
         {
            _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc1_);
            switch(_loc2_.mpMode)
            {
               case 1:
                  return this.m_iCurBMP;
               case 2:
                  return this.m_curDMP;
               case 3:
                  if(this.r_superEvolutionType == 1)
                  {
                     return this.m_curEMP;
                  }
                  if(this.r_superEvolutionType == 2)
                  {
                     return this.m_curFMP;
                  }
                  return this.m_MP;
            }
         }
         return this.m_MP;
      }
      
      public function set MP(param1:Number) : void
      {
         if(this.m_MP == param1)
         {
            return;
         }
         this.m_MP = param1;
         if(this.m_MP < 0)
         {
            this.m_MP = 0;
         }
         if(this.id == GameData.g_id)
         {
            GameData.g_preMp = [0,0];
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_MEATTR_NOWMP));
         }
      }
      
      public function get maxHP() : Number
      {
         return this.m_maxHP;
      }
      
      public function set maxHP(param1:Number) : void
      {
         this.m_maxHP = param1;
         if(this.m_maxHP < 0)
         {
            this.m_maxHP = 1;
         }
      }
      
      public function get maxMP() : Number
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc3_:Array = null;
         var _loc1_:int = this.soulID;
         if(_loc1_ != 0)
         {
            _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc1_);
            _loc3_ = [1,2,3];
            if(_loc3_.indexOf(_loc2_.mpMode) >= 0)
            {
               return 100;
            }
         }
         return this.m_maxMP;
      }
      
      public function set maxMP(param1:Number) : void
      {
         this.m_maxMP = param1;
      }
      
      public function get dir() : int
      {
         return this.m_dir;
      }
      
      public function set dir(param1:int) : void
      {
         this.m_dir = param1;
      }
      
      public function get panelDir() : int
      {
         return this.m_panelDir;
      }
      
      public function set panelDir(param1:int) : void
      {
         if(param1 != -1)
         {
            param1 = 1;
         }
         var _loc2_:Boolean = this.m_panelDir != param1;
         this.m_panelDir = param1;
         if(this.checkIsRunAndJumpSoul() && _loc2_)
         {
            if(this.actID == RoleBaseStateCFG.RUN || this.actID == RoleBaseStateCFG.WALK)
            {
               this.m_isRunTrun = true;
               this.actID = RoleBaseStateCFG.TURN_RUN;
            }
            else if(this.actID == RoleBaseStateCFG.STAND)
            {
               this.m_isTurn = true;
               this.actID = RoleBaseStateCFG.TURN;
            }
         }
      }
      
      public function get actID() : int
      {
         return this.m_actID;
      }
      
      public function get isRunStart() : Boolean
      {
         return this.m_isRunStart;
      }
      
      public function set isRunStart(param1:Boolean) : void
      {
         this.m_isRunStart = param1;
      }
      
      public function get isRunStop() : Boolean
      {
         return this.m_isRunStop;
      }
      
      public function set isRunStop(param1:Boolean) : void
      {
         this.m_isRunStop = param1;
      }
      
      public function get isRunTrun() : Boolean
      {
         return this.m_isRunTrun;
      }
      
      public function set isRunTrun(param1:Boolean) : void
      {
         this.m_isRunTrun = param1;
      }
      
      public function get isTurn() : Boolean
      {
         return this.m_isTurn;
      }
      
      public function set isTurn(param1:Boolean) : void
      {
         this.m_isTurn = param1;
      }
      
      public function get finishTurn() : Boolean
      {
         return this.m_finishTurn;
      }
      
      public function set finishTurn(param1:Boolean) : void
      {
         this.m_finishTurn = param1;
      }
      
      public function checkIsRunAndJumpSoul() : Boolean
      {
         return Boolean(this.m_soulXmlData) && this.m_soulXmlData.runAndJump && (!staticCFG.isHideScene() && !staticCFG.isCommonArea());
      }
      
      public function checkShowExtraConsume() : Boolean
      {
         return this.m_soulXmlData && this.m_soulXmlData.extraSkillConsume && this.m_soulXmlData.extraSkillConsume.length > 0 && this.m_soulXmlData.extraSkillConsume[0] == 1;
      }
      
      public function getExtraConsumeType() : int
      {
         if(Boolean(this.m_soulXmlData && this.m_soulXmlData.extraSkillConsume) && Boolean(this.m_soulXmlData.extraSkillConsume.length > 0) && this.m_soulXmlData.extraSkillConsume[0] == 1)
         {
            return this.m_soulXmlData.extraSkillConsume[0];
         }
         return 0;
      }
      
      public function set actID(param1:int) : void
      {
         if(this.checkIsRunAndJumpSoul())
         {
            if(param1 == RoleBaseStateCFG.RUN || param1 == RoleBaseStateCFG.WALK)
            {
               if(this.m_isRunTrun)
               {
                  return;
               }
               if(this.m_isTurn)
               {
                  return;
               }
               if(!this.m_isRunStart && !this.m_isRunning && !this.m_finishTurn)
               {
                  if(this.m_actID != RoleBaseStateCFG.READY_RUN)
                  {
                     param1 = RoleBaseStateCFG.READY_RUN;
                     this.m_isRunStart = true;
                  }
               }
               else if(this.m_isRunStart)
               {
                  return;
               }
            }
            if(param1 == RoleBaseStateCFG.STAND)
            {
               if(this.m_actID != RoleBaseStateCFG.STOP_RUN && (this.m_actID == RoleBaseStateCFG.RUN || this.m_actID == RoleBaseStateCFG.WALK))
               {
                  param1 = RoleBaseStateCFG.STOP_RUN;
               }
               else if(this.m_actID == RoleBaseStateCFG.JUMP_DOWN)
               {
                  param1 = RoleBaseStateCFG.READY_FALL;
               }
               else if(this.m_actID == RoleBaseStateCFG.READY_RUN)
               {
                  param1 = RoleBaseStateCFG.READY_RUN_STOP;
               }
               else if(this.m_actID == RoleBaseStateCFG.TURN && this.isTurn)
               {
                  return;
               }
            }
            if(param1 == RoleBaseStateCFG.JUMP_UP && this.m_actID == RoleBaseStateCFG.STAND)
            {
               param1 = RoleBaseStateCFG.READY_JUMP;
            }
         }
         if(this.m_actID != param1)
         {
            if(this.id == GameData.me.id)
            {
               if(param1 == RoleBaseStateCFG.RUN || param1 == RoleBaseStateCFG.WALK)
               {
                  dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_ACTION_RUN));
               }
               else if(this.m_actID == RoleBaseStateCFG.RUN || this.m_actID == RoleBaseStateCFG.WALK)
               {
                  dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_ACTION_STOP_RUN));
               }
            }
            this.m_actID = param1;
            if(this.checkIsRunAndJumpSoul())
            {
               this.m_isRunning = this.m_actID == RoleBaseStateCFG.RUN || this.m_actID == RoleBaseStateCFG.WALK || this.m_actID == RoleBaseStateCFG.READY_RUN || this.m_actID == RoleBaseStateCFG.TURN_RUN;
               this.m_isRunStart = this.m_actID == RoleBaseStateCFG.READY_RUN;
               this.m_isRunTrun = this.m_actID == RoleBaseStateCFG.TURN_RUN;
               this.m_isTurn = this.m_actID == RoleBaseStateCFG.TURN;
               this.m_finishTurn = this.m_actID == RoleBaseStateCFG.TURN;
            }
            if(this.m_actID != RoleBaseStateCFG.RUN && this.m_actID != RoleBaseStateCFG.WALK)
            {
               this.footStep = 0;
               this.footStepFrame = 0;
            }
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_ACTION));
         }
      }
      
      protected function resetActIdByState(param1:int) : int
      {
         var _loc2_:int = param1;
         switch(param1)
         {
            case RoleBaseStateCFG.RUN:
               if(this.m_isRideWater)
               {
                  return RoleBaseStateCFG.RUN;
               }
               return RoleBaseStateCFG.RUN;
            default:
               return _loc2_;
         }
      }
      
      public function get curSkillID() : int
      {
         return this.m_curSkillID;
      }
      
      public function set curSkillID(param1:int) : void
      {
         this.m_curSkillID = param1;
         if(param1 == 0)
         {
            this.m_curSkillSuit = -1;
         }
      }
      
      public function get curSkillSuit() : int
      {
         return this.m_curSkillSuit;
      }
      
      public function set curSkillSuit(param1:int) : void
      {
         this.m_curSkillSuit = param1;
      }
      
      public function set curSkillGroup(param1:int) : void
      {
         this.m_curSkillGroup = param1;
      }
      
      public function get curSkillGroup() : int
      {
         return this.m_curSkillGroup;
      }
      
      public function get mapID() : int
      {
         return this.m_mapID;
      }
      
      public function set mapID(param1:int) : void
      {
         this.m_mapID = param1;
         if(this.id == GameData.g_id)
         {
            staticCFG.g_mapID = param1;
         }
      }
      
      public function get x() : Number
      {
         if(-this.m_backup_x != this.m_x / staticCFG.catch_cat_check_const)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHECK_OUT_CHEAT,["roleData.x",1]));
            return -this.m_backup_x * staticCFG.catch_cat_check_const;
         }
         return this.m_x;
      }
      
      public function updateMaxDis(param1:int) : void
      {
         this.m_maxDis = param1;
         this.m_point = new Point(this.x,this.y);
      }
      
      public function set x(param1:Number) : void
      {
         if(this.m_maxDis > 0)
         {
            if(Math.abs(this.m_point.x - param1) > this.m_maxDis)
            {
               if(this.m_point.x > param1)
               {
                  param1 = this.m_point.x - this.m_maxDis;
               }
               else
               {
                  param1 = this.m_point.x + this.m_maxDis;
               }
            }
         }
         this.m_backup_x = -param1 / staticCFG.catch_cat_check_const;
         this.m_x = param1;
      }
      
      public function get y() : Number
      {
         if(-this.m_backup_y != this.m_y / staticCFG.catch_cat_check_const)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHECK_OUT_CHEAT,["roleData.y",1]));
            return -this.m_backup_y * staticCFG.catch_cat_check_const;
         }
         return this.m_y;
      }
      
      public function set y(param1:Number) : void
      {
         if(this.m_maxDis > 0)
         {
            if(Math.abs(this.m_point.y - param1) > this.m_maxDis)
            {
               if(this.m_point.y > param1)
               {
                  param1 = this.m_point.y - this.m_maxDis;
               }
               else
               {
                  param1 = this.m_point.y + this.m_maxDis;
               }
            }
         }
         this.m_backup_y = -param1 / staticCFG.catch_cat_check_const;
         this.m_y = param1;
      }
      
      public function get h() : Number
      {
         if(-this.m_backup_h != this.m_h / staticCFG.catch_cat_check_const)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHECK_OUT_CHEAT,["roleData.h",1]));
            return -this.m_backup_h * staticCFG.catch_cat_check_const;
         }
         return this.m_h;
      }
      
      public function set h(param1:Number) : void
      {
         if(!this.m_isChangeHeight)
         {
            this.m_backup_h = -param1 / staticCFG.catch_cat_check_const;
            this.m_h = param1;
         }
      }
      
      public function get pos() : RolePosData
      {
         var _loc1_:RolePosData = new RolePosData();
         _loc1_.x = this.x;
         _loc1_.y = this.y;
         _loc1_.h = this.h;
         return _loc1_;
      }
      
      public function set pos(param1:RolePosData) : void
      {
         this.x = param1.x;
         this.y = param1.y;
         this.h = param1.h;
      }
      
      public function get nextPos() : RolePosData
      {
         return this.m_nextPos;
      }
      
      public function set nextPos(param1:RolePosData) : void
      {
         this.m_nextPos = param1;
      }
      
      public function get desPos() : RolePosData
      {
         return this.m_desPos;
      }
      
      public function set desPos(param1:RolePosData) : void
      {
         if(!param1)
         {
            this.m_desPos = param1;
         }
         else
         {
            if(!this.m_desPos)
            {
               this.m_desPos = new RolePosData();
            }
            this.m_desPos.x = param1.x;
            this.m_desPos.y = param1.y;
            this.m_desPos.h = param1.h;
         }
      }
      
      public function get findPath() : Array
      {
         return this.m_findPath;
      }
      
      public function set findPath(param1:Array) : void
      {
         this.m_findPath = param1;
      }
      
      public function get speedX() : Number
      {
         return this.m_speedX;
      }
      
      public function set speedX(param1:Number) : void
      {
         this.m_speedX = param1;
      }
      
      public function get speedY() : Number
      {
         return this.m_speedY;
      }
      
      public function set speedY(param1:Number) : void
      {
         this.m_speedY = param1;
      }
      
      public function get speedZ() : Number
      {
         return this.m_speedZ;
      }
      
      public function set speedZ(param1:Number) : void
      {
         this.m_speedZ = param1;
      }
      
      public function get buffActId() : int
      {
         return this.m_buffActId;
      }
      
      public function set buffActId(param1:int) : void
      {
         if(this.m_buffActId != param1)
         {
            this.m_buffActId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_MODEL));
         }
      }
      
      public function get buffSuitId() : int
      {
         return this.m_buffSuitId;
      }
      
      public function set buffSuitId(param1:int) : void
      {
         if(this.m_buffSuitId != param1)
         {
            this.m_buffSuitId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_MODEL));
         }
      }
      
      public function get buffSoulId() : int
      {
         return this.m_buffSoulId;
      }
      
      public function set buffSoulId(param1:int) : void
      {
         if(this.m_buffSoulId != param1)
         {
            this.m_buffSoulId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_MODEL));
         }
      }
      
      public function get bodyEndure() : int
      {
         return this.m_bodyEndure;
      }
      
      public function set bodyEndure(param1:int) : void
      {
         this.m_bodyEndure = param1;
      }
      
      public function get walkLimit() : int
      {
         return this.m_walkLimit;
      }
      
      public function set walkLimit(param1:int) : void
      {
         this.m_walkLimit = param1;
      }
      
      public function get lockAction() : int
      {
         return this.m_lockAction;
      }
      
      public function set lockAction(param1:int) : void
      {
         this.m_lockAction = param1;
      }
      
      public function get lockDefAction() : int
      {
         return this.m_lockDefAction;
      }
      
      public function set lockDefAction(param1:int) : void
      {
         this.m_lockDefAction = param1;
      }
      
      public function get pauseAction() : int
      {
         return this.m_pauseAction;
      }
      
      public function set pauseAction(param1:int) : void
      {
         this.m_pauseAction = param1;
      }
      
      public function get actionLimits() : Dictionary
      {
         return this.m_actionLimits;
      }
      
      public function get skillLimits() : Dictionary
      {
         return this.m_skillLimits;
      }
      
      public function get pauseTime() : int
      {
         return this.m_pauseTime;
      }
      
      public function set pauseTime(param1:int) : void
      {
         this.m_pauseTime = param1;
      }
      
      public function get bTest() : Boolean
      {
         return this.m_bTest;
      }
      
      public function set bTest(param1:Boolean) : void
      {
         this.m_bTest = param1;
      }
      
      public function get rid() : int
      {
         return this.m_rid;
      }
      
      public function set rid(param1:int) : void
      {
         this.m_rid = param1;
      }
      
      public function get online() : Boolean
      {
         return this.m_online;
      }
      
      public function set online(param1:Boolean) : void
      {
         this.m_online = param1;
      }
      
      public function get teamState() : int
      {
         return this.m_teamState;
      }
      
      public function set teamState(param1:int) : void
      {
         this.m_teamState = param1;
      }
      
      public function get suitSoulId() : int
      {
         return this.m_suitSoulId;
      }
      
      public function set suitSoulId(param1:int) : void
      {
         if(param1 != this.m_suitSoulId)
         {
            this.m_suitSoulId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_SOUL));
         }
      }
      
      public function get suitBodyId() : int
      {
         if(this.m_skinSuit > 0)
         {
            return this.m_skinSuit;
         }
         return this.m_suitBodyId;
      }
      
      public function set suitBodyId(param1:int) : void
      {
         if(param1 != this.m_suitBodyId)
         {
            this.m_suitBodyId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_BODY));
         }
      }
      
      public function get suitWeaponId() : int
      {
         return this.m_suitWeaponId;
      }
      
      public function set suitWeaponId(param1:int) : void
      {
         if(param1 != this.m_suitWeaponId)
         {
            this.m_suitWeaponId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_WEAPON));
         }
      }
      
      public function get suitHeadId() : int
      {
         return this.m_suitHeadId;
      }
      
      public function set suitHeadId(param1:int) : void
      {
         if(param1 != this.m_suitHeadId)
         {
            this.m_suitHeadId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_HEAD));
         }
      }
      
      public function get suitBackId() : int
      {
         return this.m_suitBackId;
      }
      
      public function set suitBackId(param1:int) : void
      {
         if(param1 != this.m_suitBackId)
         {
            this.m_suitBackId = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_SUIT_BACK));
         }
      }
      
      public function get vibrateX() : int
      {
         return this.m_vibrateX;
      }
      
      public function set vibrateX(param1:int) : void
      {
         this.m_vibrateX = param1;
      }
      
      public function get vibrateY() : int
      {
         return this.m_vibrateY;
      }
      
      public function set vibrateY(param1:int) : void
      {
         this.m_vibrateY = param1;
      }
      
      override public function toString() : String
      {
         return "(id =" + this.m_id + " actId = " + this.m_actID + ")\n" + "(x = " + this.m_x + " y = " + this.m_y + " h = " + this.m_h + ")\n" + "(speedX = " + this.m_speedX + " speedY =" + this.m_speedY + " speedZ = " + this.m_speedZ + ")\n" + "(dir = " + this.m_dir + " panelDir = " + this.m_panelDir + ")\n" + "(dest_x = " + this.m_desPos.x + " dest_y = " + this.m_desPos.y + " dest_h = " + this.m_desPos.h + ")\n";
      }
      
      public function get isReal() : Boolean
      {
         return this.m_isReal;
      }
      
      public function set isReal(param1:Boolean) : void
      {
         this.m_isReal = param1;
      }
      
      public function get xRange() : int
      {
         return this.m_xRange;
      }
      
      public function set xRange(param1:int) : void
      {
         this.m_xRange = param1;
      }
      
      public function get yRange() : int
      {
         return this.m_yRange;
      }
      
      public function set yRange(param1:int) : void
      {
         this.m_yRange = param1;
      }
      
      public function get objId() : int
      {
         return this.m_objId;
      }
      
      public function set objId(param1:int) : void
      {
         this.m_objId = param1;
      }
      
      public function set addHurtTime(param1:int) : void
      {
         this.m_addHurtTime = param1;
      }
      
      public function get addHurtTime() : int
      {
         return this.m_addHurtTime;
      }
      
      public function get startTime() : Number
      {
         return this.m_startTime;
      }
      
      public function set startTime(param1:Number) : void
      {
         this.m_startTime = param1;
      }
      
      public function get iCurSPV() : int
      {
         return this.m_iCurSPV;
      }
      
      public function set iCurSPV(param1:int) : void
      {
         if(this.m_iCurSPV != param1)
         {
            this.m_iCurSPV = param1;
            if(this.id == GameData.g_id)
            {
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHANGE_SPV));
            }
         }
      }
      
      public function get iMaxSPV() : int
      {
         return this.m_iMaxSPV;
      }
      
      public function set iMaxSPV(param1:int) : void
      {
         this.m_iMaxSPV = param1;
      }
      
      public function get iSpvRate() : int
      {
         return this.m_iSpvRate;
      }
      
      public function set iSpvRate(param1:int) : void
      {
         this.m_iSpvRate = param1;
      }
      
      public function get iCurAMP() : int
      {
         return this.m_iCurAMP;
      }
      
      public function set iCurAMP(param1:int) : void
      {
         if(this.m_iCurAMP != param1)
         {
            this.m_iCurAMP = param1;
            if(this.id == GameData.g_id)
            {
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHANGE_AMP));
            }
         }
      }
      
      public function get iMaxAMP() : int
      {
         return this.m_iMaxAMP;
      }
      
      public function set iMaxAMP(param1:int) : void
      {
         this.m_iMaxAMP = param1;
      }
      
      public function get curCMP() : int
      {
         return this.m_curCMP;
      }
      
      public function set curCMP(param1:int) : void
      {
         if(this.m_curCMP == param1)
         {
            return;
         }
         this.m_curCMP = param1;
         if(this.m_curCMP < 0)
         {
            this.m_curCMP = 0;
         }
      }
      
      public function get curDMP() : int
      {
         return this.m_curDMP;
      }
      
      public function set curDMP(param1:int) : void
      {
         if(this.m_curDMP == param1)
         {
            return;
         }
         this.m_curDMP = param1;
         if(this.m_curDMP < 0)
         {
            this.m_curDMP = 0;
         }
         if(this.id == GameData.g_id)
         {
            GameData.g_preMp = [0,0];
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_MEATTR_NOWMP));
         }
      }
      
      public function get curEMP() : int
      {
         return this.m_curEMP;
      }
      
      public function set curEMP(param1:int) : void
      {
         if(param1 > this.maxMP)
         {
            param1 = this.maxMP;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(this.m_curEMP == param1)
         {
            return;
         }
         this.m_curEMP = param1;
         if(this.id == GameData.g_id)
         {
            GameData.g_preMp = [0,0];
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_MEATTR_NOWMP));
         }
      }
      
      public function get maxGMP() : Number
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc1_:int = this.soulID;
         if(_loc1_ != 0)
         {
            _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc1_);
            if(_loc2_.extraSkillConsume.length > 1 && _loc2_.extraSkillConsume[0] == 4)
            {
               return _loc2_.extraSkillConsume[1] + _loc2_.extraSkillConsume[2] + _loc2_.extraSkillConsume[3];
            }
         }
         return 0;
      }
      
      public function get curGMP() : int
      {
         return this.m_curGMP;
      }
      
      public function set curGMP(param1:int) : void
      {
         if(param1 > this.maxGMP)
         {
            param1 = this.maxGMP;
         }
         if(param1 < 0)
         {
            param1 = 0;
         }
         if(this.m_curGMP == param1)
         {
            return;
         }
         this.m_curGMP = param1;
      }
      
      public function get curFMP() : int
      {
         return this.m_curFMP;
      }
      
      public function set curFMP(param1:int) : void
      {
         if(this.m_curFMP == param1)
         {
            return;
         }
         this.m_curFMP = param1;
         if(this.m_curFMP < 0)
         {
            this.m_curFMP = 0;
         }
         if(this.id == GameData.g_id)
         {
            GameData.g_preMp = [0,0];
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_MEATTR_NOWMP));
         }
      }
      
      public function set CurBMP(param1:int) : void
      {
         if(this.m_iCurBMP == param1)
         {
            return;
         }
         this.m_iCurBMP = param1;
         if(this.m_iCurBMP < 0)
         {
            this.m_iCurBMP = 0;
         }
         if(this.id == GameData.g_id)
         {
            GameData.g_preMp = [0,0];
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.UPDATE_MEATTR_NOWMP));
         }
      }
      
      public function set MaxBMP(param1:int) : void
      {
         this.m_iMaxBMP = param1;
      }
      
      public function get avatarResId() : int
      {
         return this.m_soulId;
      }
      
      public function get iShieldStatus() : int
      {
         return this.m_iShieldStatus;
      }
      
      public function set iShieldStatus(param1:int) : void
      {
         if(param1 == 4 && this.m_iShieldStatus != 4)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHANGE_TRAVELER,this));
         }
         this.m_iShieldStatus = param1;
      }
      
      public function get iShieldVal() : int
      {
         return this.m_iShieldVal;
      }
      
      public function set iShieldVal(param1:int) : void
      {
         this.m_iShieldVal = param1;
      }
      
      public function get iRevengeStatus() : int
      {
         return this.m_iRevengeStatus;
      }
      
      public function set iRevengeStatus(param1:int) : void
      {
         if(param1 == 3 && this.m_iShieldStatus != 3)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.CHANGE_TRAVELER_REVENGE,this));
         }
         this.m_iRevengeStatus = param1;
      }
      
      public function get iRevenVal() : int
      {
         return this.m_iRevenVal;
      }
      
      public function set iRevenVal(param1:int) : void
      {
         this.m_iRevenVal = param1;
      }
      
      public function get iDan() : int
      {
         return this.m_iDan;
      }
      
      public function set iDan(param1:int) : void
      {
         if(this.m_iDan != param1)
         {
            this.m_iDan = param1;
            dispatchEvent(new DataRoleEvent(DataRoleEvent.CHANGE_PKKING_DAN));
         }
         this.m_iDan = param1;
      }
      
      public function get weaponSoul() : int
      {
         return this.m_weaponSoul;
      }
      
      public function set weaponSoul(param1:int) : void
      {
         this.m_weaponSoul = param1;
      }
      
      public function get spySort() : int
      {
         return this.m_spySort;
      }
      
      public function set spySort(param1:int) : void
      {
         this.m_spySort = param1;
      }
      
      public function get spyRecall() : int
      {
         return this.m_spyRecall;
      }
      
      public function set spyRecall(param1:int) : void
      {
         this.m_spyRecall = param1;
      }
   }
}

