package data.soul
{
   import cfg.Global;
   import control.data.DataSkillControl;
   import data.BuffData;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import utils.HashMap;
   import utils.StringUtil;
   
   public class SoulModel
   {
      
      public static const REBIRTH_BASE_ATTR_RATE:Array = [1,1,1,1.05,1.08,1];
      
      public static const SOUL_ADD_POINT_RATE:Array = [40,0,1,5,6.6,6.6,6.6,6.6];
      
      public static const SOUL_BEAST_ABILITY:Array = [0,0.6,0.7,0.8,0.9,1,1.05,1.1,1.15,1.2,1.25,1.3,1.35,1.4,1.45,1.5,1.6,1.7,1.9,2.2,2.8];
      
      public static const SHU:int = 1;
      
      public static const WU:int = 2;
      
      public static const WEI:int = 3;
      
      public static const KING:int = 4;
      
      public static const WeapKind:Array = ["无","长枪","长棍","长鞭","巨剑","大斧","大刀","弓","电系","暗系","单剑","斩刀","笛","笔","长戟","重锤","镰刀","双剑","双爪","双锤","拳系","弩","暗器","陷阱","火系","水系","地系","光系"];
      
      private static const _instance:SoulModel = new SoulModel();
      
      private var m_actSoulDic:Dictionary;
      
      private var m_soulLvKeyBox:HashMap;
      
      private var m_soulAttrBox:HashMap;
      
      private var m_mapWeaponSoul:HashMap;
      
      private var m_mapInscription:HashMap;
      
      private var m_mapInscriptionPercent:HashMap;
      
      private var m_mapSoulTreasureOut:HashMap;
      
      private var m_mapSoulTreasureShow:HashMap;
      
      private var m_mapSoulTreasureBase:HashMap;
      
      private var m_mapSoulTreasurePercent:HashMap;
      
      private var m_mapSoulTreasureTrans:HashMap;
      
      private var m_mapSoulTreasureGod:HashMap;
      
      private var m_mapBeastBase:HashMap;
      
      private var m_mapBeastLvl:HashMap;
      
      private var m_mapBeastInt:HashMap;
      
      private var m_mapMentalMethod:HashMap;
      
      private var m_mapMentalMethodStrenthen:HashMap;
      
      private var m_mapMentalMethodAttr:HashMap;
      
      private var m_mapDeityWeapon:HashMap;
      
      private var m_mapDeityWeaponLuck:HashMap;
      
      private var m_receiveArr:Array;
      
      private var m_kCurTreasure:PropBaseData;
      
      private var m_curShowSoul:SoulSlotData;
      
      private var m_changePropRate:Array = [];
      
      public var m_propData:PropBaseData;
      
      private var m_arrExp:Array = [0.1,0.15,0.2,0.3];
      
      public function SoulModel()
      {
         super();
         this.m_actSoulDic = new Dictionary();
         this.m_soulLvKeyBox = new HashMap();
         this.m_soulAttrBox = new HashMap();
         this.m_mapWeaponSoul = new HashMap();
         this.m_mapInscription = new HashMap();
         this.m_mapInscriptionPercent = new HashMap();
         this.m_mapSoulTreasureOut = new HashMap();
         this.m_mapSoulTreasureShow = new HashMap();
         this.m_mapSoulTreasureBase = new HashMap();
         this.m_mapSoulTreasurePercent = new HashMap();
         this.m_mapSoulTreasureTrans = new HashMap();
         this.m_mapSoulTreasureGod = new HashMap();
         this.m_mapBeastBase = new HashMap();
         this.m_mapBeastLvl = new HashMap();
         this.m_mapBeastInt = new HashMap();
         this.m_mapDeityWeapon = new HashMap();
         this.m_mapMentalMethodAttr = new HashMap();
         this.m_mapMentalMethod = new HashMap();
         this.m_mapMentalMethodStrenthen = new HashMap();
         this.m_mapBeastLvl = new HashMap();
         this.m_mapBeastInt = new HashMap();
         this.m_mapDeityWeaponLuck = new HashMap();
         this.m_receiveArr = new Array(false,false,false,false);
      }
      
      public static function getInstance() : SoulModel
      {
         return _instance;
      }
      
      public function set curShowSoul(param1:SoulSlotData) : void
      {
         this.m_curShowSoul = param1;
      }
      
      public function get curShowSoul() : SoulSlotData
      {
         if(Boolean(this.m_curShowSoul))
         {
            return this.m_curShowSoul;
         }
         return this.getSoul(GameData.me.slotID);
      }
      
      public function set curTreasure(param1:PropBaseData) : void
      {
         this.m_kCurTreasure = param1;
      }
      
      public function get curTreasure() : PropBaseData
      {
         return this.m_kCurTreasure;
      }
      
      private function initRateCFG() : void
      {
         var _loc1_:XML = null;
         var _loc3_:XMLList = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:XML = Global.g_ResourcesManager.getResXML("propSoulWalkerPropRate");
         if(Boolean(_loc2_))
         {
            _loc3_ = _loc2_..item;
            for each(_loc1_ in _loc3_)
            {
               _loc4_ = int(_loc1_.@WalkerType);
               _loc5_ = int(_loc1_.@Prop);
               _loc6_ = int(_loc1_.@Value);
               this.m_changePropRate.push([_loc4_,_loc5_,_loc6_]);
            }
         }
      }
      
      public function getWalkerPropRate(param1:int, param2:int) : int
      {
         if(this.m_changePropRate.length == 0)
         {
            this.initRateCFG();
         }
         var _loc3_:int = 100;
         var _loc4_:int = 0;
         while(_loc4_ < this.m_changePropRate.length)
         {
            if(param1 == this.m_changePropRate[_loc4_][0] && param2 == this.m_changePropRate[_loc4_][1])
            {
               _loc3_ = int(this.m_changePropRate[_loc4_][2]);
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function getCurSoulId() : int
      {
         if(Boolean(this.m_curShowSoul))
         {
            return this.m_curShowSoul.slotId;
         }
         return GameData.me.slotID;
      }
      
      public function getEmptySlot() : int
      {
         var _loc1_:SoulSlotData = null;
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc1_ = this.m_actSoulDic[_loc2_] as SoulSlotData;
            if(!_loc1_ || !_loc1_.ball)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return 0;
      }
      
      public function haveReceived() : Boolean
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.m_receiveArr.length)
         {
            if(Boolean(this.m_receiveArr[_loc1_]))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function isReceived(param1:int) : Boolean
      {
         if(param1 >= SHU && param1 <= KING)
         {
            return this.m_receiveArr[param1 - 1];
         }
         return true;
      }
      
      public function setReceived(param1:int) : void
      {
         if(param1 >= SHU && param1 <= KING)
         {
            this.m_receiveArr[param1 - 1] = true;
         }
      }
      
      public function addSoul(param1:SoulSlotData) : void
      {
         this.m_actSoulDic[param1.slotId] = param1;
      }
      
      public function getSoul(param1:int) : SoulSlotData
      {
         return this.m_actSoulDic[param1];
      }
      
      public function removeSoul(param1:int) : void
      {
         delete this.m_actSoulDic[param1];
      }
      
      public function getSoulDic() : Dictionary
      {
         return this.m_actSoulDic;
      }
      
      public function soulIsEquiped(param1:int) : Boolean
      {
         var _loc2_:SoulSlotData = null;
         for each(_loc2_ in this.m_actSoulDic)
         {
            if(_loc2_.itemId == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getMaxLevel() : int
      {
         var _loc2_:int = 0;
         var _loc3_:SoulSlotData = null;
         var _loc1_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = this.m_actSoulDic[_loc2_] as SoulSlotData;
            if(Boolean(_loc3_) && Boolean(_loc3_.ball) && _loc3_.ball.soulBallLv > _loc1_)
            {
               _loc1_ = _loc3_.ball.soulBallLv;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function updateSkill(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:SoulSlotData = this.m_actSoulDic[param1];
         if(_loc4_ == null)
         {
            return;
         }
         if(param2 > 0)
         {
            if(param2 <= 6)
            {
               _loc4_.ball.soulBallSkillArr[param2 - 1] = param3;
            }
            else if(param2 >= 8 && param2 < 14)
            {
               _loc4_.ball.soulBallActiveSkill[param2 - 8] = param3;
            }
            else if(param2 >= 14 && param2 <= 21)
            {
               _loc4_.ball.soulBallPassiveSkill[param2 - 14] = param3;
            }
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.SOUL_SKILL_CHANGE));
      }
      
      public function getSkill(param1:int) : Array
      {
         var _loc2_:SoulSlotData = this.m_actSoulDic[param1];
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.ball.soulBallSkillArr;
      }
      
      public function getLevelKeyBox() : HashMap
      {
         return this.m_soulLvKeyBox;
      }
      
      public function getAttrKeyBox() : HashMap
      {
         return this.m_soulAttrBox;
      }
      
      public function getSoulNameByID(param1:int) : String
      {
         var _loc2_:SoulSlotXmlData = this.m_soulAttrBox.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.name;
         }
         return "";
      }
      
      public function getGodSelectedSouls() : Array
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.m_soulAttrBox.content)
         {
            if(_loc2_.weaponGhostOpen)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function canPK() : Boolean
      {
         var _loc1_:SoulSlotData = null;
         var _loc3_:int = 0;
         var _loc5_:Boolean = false;
         var _loc2_:Array = [];
         var _loc4_:int = 0;
         for each(_loc1_ in this.m_actSoulDic)
         {
            if(Boolean(_loc1_.ball))
            {
               _loc5_ = true;
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length)
               {
                  if(_loc2_[_loc3_] == _loc1_.itemId)
                  {
                     _loc5_ = false;
                     break;
                  }
                  _loc3_++;
               }
               if(_loc5_)
               {
                  _loc2_.push(_loc1_.itemId);
                  _loc4_++;
               }
            }
         }
         if(_loc4_ >= 3)
         {
            return true;
         }
         return false;
      }
      
      public function getSoulExtendAttr(param1:PropBaseData) : SoulAttrData
      {
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc10_:Number = NaN;
         var _loc12_:int = 0;
         this.m_propData = param1;
         var _loc2_:SoulAttrData = new SoulAttrData();
         _loc2_.mp = 0;
         var _loc3_:int = 0;
         _loc3_ = param1.extendAbilityLevel;
         if(_loc3_ == 0)
         {
            return _loc2_;
         }
         var _loc4_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(param1.extendAbility);
         var _loc5_:Array = [];
         var _loc8_:int = param1.m_soulImproveQuality;
         var _loc9_:Number = SoulAbilityExtend.getInstance().getImproveQualityRate(_loc8_) / 100;
         var _loc11_:Array = [];
         if(Boolean(_loc4_) && _loc4_.id > 0)
         {
            _loc6_ = _loc4_.abilitys[_loc3_ - 1];
            if(Boolean(_loc6_))
            {
               _loc12_ = 0;
               while(_loc12_ < _loc6_.length)
               {
                  _loc7_ = int(_loc6_[_loc12_]);
                  _loc10_ = Number(_loc6_[_loc12_]);
                  if(_loc3_ > 0)
                  {
                     _loc11_[_loc12_] = _loc10_ * _loc9_;
                  }
                  _loc12_++;
               }
               _loc2_.hp = _loc6_[1] + _loc11_[1];
               _loc2_.atk = _loc6_[2] + _loc11_[2];
               _loc2_.def = _loc6_[3] + _loc11_[3];
               _loc2_.hit = _loc6_[4] + _loc11_[4];
               _loc2_.jouk = _loc6_[5] + _loc11_[5];
               _loc2_.knowing = _loc6_[6] + _loc11_[6];
               _loc2_.ten = _loc6_[7] + _loc11_[7];
               _loc2_.mp = _loc6_[8] + _loc11_[8];
            }
         }
         return _loc2_;
      }
      
      public function getSoulAttr(param1:PropBaseData) : SoulAttrData
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:SoulAttrData = new SoulAttrData();
         var _loc3_:SoulSlotXmlData = this.getAttrKeyBox().getValue(param1.itemId);
         if(_loc3_ == null || param1 == null)
         {
            return null;
         }
         var _loc4_:SoulAttrData = this.getSoulExtendAttr(param1);
         var _loc5_:Number = param1.soulBallQuality / 100;
         var _loc6_:Number = 1;
         if(param1.soulRebirth > 0)
         {
            _loc6_ = Number(REBIRTH_BASE_ATTR_RATE[param1.quality]);
            _loc7_ = 0;
            _loc8_ = 1;
            while(_loc8_ <= param1.soulSealList.length)
            {
               if(param1.soulSealList[_loc8_] > 0)
               {
                  _loc6_ += 0.005;
               }
               _loc8_++;
            }
         }
         _loc2_.hp = _loc4_.hp + _loc3_.startParam[0] + _loc3_.soulInt[0] * (param1.soulBallLv - 1) * _loc5_ * _loc6_;
         _loc2_.def = _loc4_.def + _loc3_.startParam[2] + _loc3_.soulInt[2] * (param1.soulBallLv - 1) * _loc5_ * _loc6_;
         _loc2_.jouk = _loc4_.jouk + _loc3_.startParam[4] + _loc3_.soulInt[4] * (param1.soulBallLv - 1) * _loc5_ * _loc6_;
         _loc2_.ten = _loc4_.ten + _loc3_.startParam[6] + _loc3_.soulInt[6] * (param1.soulBallLv - 1) * _loc5_ * _loc6_;
         if(param1.deityWeaponId != "")
         {
            _loc2_.atk = _loc4_.atk + _loc3_.startParam[1] - _loc3_.deityWeaponStartParam[0] + (_loc3_.soulInt[1] - _loc3_.deityWeaponInt[0]) * (param1.soulBallLv - 1) * _loc5_ * _loc6_ + (_loc3_.deityWeaponStartParam[0] + _loc3_.deityWeaponInt[0] * (param1.soulBallLv - 1) * param1.deityWeaponQuality * _loc6_);
            _loc2_.hit = _loc4_.hit + _loc3_.startParam[3] - _loc3_.deityWeaponStartParam[1] + (_loc3_.soulInt[3] - _loc3_.deityWeaponInt[1]) * (param1.soulBallLv - 1) * _loc5_ * _loc6_ + (_loc3_.deityWeaponStartParam[1] + _loc3_.deityWeaponInt[1] * (param1.soulBallLv - 1) * param1.deityWeaponQuality * _loc6_);
            _loc2_.knowing = _loc4_.knowing + _loc3_.startParam[5] - _loc3_.deityWeaponStartParam[2] + (_loc3_.soulInt[5] - _loc3_.deityWeaponInt[2]) * (param1.soulBallLv - 1) * _loc5_ * _loc6_ + (_loc3_.deityWeaponStartParam[2] + _loc3_.deityWeaponInt[2] * (param1.soulBallLv - 1) * param1.deityWeaponQuality * _loc6_);
         }
         else
         {
            _loc2_.atk = _loc4_.atk + _loc3_.startParam[1] + _loc3_.soulInt[1] * (param1.soulBallLv - 1) * _loc5_ * _loc6_;
            _loc2_.hit = _loc4_.hit + _loc3_.startParam[3] + _loc3_.soulInt[3] * (param1.soulBallLv - 1) * _loc5_ * _loc6_;
            _loc2_.knowing = _loc4_.knowing + _loc3_.startParam[5] + _loc3_.soulInt[5] * (param1.soulBallLv - 1) * _loc5_ * _loc6_;
         }
         _loc2_.mp = _loc4_.mp + 100;
         return _loc2_;
      }
      
      public function getIntegratedAttr(param1:SoulAttrData, param2:PropBaseData) : int
      {
         return (param1.hp + param1.atk * 40 + param1.def * 8 + (param1.hit + param1.jouk + param1.knowing + param1.ten) * 6) / 15 - param2.soulBallLv * 15;
      }
      
      public function getMaxAttr(param1:PropBaseData) : SoulAttrData
      {
         var _loc2_:SoulAttrData = new SoulAttrData();
         var _loc3_:SoulSlotXmlData = this.getAttrKeyBox().getValue(param1.itemId);
         if(_loc3_ == null || param1 == null)
         {
            return null;
         }
         _loc2_.hp = _loc3_.startParam[0] + _loc3_.soulInt[0] * 99;
         _loc2_.atk = _loc3_.startParam[1] + _loc3_.soulInt[1] * 99;
         _loc2_.def = _loc3_.startParam[2] + _loc3_.soulInt[2] * 99;
         _loc2_.hit = _loc3_.startParam[3] + _loc3_.soulInt[3] * 99;
         _loc2_.jouk = _loc3_.startParam[4] + _loc3_.soulInt[4] * 99;
         _loc2_.knowing = _loc3_.startParam[5] + _loc3_.soulInt[5] * 99;
         _loc2_.ten = _loc3_.startParam[6] + _loc3_.soulInt[6] * 99;
         _loc2_.mp = 100;
         return _loc2_;
      }
      
      public function addBuffAttr(param1:PropBaseData, param2:SoulAttrData) : void
      {
         var _loc5_:int = 0;
         var _loc6_:BuffData = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc3_:Array = param1.soulBallPassiveSkill;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = int(_loc3_[_loc4_]);
            _loc6_ = DataSkillControl.getInstance().readBuffCFG(_loc5_);
            if(_loc6_)
            {
               _loc7_ = _loc6_.values;
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  _loc9_ = StringUtil.extractStringToArray(_loc7_[_loc8_]);
                  if(_loc9_[0] == "ADD")
                  {
                     switch(_loc9_[1])
                     {
                        case "MAX_HP":
                           param2.hp += int(_loc9_[2]);
                           break;
                        case "MAX_MP":
                           param2.mp += int(_loc9_[2]);
                           break;
                        case "ATK":
                           param2.atk += int(_loc9_[2]);
                           break;
                        case "DEF":
                           param2.def += int(_loc9_[2]);
                           break;
                        case "CRITICAL":
                           param2.knowing += int(_loc9_[2]);
                           break;
                        case "PARRY":
                           param2.jouk += int(_loc9_[2]);
                           break;
                        case "TEN":
                           param2.ten += int(_loc9_[2]);
                           break;
                        case "HIT":
                           param2.hit += int(_loc9_[2]);
                     }
                  }
                  else if(_loc9_[0] == "MUL")
                  {
                  }
                  _loc8_++;
               }
            }
            _loc4_++;
         }
      }
      
      public function getMinAttr(param1:PropBaseData) : SoulAttrData
      {
         var _loc2_:SoulAttrData = new SoulAttrData();
         var _loc3_:SoulSlotXmlData = this.getAttrKeyBox().getValue(param1.itemId);
         if(_loc3_ == null || param1 == null)
         {
            return null;
         }
         var _loc4_:Number = param1.soulBallQuality / 100;
         _loc2_.hp = _loc3_.startParam[0] + _loc3_.soulInt[0] * 9 * _loc4_;
         _loc2_.atk = _loc3_.startParam[1] + _loc3_.soulInt[1] * 9 * _loc4_;
         _loc2_.def = _loc3_.startParam[2] + _loc3_.soulInt[2] * 9 * _loc4_;
         _loc2_.hit = _loc3_.startParam[3] + _loc3_.soulInt[3] * 9 * _loc4_;
         _loc2_.jouk = _loc3_.startParam[4] + _loc3_.soulInt[4] * 9 * _loc4_;
         _loc2_.knowing = _loc3_.startParam[5] + _loc3_.soulInt[5] * 9 * _loc4_;
         _loc2_.ten = _loc3_.startParam[6] + _loc3_.soulInt[6] * 9 * _loc4_;
         return _loc2_;
      }
      
      public function getSoulIndexBySoulId(param1:int, param2:Function = null) : int
      {
         var _loc3_:SoulSlotData = null;
         var _loc4_:int = 0;
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            _loc3_ = this.m_actSoulDic[_loc4_] as SoulSlotData;
            if(_loc3_)
            {
               if(!(param2 != null && !param2(_loc3_.ball)))
               {
                  if(_loc3_.itemId == param1)
                  {
                     return _loc4_;
                  }
               }
            }
            _loc4_++;
         }
         return 0;
      }
      
      public function getSoulIndexBySpecId(param1:String) : int
      {
         var _loc2_:SoulSlotData = null;
         var _loc3_:int = 0;
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = this.m_actSoulDic[_loc3_] as SoulSlotData;
            if(_loc2_)
            {
               if(Boolean(_loc2_.ball) && _loc2_.ball.specId == param1)
               {
                  return _loc3_;
               }
            }
            _loc3_++;
         }
         return 0;
      }
      
      public function travelerExp(param1:PropBaseData, param2:int) : int
      {
         return this.travelerExpByLevel(param1,param2,param1.soulBallLv + 1);
      }
      
      public function travelerExpByLevel(param1:PropBaseData, param2:int, param3:int) : int
      {
         var _loc4_:int = 0;
         if(param1.iTraveler > 1)
         {
            if(param3 > 100)
            {
               _loc4_ = param2;
            }
            else if(param3 > 90)
            {
               _loc4_ = param2 * (1 + this.m_arrExp[3]);
            }
            else if(param3 > 80)
            {
               _loc4_ = param2 * (1 + this.m_arrExp[2]);
            }
            else if(param3 > 70)
            {
               _loc4_ = param2 * (1 + this.m_arrExp[1]);
            }
            else if(param3 > 60)
            {
               _loc4_ = param2 * (1 + this.m_arrExp[0]);
            }
            else
            {
               _loc4_ = param2;
            }
            return _loc4_;
         }
         return param2;
      }
      
      public function getWeaponSoul() : HashMap
      {
         return this.m_mapWeaponSoul;
      }
      
      public function getInscription() : HashMap
      {
         return this.m_mapInscription;
      }
      
      public function getInscriptionPercent() : HashMap
      {
         return this.m_mapInscriptionPercent;
      }
      
      public function getSoulTreasureOut() : HashMap
      {
         return this.m_mapSoulTreasureOut;
      }
      
      public function getSoulTreasureShow() : HashMap
      {
         return this.m_mapSoulTreasureShow;
      }
      
      public function getSoulTreasureBase() : HashMap
      {
         return this.m_mapSoulTreasureBase;
      }
      
      public function getSoulTreasurePercent() : HashMap
      {
         return this.m_mapSoulTreasurePercent;
      }
      
      public function getSoulTreasureTrans() : HashMap
      {
         return this.m_mapSoulTreasureTrans;
      }
      
      public function getSoulTreasureGod() : HashMap
      {
         return this.m_mapSoulTreasureGod;
      }
      
      public function getBeastBase() : HashMap
      {
         return this.m_mapBeastBase;
      }
      
      public function getBeastLvl() : HashMap
      {
         return this.m_mapBeastLvl;
      }
      
      public function getBeastInt() : HashMap
      {
         return this.m_mapBeastInt;
      }
      
      public function getDeityWeapon() : HashMap
      {
         return this.m_mapDeityWeapon;
      }
      
      public function getDeityWeaponLuck() : HashMap
      {
         return this.m_mapDeityWeaponLuck;
      }
      
      public function getMentalMethod() : HashMap
      {
         return this.m_mapMentalMethod;
      }
      
      public function getMentalMethodAttr() : HashMap
      {
         return this.m_mapMentalMethodAttr;
      }
      
      public function getMentalMethodStrenthen() : HashMap
      {
         return this.m_mapMentalMethodStrenthen;
      }
   }
}

