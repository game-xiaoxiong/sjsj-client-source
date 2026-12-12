package data.propData
{
   import common.DefineIk;
   import data.AbsIconData;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soul.SoulTreasureShowXmlData;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class PropBaseData extends AbsIconData
   {
      
      public static const GOOD_TYPE_NORMAL:int = 1;
      
      public static const GOOD_TYPE_EQUIP:int = 2;
      
      public static const GOOD_TYPE_JADE:int = 3;
      
      public static const GOOD_TYPE_SOULBALL:int = 4;
      
      public static const GOOD_TYPE_SOULTREASURE:int = 5;
      
      public static const QUALITY_FACTOR_ARRAY:Array = new Array(0,94,96,98,100);
      
      public var instanceID1:uint;
      
      public var instanceID2:uint;
      
      private var m_specId:String;
      
      private var m_type:int;
      
      private var m_subType:int;
      
      private var m_maxHoldNum:uint;
      
      private var m_maxHeapNum:uint;
      
      private var m_curHeapNum:uint;
      
      private var m_levelLimit:uint;
      
      private var m_remark:String;
      
      private var m_price:Number;
      
      private var m_buyBack:Number;
      
      private var m_UserPrice:Number;
      
      private var m_destroy:uint;
      
      private var m_canSell:int;
      
      private var m_imageSmall:String;
      
      private var m_packStation:int;
      
      private var m_packType:int = 1;
      
      private var m_mapStationX:int;
      
      private var m_mapStationY:int;
      
      private var m_ItemKind1:int;
      
      private var m_ItemKind2:int;
      
      private var m_mapIndex:int;
      
      public var enabled:Boolean;
      
      public var m_transID:int;
      
      public var combat:int;
      
      private var m_SellState:int;
      
      public var star:int;
      
      public var holeCount:int;
      
      public var holeList:Array;
      
      public var fillCount:int;
      
      public var limitTime:int;
      
      private var m_leaveDay:int;
      
      public var limitTimeStamp:Number = -1;
      
      public var canMakeHole:int;
      
      public var autoUse:int;
      
      public var getWayParam:Array;
      
      public var usePanel:int;
      
      public var wuXingType:int;
      
      public var wuXingLevel:int;
      
      public var wuXingGx:int;
      
      public var dreamSoul:int;
      
      public var baGuaArr:Array;
      
      public var guaXiangArr:Array;
      
      public var jadeSkillArr:Array;
      
      public var soulBallInt:int;
      
      private var m_soulBallQuality:int;
      
      public var soulBallWeapon:String;
      
      public var soulBallLv:int;
      
      public var soulBallExp:int;
      
      public var soulBallSkillPoint:int;
      
      public var soulSkinItem:int;
      
      public var soulSkinUid:String;
      
      public var soulSkinTime:int;
      
      public var turnValue:int;
      
      public var turnValueType:int;
      
      public var soulRebirth:int;
      
      public var soulPoint:int;
      
      public var soulSealList:Array = [];
      
      public var soulAddPointList:Array = [];
      
      private var m_extendAbility:int;
      
      public var soulForcePos:int;
      
      private var m_extendAbilityFirst:int;
      
      private var m_extendAbilitySecond:int;
      
      private var m_extendAbilityLevel:int;
      
      public var abilityBrokenLvl:int;
      
      private var m_awakeLevel:int = -2;
      
      private var m_awakeBallList:Dictionary = new Dictionary();
      
      private var m_weaponGhost:Array;
      
      private var m_iTraveler:int;
      
      private var m_iWeaponSoulLevel:int = -1;
      
      private var m_iInscriptionNum:int = 0;
      
      private var m_arrInscription:Array;
      
      private var m_arrSoulTreasure:Array;
      
      private var m_iTreasureLevel:int = 0;
      
      private var m_iEquipStatus:int = 0;
      
      private var m_bTreasureProtect:Boolean = false;
      
      private var m_dicTreasureItem:Dictionary;
      
      private var m_travelerBaseList:Array = [];
      
      private var m_travelerSkillList:Array = [];
      
      public var beastId:int;
      
      public var beastLvl:int;
      
      public var beastExp:int;
      
      public var beastQuality:int;
      
      public var beastAbility:Number;
      
      public var beastBrokenLvl:int;
      
      public var deityWeaponId:String;
      
      public var deityWeaponQuality:Number;
      
      public var deityWeaponHoleCount:int;
      
      public var deityWeaponOrbmentList:Array = [];
      
      public var wearDeityWeaponOrbmentList:Array = [];
      
      public var deityWeaponPassiveSkillId:int;
      
      public var mentalMethodList:Array = ["","","","","","","",""];
      
      public var mentalMethodLvlList:Array = [0,0,0,0,0,0,0,0];
      
      public var mentalMethodBrokenLvlList:Array = [0,0,0,0,0,0,0,0];
      
      public var mentalMethodRateList:Array = [0,0,0,0,0,0,0,0];
      
      public var mentalMethodEntryList:Array = [];
      
      public var mentalMethodSlotLvl:int = 0;
      
      public var mentalMethodQualityList:Array = [0,0,0,0,0,0,0,0];
      
      public var awakeSkillIdList:Array = [];
      
      public var backStoneIdList:Array = [];
      
      public var soulSkillEnhanceCurInfoList:Array = [];
      
      public var soulSkillEnhanceInfoList:Array = [];
      
      public var maskId:int;
      
      public var maskStatus:int;
      
      public var footId:int;
      
      public var practiceLock:int;
      
      public var SpecialAct:int;
      
      public var SpecialActTime:int;
      
      public var SpecialAct2:int;
      
      public var beastList:Array = [];
      
      public var beastSlot:int = 0;
      
      public var activeDoubleShape:int = 0;
      
      public var isStagePay:int;
      
      public var stagePayId:int;
      
      public var stagePayTotalMonth:int;
      
      public var stagePayMonth:int;
      
      public var stagePayLastTime:int;
      
      public var stagePayCost:int;
      
      public var stagePayOver:Boolean = false;
      
      public var haloId:int;
      
      public var waterId:int;
      
      public var waterTime:int;
      
      public var veteranSoulLimitTime:int;
      
      public var veteranOver:Boolean;
      
      public var m_soulLockState:Boolean;
      
      public var soulCastingId:int;
      
      public var soulCastingSkill:int;
      
      public var m_soulImproveQuality:int;
      
      public var m_soulPointNum:int;
      
      private var m_soulBallSkillArr:Array;
      
      private var m_isShowAttrTip:Boolean = true;
      
      public var soulBallActiveSkill:Array;
      
      public var soulBallPassiveSkill:Array;
      
      private var soulBallExtendAbility:Array;
      
      public var soulBallExtraSkill:Array;
      
      public var soulBallAbilityExp:int;
      
      private var m_waterProofSpirit:int;
      
      public var coolTime:int;
      
      public var coolType:int;
      
      public var coolCommonTime:int;
      
      public var canntUseInPass:int;
      
      public var canntUseInPK:int;
      
      private var m_lockState:int;
      
      private var m_lockState2:int;
      
      private var m_lockState3:int;
      
      private var m_superEvolutionType:int;
      
      private var m_orbmentSlotList:Array;
      
      private var m_orbmentSkill:int;
      
      private var m_hasGetOrbmentInfo:Boolean;
      
      private var m_hasCalculateLine:Boolean;
      
      private var m_lineCountArr:Array;
      
      private var m_lineItemArr:Array;
      
      private var m_hasCalculateLineItem:Boolean;
      
      private var m_backUpOrbmentSlotList:Array;
      
      private var m_backUpOrbmentSkill:int;
      
      private var m_hasBackUp:Boolean;
      
      public function PropBaseData()
      {
         super();
         this.holeList = new Array(0,0,0,0,0);
         this.jadeSkillArr = new Array(0,0);
         this.baGuaArr = new Array(0,0,0,0,0,0,0,0);
         this.guaXiangArr = new Array(0,0,0,0,0,0,0,0);
         this.m_soulBallSkillArr = new Array(0,0,0,0,0,0);
         this.soulBallActiveSkill = new Array(0,0,0,0,0,0);
         this.soulBallPassiveSkill = new Array(0,0,0,0,0,0,0,0);
         this.soulBallExtendAbility = new Array(0,0,0,0,0,0,0,0,0);
         this.fillCount = 0;
      }
      
      public function updateBattleBeastInfo() : void
      {
         var _loc1_:Array = null;
         if(this.beastSlot > 0)
         {
            _loc1_ = this.getBeastInfo(this.beastSlot);
            this.beastId = _loc1_[0];
            this.beastLvl = _loc1_[3];
            this.beastExp = _loc1_[4];
            this.beastQuality = _loc1_[2];
            this.beastAbility = _loc1_[1];
            this.beastBrokenLvl = _loc1_[5];
         }
         else
         {
            this.beastId = 0;
            this.beastLvl = 0;
            this.beastExp = 0;
            this.beastQuality = 0;
            this.beastAbility = 0;
            this.beastBrokenLvl = 0;
         }
      }
      
      public function getBeastInfo(param1:int) : Array
      {
         return this.beastList[param1 - 1];
      }
      
      public function checkBeastBySlot(param1:int) : Boolean
      {
         return this.beastList[param1 - 1][0] > 0;
      }
      
      public function getDefaultBeastSlot() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = this.beastSlot;
         if(_loc1_ == 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.beastList.length)
            {
               if(this.beastList[_loc2_][0] > 0)
               {
                  _loc1_ = _loc2_ + 1;
                  break;
               }
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      public function checkBeastBattle() : Boolean
      {
         return this.beastSlot > 0;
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
      
      public function get extendAbilityLevel() : int
      {
         return this.m_extendAbilityLevel;
      }
      
      public function set extendAbilityLevel(param1:int) : void
      {
         this.m_extendAbilityLevel = param1;
      }
      
      public function get extendAbility() : int
      {
         return this.m_extendAbility;
      }
      
      public function get extendAbilityFirst() : int
      {
         return this.m_extendAbilityFirst;
      }
      
      public function get extendAbilitySecond() : int
      {
         return this.m_extendAbilitySecond;
      }
      
      public function set extendAbility(param1:int) : void
      {
         this.m_extendAbility = param1;
      }
      
      public function set extendAbilityFirst(param1:int) : void
      {
         this.m_extendAbilityFirst = param1;
      }
      
      public function set extendAbilitySecond(param1:int) : void
      {
         this.m_extendAbilitySecond = param1;
      }
      
      public function set weaponGhost(param1:Array) : void
      {
         this.m_weaponGhost = param1;
      }
      
      public function get weaponGhost() : Array
      {
         return this.m_weaponGhost;
      }
      
      public function get isShowAttrTip() : Boolean
      {
         return this.m_isShowAttrTip;
      }
      
      public function set isShowAttrTip(param1:Boolean) : void
      {
         this.m_isShowAttrTip = param1;
      }
      
      public function get avatarResId() : int
      {
         if(this.itemId == 10014)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  if(this.awakeLevel > -1)
                  {
                     return 10198 * 100 + 10;
                  }
                  return 10198;
               case 2:
                  if(this.awakeLevel > -1)
                  {
                     return 10199 * 100 + 10;
                  }
                  return 10199;
            }
         }
         if(this.itemId == 10182)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return 101821;
               case 2:
                  return 101822;
            }
         }
         if(this.itemId == 10405)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return 104051;
               case 2:
                  return 104052;
            }
         }
         var _loc1_:int = (this.awakeLevel >= 0 ? 10 : 0) + this.m_superEvolutionType;
         if(_loc1_ > 0)
         {
            return this.itemId * 100 + _loc1_;
         }
         if(this.m_iTraveler > 1)
         {
            return this.itemId * 1000 + (this.m_iTraveler - 1) * 100;
         }
         return this.itemId;
      }
      
      public function get awakeBallList() : Dictionary
      {
         return this.m_awakeBallList;
      }
      
      public function set awakeBallList(param1:Dictionary) : void
      {
         this.m_awakeBallList = param1;
      }
      
      public function get awakeLevel() : int
      {
         return this.m_awakeLevel;
      }
      
      public function set awakeLevel(param1:int) : void
      {
         this.m_awakeLevel = param1;
      }
      
      public function get soulBallSkillArr() : Array
      {
         return this.m_soulBallSkillArr;
      }
      
      public function hasAllActiveSkill() : Boolean
      {
         if(!this.soulBallActiveSkill)
         {
            return false;
         }
         var _loc1_:int = 0;
         while(_loc1_ < 6)
         {
            if(int(this.soulBallActiveSkill[_loc1_]) == 0)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
      
      public function hasTalantSkill() : Boolean
      {
         if(!this.soulBallSkillArr)
         {
            return false;
         }
         return int(this.soulBallSkillArr[1]) != 0;
      }
      
      public function get lockState() : int
      {
         return this.m_lockState;
      }
      
      public function set lockState(param1:int) : void
      {
         this.m_lockState = param1;
      }
      
      public function get lockState2() : int
      {
         return this.m_lockState2;
      }
      
      public function set lockState2(param1:int) : void
      {
         this.m_lockState2 = param1;
      }
      
      public function get lockState3() : int
      {
         return this.m_lockState3;
      }
      
      public function set lockState3(param1:int) : void
      {
         this.m_lockState3 = param1;
      }
      
      public function get waterProofSpirit() : int
      {
         if(this.m_waterProofSpirit == 0)
         {
            return 30068;
         }
         return this.m_waterProofSpirit;
      }
      
      public function set waterProofSpirit(param1:int) : void
      {
         this.m_waterProofSpirit = param1;
      }
      
      public function setCurExtendAbility(param1:int, param2:int = 0) : void
      {
      }
      
      public function setExtendAbility(param1:int, param2:int) : void
      {
         this.soulBallExtendAbility = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0];
         this.soulBallExtendAbility[param1 - 1] = param2;
         this.m_extendAbility = param1;
         this.m_extendAbilityLevel = param2;
      }
      
      public function getExtendAbilityIndex() : int
      {
         var _loc2_:int = 0;
         return this.m_extendAbility;
      }
      
      public function getExtendAbilityIndexFirst() : int
      {
         return this.m_extendAbilityFirst;
      }
      
      public function getExtendAbilityIndexSecond() : int
      {
         return this.m_extendAbilitySecond;
      }
      
      public function getExtendAbilityLevel() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         return this.m_extendAbilityLevel;
      }
      
      public function get soulBallQuality() : int
      {
         return this.m_soulBallQuality;
      }
      
      public function set soulBallQuality(param1:int) : void
      {
         if(param1 == QUALITY_FACTOR_ARRAY[1])
         {
            quality = 1;
         }
         else if(param1 == QUALITY_FACTOR_ARRAY[2])
         {
            quality = 2;
         }
         else if(param1 == QUALITY_FACTOR_ARRAY[3])
         {
            quality = 3;
         }
         else
         {
            quality = 4;
         }
         this.m_soulBallQuality = param1;
      }
      
      public function get soulQualityFactor() : Number
      {
         return QUALITY_FACTOR_ARRAY[quality];
      }
      
      public function get itemId() : int
      {
         return this.m_subType;
      }
      
      public function set itemId(param1:int) : void
      {
         this.m_subType = param1;
      }
      
      public function get mapStationY() : int
      {
         return this.m_mapStationY;
      }
      
      public function set mapStationY(param1:int) : void
      {
         this.m_mapStationY = param1;
      }
      
      public function get mapStationX() : int
      {
         return this.m_mapStationX;
      }
      
      public function set mapStationX(param1:int) : void
      {
         this.m_mapStationX = param1;
      }
      
      public function get bagType() : int
      {
         return this.m_packType;
      }
      
      public function set bagType(param1:int) : void
      {
         this.m_packType = param1;
      }
      
      public function get index() : int
      {
         return this.m_packStation;
      }
      
      public function set index(param1:int) : void
      {
         this.m_packStation = param1;
      }
      
      public function get mapIndex() : int
      {
         return this.m_mapIndex;
      }
      
      public function set mapIndex(param1:int) : void
      {
         this.m_mapIndex = param1;
      }
      
      public function get imageSmall() : String
      {
         return this.m_imageSmall;
      }
      
      public function set imageSmall(param1:String) : void
      {
         this.m_imageSmall = param1;
      }
      
      public function get price() : Number
      {
         return this.m_price;
      }
      
      public function set price(param1:Number) : void
      {
         this.m_price = param1;
      }
      
      public function get buyBack() : Number
      {
         return this.m_buyBack;
      }
      
      public function set buyBack(param1:Number) : void
      {
         this.m_buyBack = param1;
      }
      
      public function get remark() : String
      {
         return this.m_remark;
      }
      
      public function set remark(param1:String) : void
      {
         this.m_remark = param1;
      }
      
      public function get specId() : String
      {
         return this.m_specId;
      }
      
      public function set specId(param1:String) : void
      {
         this.m_specId = param1;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function set type(param1:int) : void
      {
         this.m_type = param1;
      }
      
      public function get maxHeapNum() : uint
      {
         return this.m_maxHeapNum;
      }
      
      public function set maxHeapNum(param1:uint) : void
      {
         this.m_maxHeapNum = param1;
      }
      
      public function get destroy() : uint
      {
         return this.m_destroy;
      }
      
      public function set destroy(param1:uint) : void
      {
         this.m_destroy = param1;
      }
      
      public function get levelLimit() : uint
      {
         return this.m_levelLimit;
      }
      
      public function set levelLimit(param1:uint) : void
      {
         this.m_levelLimit = param1;
      }
      
      public function get maxHoldNum() : uint
      {
         return this.m_maxHoldNum;
      }
      
      public function set maxHoldNum(param1:uint) : void
      {
         this.m_maxHoldNum = param1;
      }
      
      public function get curHeapNum() : uint
      {
         return this.m_curHeapNum;
      }
      
      public function set curHeapNum(param1:uint) : void
      {
         this.m_curHeapNum = param1;
      }
      
      public function get soulLockState50() : Boolean
      {
         return this.m_soulLockState;
      }
      
      public function set soulLockState50(param1:Boolean) : void
      {
         this.m_soulLockState = param1;
      }
      
      public function get soulImproveQuality() : int
      {
         return this.m_soulImproveQuality;
      }
      
      public function set soulImproveQuality(param1:int) : void
      {
         this.m_soulImproveQuality = param1;
      }
      
      public function get soulPointNum() : int
      {
         return this.m_soulPointNum;
      }
      
      public function set soulPointNum(param1:int) : void
      {
         this.m_soulPointNum = param1;
      }
      
      public function get canSell() : int
      {
         return this.m_canSell;
      }
      
      public function set canSell(param1:int) : void
      {
         this.m_canSell = param1;
      }
      
      public function get userPrice() : Number
      {
         return this.m_UserPrice;
      }
      
      public function set userPrice(param1:Number) : void
      {
         this.m_UserPrice = param1;
      }
      
      public function get ItemKind1() : int
      {
         return this.m_ItemKind1;
      }
      
      public function set ItemKind1(param1:int) : void
      {
         this.m_ItemKind1 = param1;
      }
      
      public function get ItemKind2() : int
      {
         return this.m_ItemKind2;
      }
      
      public function set ItemKind2(param1:int) : void
      {
         this.m_ItemKind2 = param1;
      }
      
      public function get SellState() : int
      {
         return this.m_SellState;
      }
      
      public function set SellState(param1:int) : void
      {
         this.m_SellState = param1;
      }
      
      public function get isFashion() : Boolean
      {
         return this.ItemKind1 == DefineIk.IK1_EQUIP && this.ItemKind2 != DefineIk.IK2_SOUL;
      }
      
      public function get hasGetOrbmentInfo() : Boolean
      {
         return this.m_hasGetOrbmentInfo;
      }
      
      public function get hasCalculateLine() : Boolean
      {
         return this.m_hasCalculateLine;
      }
      
      public function getOrbmentInfo(param1:Array, param2:int) : void
      {
         if(param1.length == 0)
         {
            return;
         }
         this.m_hasGetOrbmentInfo = true;
         this.m_orbmentSlotList = param1;
         this.m_hasCalculateLine = false;
         this.m_lineItemArr = null;
         this.m_hasCalculateLineItem = false;
         this.m_lineCountArr = [];
         this.m_hasBackUp = false;
         this.orbmentSkill = param2;
      }
      
      public function receiveOrbmentSlotItem(param1:int, param2:int) : void
      {
         if(!this.m_hasGetOrbmentInfo)
         {
            return;
         }
         var _loc3_:Object = this.m_orbmentSlotList[param1];
         if(Boolean(_loc3_))
         {
            _loc3_.item = param2;
         }
         this.m_hasCalculateLine = false;
         this.m_lineItemArr = null;
         this.m_hasCalculateLineItem = false;
         this.m_lineCountArr = [];
      }
      
      public function get orbmentSlotList() : Array
      {
         return this.m_orbmentSlotList;
      }
      
      public function get lineCountArr() : Array
      {
         return this.m_lineCountArr;
      }
      
      public function getLineCountArr(param1:Array) : void
      {
         this.m_lineCountArr = param1;
         this.m_hasCalculateLine = true;
      }
      
      public function getSlotLevel(param1:int) : int
      {
         if(Boolean(this.m_orbmentSlotList))
         {
            if(Boolean(this.m_orbmentSlotList[param1]))
            {
               return this.m_orbmentSlotList[param1].level;
            }
         }
         return 0;
      }
      
      public function getLineItemArr() : Array
      {
         return this.m_lineItemArr;
      }
      
      public function get hasCalculateLineItem() : Boolean
      {
         return this.m_hasCalculateLineItem;
      }
      
      public function setLineItemArr(param1:Array) : void
      {
         this.m_hasCalculateLineItem = true;
         this.m_lineItemArr = param1;
      }
      
      public function get orbmentSkill() : int
      {
         return this.m_orbmentSkill;
      }
      
      public function set orbmentSkill(param1:int) : void
      {
         this.m_orbmentSkill = param1;
         this.m_soulBallSkillArr[4] = param1;
      }
      
      public function backUpInfo() : void
      {
         if(!this.m_hasGetOrbmentInfo)
         {
            return;
         }
         if(this.m_hasBackUp)
         {
            return;
         }
         this.m_hasBackUp = true;
         this.m_backUpOrbmentSlotList = [];
         var _loc1_:int = 1;
         while(_loc1_ <= 7)
         {
            if(Boolean(this.m_orbmentSlotList[_loc1_]))
            {
               this.m_backUpOrbmentSlotList[_loc1_] = {
                  "level":this.m_orbmentSlotList[_loc1_].level,
                  "item":this.m_orbmentSlotList[_loc1_].item
               };
            }
            _loc1_++;
         }
         this.m_backUpOrbmentSkill = this.m_orbmentSkill;
      }
      
      public function get hasBackUp() : Boolean
      {
         return this.m_hasBackUp;
      }
      
      public function recover() : void
      {
         if(Boolean(this.m_backUpOrbmentSlotList))
         {
            this.getOrbmentInfo(this.m_backUpOrbmentSlotList,this.m_backUpOrbmentSkill);
            this.m_backUpOrbmentSlotList = null;
            this.m_backUpOrbmentSkill = 0;
         }
      }
      
      public function getSaveArr() : Array
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         if(!this.m_hasGetOrbmentInfo || !this.m_hasBackUp)
         {
            return null;
         }
         var _loc1_:Array = [];
         var _loc2_:int = 1;
         while(_loc2_ <= 7)
         {
            _loc3_ = this.m_backUpOrbmentSlotList[_loc2_];
            _loc4_ = this.m_orbmentSlotList[_loc2_];
            if(Boolean(_loc3_) && Boolean(_loc4_))
            {
               if(_loc3_.item != _loc4_.item)
               {
                  _loc1_.push({
                     "slot":_loc2_ + this.itemId * 10,
                     "item":_loc4_.item
                  });
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function checkNeedToSave() : Boolean
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         if(!this.m_hasGetOrbmentInfo || !this.m_hasBackUp)
         {
            return false;
         }
         if(this.m_orbmentSkill != this.m_backUpOrbmentSkill)
         {
            return true;
         }
         var _loc1_:int = 1;
         while(_loc1_ <= 7)
         {
            _loc2_ = this.m_backUpOrbmentSlotList[_loc1_];
            _loc3_ = this.m_orbmentSlotList[_loc1_];
            if(Boolean(_loc2_) && Boolean(_loc3_))
            {
               if(_loc2_.item != _loc3_.item)
               {
                  return true;
               }
            }
            _loc1_++;
         }
         return false;
      }
      
      public function get backUpOrbmentSkill() : int
      {
         return this.m_backUpOrbmentSkill;
      }
      
      public function getDefaultSkill() : void
      {
         this.m_soulBallSkillArr[1] = this.getSkillId(this.itemId);
      }
      
      private function getSkillId(param1:int) : int
      {
         return int((param1 - 9000) * 10000 + 201);
      }
      
      public function get superEvolutionType() : int
      {
         return this.m_superEvolutionType;
      }
      
      public function set superEvolutionType(param1:int) : void
      {
         this.m_superEvolutionType = param1;
      }
      
      override public function get icon() : String
      {
         if(this.m_subType == 10014)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return "icon_10198";
               case 2:
                  return "icon_10199";
            }
         }
         if(this.m_subType == 10182)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return "icon_101821";
               case 2:
                  return "icon_101822";
            }
         }
         if(this.m_subType == 10405)
         {
            switch(this.m_superEvolutionType)
            {
               case 1:
                  return "icon_104051";
               case 2:
                  return "icon_104052";
            }
         }
         else if(this.m_awakeLevel >= 0 || this.m_iTraveler > 0)
         {
            if(this.soulSkinItem > 0)
            {
               return "icon_" + this.soulSkinItem;
            }
            return "icon_" + this.avatarResId;
         }
         if(this.ItemKind1 == DefineIk.IK1_SOUL_TREASURE)
         {
            return this.soulTreasureShow.ResId;
         }
         if(this.soulSkinItem > 0)
         {
            return "icon_" + this.soulSkinItem;
         }
         return super.icon;
      }
      
      public function get soulTreasureShow() : SoulTreasureShowXmlData
      {
         if(this.ItemKind1 != DefineIk.IK1_SOUL_TREASURE)
         {
            return null;
         }
         var _loc1_:int = this.ItemKind2;
         var _loc2_:int = 1;
         if(this.treasureLevel >= 5 && this.treasureLevel < 10)
         {
            _loc2_ = 2;
         }
         else if(this.treasureLevel == 10)
         {
            _loc2_ = 3;
         }
         _loc1_ = _loc1_ * 10 + _loc2_;
         return SoulModel.getInstance().getSoulTreasureShow().getValue(_loc1_);
      }
      
      public function get iTraveler() : int
      {
         return this.m_iTraveler;
      }
      
      public function set iTraveler(param1:int) : void
      {
         this.m_iTraveler = param1;
      }
      
      public function get weaponSoulLevel() : int
      {
         return this.m_iWeaponSoulLevel;
      }
      
      public function set weaponSoulLevel(param1:int) : void
      {
         this.m_iWeaponSoulLevel = param1;
      }
      
      public function get treasureLevel() : int
      {
         return this.m_iTreasureLevel;
      }
      
      public function set treasureLevel(param1:int) : void
      {
         this.m_iTreasureLevel = param1;
      }
      
      public function get treasureEquip() : int
      {
         return this.m_iEquipStatus;
      }
      
      public function set treasureEquip(param1:int) : void
      {
         this.m_iEquipStatus = param1;
      }
      
      public function get treasureProtect() : Boolean
      {
         return this.m_bTreasureProtect;
      }
      
      public function set treasureProtect(param1:Boolean) : void
      {
         this.m_bTreasureProtect = param1;
      }
      
      public function get weaponSoulType() : int
      {
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(this.itemId);
         if(!_loc1_)
         {
            return 0;
         }
         if(_loc1_.isLegend || quality == 4)
         {
            return 5;
         }
         return _loc1_.country;
      }
      
      public function readWeaponSoul(param1:ByteArray) : void
      {
         this.weaponSoulLevel = param1.readInt();
      }
      
      public function readInscription(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         if(!this.m_arrInscription)
         {
            this.m_arrInscription = new Array();
         }
         this.m_iInscriptionNum = param1.readInt();
         var _loc2_:int = param1.readInt();
         while(_loc3_ < _loc2_)
         {
            this.m_arrInscription.push(param1.readInt());
            _loc3_++;
         }
      }
      
      public function readSoulTreasure(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         if(!this.m_arrSoulTreasure)
         {
            this.m_arrSoulTreasure = new Array();
         }
         var _loc2_:int = param1.readInt();
         while(_loc3_ < _loc2_)
         {
            this.m_arrSoulTreasure.push(param1.readUTF());
            _loc3_++;
         }
      }
      
      public function get inscriptionNum() : int
      {
         return this.m_iInscriptionNum;
      }
      
      public function getInscriptionHole(param1:int) : int
      {
         if(param1 < 1 || this.m_arrInscription.length < param1)
         {
            return 0;
         }
         return this.m_arrInscription[param1 - 1];
      }
      
      public function getInscriptionFitHole() : int
      {
         var _loc2_:int = 0;
         var _loc1_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(this.itemId);
         var _loc3_:int = 1;
         while(_loc3_ <= this.inscriptionNum)
         {
            if(this.getInscriptionHole(_loc3_) == _loc1_.country)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getSoulTreasureVec() : Vector.<PropBaseData>
      {
         var _loc3_:String = null;
         var _loc4_:PropBaseData = null;
         var _loc1_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         var _loc2_:int = 1;
         while(_loc2_ <= 6)
         {
            _loc3_ = this.getSoulTreasure(_loc2_);
            if(_loc3_ != "")
            {
               _loc4_ = GameData.g_goodsList.getItem(_loc3_);
               if(Boolean(_loc4_))
               {
                  _loc1_.push(_loc4_);
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getSoulTreasure(param1:int) : String
      {
         if(this.m_arrSoulTreasure == null)
         {
            this.m_arrSoulTreasure = [];
         }
         if(param1 < 1 || this.m_arrSoulTreasure.length < param1)
         {
            return "";
         }
         return this.m_arrSoulTreasure[param1 - 1];
      }
      
      public function set treasureItem(param1:Dictionary) : void
      {
         this.m_dicTreasureItem = param1;
      }
      
      public function get treasureItem() : Dictionary
      {
         return this.m_dicTreasureItem;
      }
   }
}

