package data.soulAttrCalculater
{
   import cfg.Global;
   import control.data.DataSkillControl;
   import data.BuffData;
   import data.GameData;
   import data.beast.BeastIntXmlData;
   import data.beast.BeastXmlData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.InscriptionXmlData;
   import data.soul.SoulAttrData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soul.SoulTreasureBaseXmlData;
   import data.soul.SoulTreasurePercentXmlData;
   import data.soul.WeaponSoulXmlData;
   import data.weaponSystem.WeaponStarUpConfigData;
   import data.weaponSystem.WeaponStarUpConfigDataItem;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class SoulAttrCalculater
   {
      
      private static var g_instance:SoulAttrCalculater;
      
      public static const ATTR_START:int = 0;
      
      public static const MAX_HP:int = 0;
      
      public static const MAX_MP:int = 1;
      
      public static const ATK:int = 2;
      
      public static const DEF:int = 3;
      
      public static const CRITICAL:int = 4;
      
      public static const PARRY:int = 5;
      
      public static const TEN:int = 6;
      
      public static const HIT:int = 7;
      
      public static const ATTR_END:int = 7;
      
      private static const ATTR:Array = [["MAX_HP",100,0],["MAX_MP",101,1],["ATK",102,2],["DEF",103,3],["CRITICAL",104,4],["PARRY",105,5],["TEN",106,6],["HIT",107,7]];
      
      public static const ATTR_NAME:Array = ["气血","内力","攻击","防御","暴击","闪避","坚韧","命中"];
      
      public static const ADD_POINT_ATTR_NAME:Array = ["","MAX_HP","ATK","DEF","HIT","PARRY","CRITICAL","TEN"];
      
      private var m_soulAttr:Array;
      
      private var m_equipAttr:Array;
      
      private var m_orbmentAttr:Array;
      
      private var m_skinAttr:Array;
      
      private var m_beastAttr:Array;
      
      private var m_foundAttr:Array;
      
      private var m_enhanceAttr:Array;
      
      private var m_addPointAttr:Array;
      
      private var m_buffAttrAdd:Array;
      
      private var m_buffAttrMul:Array;
      
      private var m_finalAttr:Array;
      
      private var m_maxAttr:Array;
      
      private var m_qiHunAttr:Array;
      
      private var m_combat:int;
      
      private var m_skinCombat:int;
      
      private var m_beastCombat:int;
      
      private var m_beastCombat1:int;
      
      private var m_weaponOrbmentCombat:int;
      
      private var m_weaponOrbmentDesc:Array = [];
      
      private var m_beastDesc:Array = [];
      
      private var m_orbmentCombat:int;
      
      private var m_maxLvCombat:int;
      
      private var m_attrEnhanceCombat:int;
      
      private var m_qiHunCombat:int;
      
      private var m_weaponOrbmentAttr:Array;
      
      private var m_qiHunGhostCfgList:Object;
      
      private var m_qiHunScoreCfgList:Object;
      
      private var qualityCfgList:Object;
      
      private var m_foundSoulConfList:Array;
      
      private var lastAttrId:int;
      
      private var m_dicTravelerShield:Dictionary;
      
      private var m_dicTravelerRevenge:Dictionary;
      
      public function SoulAttrCalculater()
      {
         super();
         this.initTraveler();
      }
      
      public static function getInstance() : SoulAttrCalculater
      {
         if(g_instance == null)
         {
            g_instance = new SoulAttrCalculater();
         }
         return g_instance;
      }
      
      public static function getAttrIdx(param1:String) : int
      {
         var _loc2_:int = MAX_HP;
         switch(param1)
         {
            case "MAX_HP":
               _loc2_ = MAX_HP;
               break;
            case "MAX_MP":
               _loc2_ = MAX_MP;
               break;
            case "ATK":
               _loc2_ = ATK;
               break;
            case "DEF":
               _loc2_ = DEF;
               break;
            case "CRITICAL":
               _loc2_ = CRITICAL;
               break;
            case "PARRY":
               _loc2_ = PARRY;
               break;
            case "TEN":
               _loc2_ = TEN;
               break;
            case "HIT":
               _loc2_ = HIT;
         }
         return _loc2_;
      }
      
      public function calcAttr(param1:PropBaseData) : void
      {
         this.resetAttr();
         this.calcSoulAttr(param1);
         this.calcOrbmentAttr(param1);
         this.calcWeaponOrbmentAttr(param1);
         this.calcWeaponSoulAttr(param1);
         this.calcInscriptionAttr(param1);
         this.calcSoulTreasureAttr(param1);
         this.calcBuffAttr(param1);
         this.calAwakeAttr(param1);
         this.calTravelerAttr(param1);
         this.calSkinAttr(param1);
         this.calAddPointAttr(param1);
         this.calBeastAttr(param1);
         this.calFoundAttr(param1);
         this.calcEnhanceAttr(param1);
         this.calcQiHunAttr(param1);
         this.calcFinalAttr(param1);
      }
      
      private function calcQiHunAttr(param1:PropBaseData) : void
      {
         this.m_qiHunCombat = 0;
         this.m_qiHunAttr = [0,0,0,0,0,0,0,0];
         if(!param1 || !param1.weaponGhost)
         {
            return;
         }
         if(!this.m_qiHunGhostCfgList)
         {
            this.initQiHunGhostCFG();
         }
         if(!this.m_qiHunScoreCfgList)
         {
            this.initQiHunScoreCFG();
         }
         var _loc2_:int = this.getQiHunScoreTotal(param1.weaponGhost);
         var _loc3_:Object = this.getQiHunScoreCfgByTotal(_loc2_);
         var _loc4_:Array = this.getQiHunAttrDescArr(_loc3_);
         if(Boolean(_loc4_) && _loc4_.length > 0)
         {
            this.addEquipAttrArr(_loc4_,this.m_qiHunAttr);
         }
         this.m_qiHunCombat = this.getCompareCombatByAttrArr(this.m_qiHunAttr);
      }
      
      private function initQiHunGhostCFG() : void
      {
         this.m_qiHunGhostCfgList = Global.g_ResourcesManager.getResXMLObject("propWeaponGhost");
      }
      
      private function initQiHunScoreCFG() : void
      {
         this.m_qiHunScoreCfgList = Global.g_ResourcesManager.getResXMLObject("propWeaponGhostScore");
      }
      
      private function getQiHunScoreTotal(param1:Array) : int
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            if(Boolean(_loc3_) && _loc3_.length >= 3)
            {
               _loc2_ += this.getQiHunScoreByIdAndLevel(int(_loc3_[0]),int(_loc3_[2]));
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function getQiHunScoreByIdAndLevel(param1:int, param2:int) : int
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         if(!this.m_qiHunGhostCfgList || param1 <= 0 || param2 <= 0)
         {
            return 0;
         }
         for each(_loc3_ in this.m_qiHunGhostCfgList)
         {
            if(Boolean(_loc3_) && !(_loc3_ is String))
            {
               if(int(_loc3_["id"]) == param1 || int(_loc3_["ID"]) == param1)
               {
                  _loc4_ = StringUtil.extractStringToArray(String(_loc3_["Score"]));
                  if(Boolean(_loc4_) && _loc4_.length >= param2)
                  {
                     return int(_loc4_[param2 - 1]);
                  }
                  return 0;
               }
            }
         }
         return 0;
      }
      
      private function getQiHunScoreCfgByTotal(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         if(!this.m_qiHunScoreCfgList)
         {
            return null;
         }
         for each(_loc2_ in this.m_qiHunScoreCfgList)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc4_ = _loc2_;
               _loc3_ = this.parseQiHunRange(String(_loc2_["Rang"]));
               if(_loc3_.length >= 2 && param1 >= int(_loc3_[0]) && param1 < int(_loc3_[1]))
               {
                  return _loc2_;
               }
            }
         }
         if(Boolean(_loc4_))
         {
            _loc3_ = this.parseQiHunRange(String(_loc4_["Rang"]));
            if(_loc3_.length >= 2 && param1 >= int(_loc3_[1]))
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      private function parseQiHunRange(param1:String) : Array
      {
         if(!param1)
         {
            return [];
         }
         return StringUtil.extractStringToArray(param1);
      }
      
      private function getQiHunAttrDescArr(param1:Object) : Array
      {
         var _loc2_:Array = [];
         if(!param1)
         {
            return _loc2_;
         }
         var _loc3_:String = String(param1["Attr"]);
         var _loc4_:Array = Boolean(_loc3_) ? _loc3_.split(";") : [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(Boolean(_loc4_[_loc5_]) && _loc4_[_loc5_] != "")
            {
               _loc2_.push(_loc4_[_loc5_]);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function getCompareCombatByAttrArr(param1:Array) : int
      {
         if(!param1)
         {
            return 0;
         }
         return int((param1[MAX_HP] + param1[ATK] * 40 + param1[DEF] * 8 + (param1[HIT] + param1[PARRY] + param1[CRITICAL] + param1[TEN]) * 6) / 15);
      }
      
      private function initQualityCFG() : void
      {
         this.qualityCfgList = Global.g_ResourcesManager.getResXMLObject("propSkillSlotEnhanceQuality");
      }
      
      public function getAttrNumberAdd(param1:int, param2:int) : Array
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc3_:Array = [];
         for each(_loc4_ in this.qualityCfgList)
         {
            if(Boolean(_loc4_) && !(_loc4_ is String))
            {
               _loc5_ = int(_loc4_["Quality"]);
               if(_loc5_ == param1)
               {
                  _loc6_ = 0;
                  while(_loc6_ < 8)
                  {
                     if(ATTR[_loc6_][1] == param2)
                     {
                        _loc7_ = ATTR[_loc6_][0];
                        return [param2,Number(_loc4_[_loc7_])];
                     }
                     _loc6_++;
                  }
               }
            }
         }
         return null;
      }
      
      private function initFoundSoulCFG() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSoulCastingLevel");
         if(!_loc1_)
         {
            throw new Error("propSoulCastingLevel 配置不存在");
         }
         this.m_foundSoulConfList = [];
         for each(_loc2_ in _loc1_)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["id"]);
               this.m_foundSoulConfList[_loc3_ - 1] = _loc2_;
            }
         }
      }
      
      private function calcEnhanceAttr(param1:PropBaseData) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(!this.qualityCfgList)
         {
            this.initQualityCFG();
         }
         this.m_attrEnhanceCombat = 0;
         this.m_enhanceAttr = [0,0,0,0,0,0,0,0];
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:Array = param1.soulSkillEnhanceInfoList;
         var _loc5_:int = int(_loc4_.length);
         if(_loc5_ > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < 3)
            {
               _loc3_[_loc6_] = this.getAttrNumberAdd(_loc4_[_loc6_][1],_loc4_[_loc6_][2]);
               if(_loc3_[_loc6_] != null)
               {
                  _loc2_[_loc6_] = [_loc3_[_loc6_][0],this.getCompareCombatEnhance(_loc3_[_loc6_]),_loc3_[_loc6_][1]];
                  _loc7_ = 0;
                  while(_loc7_ <= 7)
                  {
                     if(ATTR[_loc7_][1] == _loc2_[_loc6_][0])
                     {
                        if(this.lastAttrId != _loc2_[_loc6_][0])
                        {
                           this.m_enhanceAttr[_loc7_] = _loc3_[_loc6_][1];
                           this.lastAttrId = _loc3_[_loc6_][0];
                        }
                        else
                        {
                           this.m_enhanceAttr[_loc7_] += _loc3_[_loc6_][1];
                        }
                     }
                     _loc7_++;
                  }
               }
               _loc6_++;
            }
         }
         this.getZhanLiDesc(_loc2_);
      }
      
      private function getCompareCombatEnhance(param1:Array) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:Array = [];
         if(param1 != null)
         {
            _loc2_[param1[0]] = int(param1[1]);
            _loc3_ = int(_loc2_[100]);
            _loc4_ = int(_loc2_[102]);
            _loc5_ = int(_loc2_[103]);
            _loc6_ = int(_loc2_[107]);
            _loc7_ = int(_loc2_[105]);
            _loc8_ = int(_loc2_[104]);
            _loc9_ = int(_loc2_[106]);
            return int((_loc3_ + _loc4_ * 40 + _loc5_ * 8 + (_loc6_ + _loc7_ + _loc8_ + _loc9_) * 6) / 15);
         }
         return 0;
      }
      
      private function getZhanLiDesc(param1:Array) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         if(Boolean(param1))
         {
            _loc2_ = param1;
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               if(Boolean(_loc2_[_loc6_]))
               {
                  _loc3_.push([_loc2_[_loc6_][0],_loc2_[_loc6_][1],_loc2_[_loc6_][2]]);
               }
               _loc6_++;
            }
         }
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ += _loc3_[_loc5_][1];
            _loc5_++;
         }
         this.m_attrEnhanceCombat = _loc4_;
      }
      
      private function calFoundAttr(param1:PropBaseData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc2_:int = param1.soulCastingId;
         if(_loc2_ > 0)
         {
            if(!this.m_foundSoulConfList)
            {
               this.initFoundSoulCFG();
            }
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = this.m_foundSoulConfList[_loc3_];
               if(Boolean(_loc4_))
               {
                  _loc5_ = StringUtil.extractStringToArray(_loc4_["attr"]);
                  _loc6_ = [];
                  if(Boolean(_loc5_))
                  {
                     _loc6_.push(_loc5_[0] + "," + _loc5_[1] + "," + _loc5_[2]);
                     this.addEquipAttrArr(_loc6_);
                     this.addEquipAttrArr(_loc6_,this.m_foundAttr);
                  }
               }
               _loc3_++;
            }
         }
      }
      
      private function calSkinAttr(param1:PropBaseData) : void
      {
         var _loc2_:PropFitData = null;
         if(param1.soulSkinItem > 0)
         {
            _loc2_ = GameData.g_propList.getProp(param1.soulSkinItem) as PropFitData;
            if(Boolean(_loc2_))
            {
               this.addEquipAttrArr(_loc2_.descString);
               this.addEquipAttrArr(_loc2_.descString,this.m_skinAttr);
            }
         }
      }
      
      private function calAddPointAttr(param1:PropBaseData) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:String = null;
         if(param1.soulRebirth > 0)
         {
            _loc2_ = param1.soulAddPointList;
            if(Boolean(_loc2_) && _loc2_.length > 0)
            {
               _loc3_ = 101;
               while(_loc3_ < _loc2_.length)
               {
                  _loc4_ = [];
                  _loc5_ = "";
                  if(Boolean(_loc2_[_loc3_]) && _loc2_[_loc3_] > 0)
                  {
                     _loc5_ = "ADD," + ADD_POINT_ATTR_NAME[_loc3_ % 100] + "," + Math.floor(_loc2_[_loc3_] * SoulModel.SOUL_ADD_POINT_RATE[SoulAttrCalculater.getInstance().getAttrKey(_loc3_ % 100)]);
                     _loc4_.push(_loc5_);
                     this.addEquipAttrArr(_loc4_);
                     this.addEquipAttrArr(_loc4_,this.m_addPointAttr);
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      private function calBeastAttr(param1:PropBaseData) : void
      {
         var _loc2_:Array = null;
         var _loc3_:BeastXmlData = null;
         var _loc4_:BeastIntXmlData = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         this.m_beastCombat1 = 0;
         this.m_beastDesc = [];
         if(param1.beastSlot > 0 && param1.soulBallLv >= 100)
         {
            _loc2_ = param1.getBeastInfo(param1.beastSlot);
            _loc3_ = SoulModel.getInstance().getBeastBase().getValue(_loc2_[0]);
            _loc4_ = SoulModel.getInstance().getBeastInt().getValue(_loc2_[2]);
            if(Boolean(_loc3_))
            {
               _loc5_ = 0;
               _loc6_ = 0;
               _loc7_ = 0;
               _loc8_ = _loc4_.rate;
               if(Boolean(_loc3_))
               {
                  _loc9_ = 2000 * _loc2_[1] / 20 * _loc2_[3] / 20;
                  _loc5_ = (_loc3_.startParam[0] + (_loc2_[3] - 1) * _loc3_.attrInt[0] * SoulModel.SOUL_BEAST_ABILITY[_loc2_[1]]) * _loc8_;
                  _loc5_ += _loc9_;
                  _loc6_ = (_loc3_.startParam[1] + (_loc2_[3] - 1) * _loc3_.attrInt[1] * SoulModel.SOUL_BEAST_ABILITY[_loc2_[1]]) * _loc8_;
                  _loc7_ = (_loc3_.startParam[2] + (_loc2_[3] - 1) * _loc3_.attrInt[2] * SoulModel.SOUL_BEAST_ABILITY[_loc2_[1]]) * _loc8_;
               }
               _loc5_ *= 1 + this.m_buffAttrMul[1];
               _loc6_ *= 1 + this.m_buffAttrMul[2];
               _loc7_ *= 1 + this.m_buffAttrMul[3];
               this.m_beastCombat1 = int((_loc5_ + _loc6_ * 40 + _loc7_ * 8) / 15);
               this.m_beastDesc.push("ADD," + ADD_POINT_ATTR_NAME[1] + "," + Math.floor(_loc5_));
               this.m_beastDesc.push("ADD," + ADD_POINT_ATTR_NAME[2] + "," + Math.floor(_loc6_));
               this.m_beastDesc.push("ADD," + ADD_POINT_ATTR_NAME[3] + "," + Math.floor(_loc7_));
               this.addEquipAttrArr(this.m_beastDesc,this.m_beastAttr);
            }
         }
      }
      
      private function calAwakeAttr(param1:PropBaseData) : void
      {
         var _loc3_:Object = null;
         var _loc4_:SoulSlotXmlData = null;
         var _loc5_:int = 0;
         var _loc6_:PropFitData = null;
         var _loc7_:int = 0;
         var _loc8_:WeaponStarUpConfigDataItem = null;
         var _loc9_:int = 0;
         var _loc2_:Dictionary = param1.awakeBallList;
         for(_loc3_ in _loc2_)
         {
            _loc5_ = int(_loc2_[_loc3_]);
            _loc6_ = GameData.g_propList.getProp(_loc5_) as PropFitData;
            if(Boolean(_loc6_))
            {
               this.addEquipAttrArr(_loc6_.descString,this.m_soulAttr);
            }
         }
         _loc4_ = GameData.g_soulKeyBox.getValue(param1.itemId);
         if(_loc4_.awakeType != 2)
         {
            _loc7_ = 1;
            while(_loc7_ <= param1.awakeLevel)
            {
               _loc8_ = WeaponStarUpConfigData.getInstance().getDataByStarLevel(param1.itemId,_loc7_);
               if(Boolean(_loc8_))
               {
                  this.addEquipAttrArr(_loc8_.opString,this.m_soulAttr);
               }
               _loc9_ = 0;
               while(_loc9_ < _loc8_.upRuleVec.length)
               {
                  this.addAttrByProp(_loc8_.upRuleVec[_loc9_] as PropFitData);
                  _loc9_++;
               }
               _loc7_++;
            }
         }
      }
      
      private function addAttrByProp(param1:PropFitData) : void
      {
         this.addEquipAttrArr(param1.descString,this.m_soulAttr);
      }
      
      public function getFinalAttr(param1:int) : int
      {
         return Math.round(this.m_finalAttr[param1]);
      }
      
      public function getEquipAttr(param1:int) : int
      {
         return Math.round(this.m_equipAttr[param1]);
      }
      
      public function get combat() : int
      {
         return this.m_combat;
      }
      
      public function getCompareCombat(param1:Array) : int
      {
         var _loc2_:int = (param1[MAX_HP] + param1[ATK] * 40 + param1[DEF] * 8 + (param1[HIT] + param1[PARRY] + param1[CRITICAL] + param1[TEN]) * 6) / 15;
         return this.m_combat + _loc2_;
      }
      
      public function get combatQuHun() : int
      {
         return this.m_qiHunCombat;
      }
      
      public function get combatOrbment() : int
      {
         return this.m_orbmentCombat;
      }
      
      public function get combatSkin() : int
      {
         return this.m_skinCombat;
      }
      
      public function get combatMaxLv() : int
      {
         return this.m_maxLvCombat;
      }
      
      public function get equipAttrArr() : Array
      {
         return this.m_equipAttr;
      }
      
      public function get maxAttrArr() : Array
      {
         return this.m_maxAttr;
      }
      
      public function get soulAttrArr() : Array
      {
         return this.m_soulAttr;
      }
      
      public function get finalAttrArr() : Array
      {
         return this.m_finalAttr;
      }
      
      private function calcOrbmentAttr(param1:PropBaseData) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:PropFitData = null;
         var _loc2_:Array = param1.orbmentSlotList;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = int(_loc3_.item);
            _loc5_ = GameData.g_propList.getProp(_loc4_) as PropFitData;
            if(Boolean(_loc5_))
            {
               this.addEquipAttrArr(_loc5_.descString);
               this.addEquipAttrArr(_loc5_.descString,this.m_orbmentAttr);
            }
         }
      }
      
      private function calcWeaponOrbmentAttr(param1:PropBaseData) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PropFitData = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         this.m_weaponOrbmentCombat = 0;
         this.m_weaponOrbmentDesc = [];
         var _loc2_:Array = [0,0,0,0,0,0,0];
         if(param1.soulBallLv == 100)
         {
            _loc3_ = param1.deityWeaponOrbmentList;
            if(param1.deityWeaponId != "")
            {
               _loc3_ = param1.wearDeityWeaponOrbmentList;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = int(_loc3_[_loc4_]);
               if(_loc5_ > 0)
               {
                  _loc6_ = GameData.g_propList.getProp(_loc5_) as PropFitData;
                  if(Boolean(_loc6_))
                  {
                     this.addEquipAttrArr(_loc6_.descString,this.m_weaponOrbmentAttr);
                     _loc7_ = _loc6_.descString;
                     _loc8_ = 0;
                     for(; _loc8_ < _loc7_.length; _loc8_++)
                     {
                        _loc9_ = StringUtil.extractStringToArray(_loc7_[_loc8_]);
                        this.m_weaponOrbmentDesc.push(_loc7_[_loc8_]);
                        if(_loc9_[0] != "ADD")
                        {
                           continue;
                        }
                        switch(_loc9_[1])
                        {
                           case "MAX_HP":
                              _loc2_[0] += int(_loc9_[2]);
                              break;
                           case "ATK":
                              _loc2_[1] += int(_loc9_[2]);
                              break;
                           case "DEF":
                              _loc2_[4] += int(_loc9_[2]);
                              break;
                           case "HIT":
                              _loc2_[2] += int(_loc9_[2]);
                              break;
                           case "PARRY":
                              _loc2_[6] += int(_loc9_[2]);
                              break;
                           case "CRITICAL":
                              _loc2_[3] += int(_loc9_[2]);
                              break;
                           case "TEN":
                              _loc2_[5] += int(_loc9_[2]);
                        }
                     }
                  }
               }
               _loc4_++;
            }
            this.m_weaponOrbmentCombat = (_loc2_[0] + _loc2_[1] * 40 + _loc2_[4] * 8 + (_loc2_[2] + _loc2_[6] + _loc2_[3] + _loc2_[5]) * 6) / 15;
         }
      }
      
      private function calcWeaponSoulAttr(param1:PropBaseData) : void
      {
         var _loc4_:Array = null;
         var _loc5_:WeaponSoulXmlData = null;
         var _loc6_:int = 0;
         var _loc2_:int = param1.weaponSoulLevel;
         var _loc3_:int = param1.soulBallLv;
         for each(_loc5_ in SoulModel.getInstance().getWeaponSoul().content)
         {
            if(_loc2_ >= _loc5_.level)
            {
               this.addEquipAttrArr(_loc5_.baseParam);
               _loc4_ = _loc5_.destParam;
            }
            else
            {
               _loc4_ = _loc5_.lowParam;
            }
            if(_loc3_ >= _loc5_.level * 10)
            {
               this.addEquipAttrArr(_loc4_);
            }
            else
            {
               _loc6_ = _loc3_ - (_loc5_.level - 1) * 10;
               if(_loc6_ > 0)
               {
                  this.addEquipAttrArrPercent(_loc4_,_loc6_ * 10);
               }
            }
         }
      }
      
      private function calcInscriptionAttr(param1:PropBaseData) : void
      {
         var _loc2_:int = param1.inscriptionNum;
         var _loc3_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         var _loc4_:InscriptionXmlData = null;
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            if(param1.getInscriptionHole(_loc5_ + 1) == _loc3_.country)
            {
               _loc4_ = SoulModel.getInstance().getInscription().getValue(_loc5_ + 1);
               this.addEquipAttrArr(_loc4_.param);
            }
            _loc5_++;
         }
      }
      
      private function calcSoulTreasureAttr(param1:PropBaseData) : void
      {
         var _loc3_:String = null;
         var _loc4_:PropBaseData = null;
         var _loc5_:Array = null;
         var _loc8_:SoulTreasureBaseXmlData = null;
         var _loc9_:SoulTreasurePercentXmlData = null;
         var _loc10_:int = 0;
         var _loc2_:int = param1.weaponSoulLevel;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:int = 1;
         while(_loc11_ <= 6)
         {
            _loc3_ = param1.getSoulTreasure(_loc11_);
            if(_loc3_ != "")
            {
               if(param1.treasureItem != null)
               {
                  _loc5_ = param1.treasureItem[_loc3_];
                  if(Boolean(_loc5_))
                  {
                     _loc6_ = int(_loc5_[0]);
                     _loc7_ = int(_loc5_[1]);
                  }
               }
               else
               {
                  _loc4_ = GameData.g_goodsList.getItem(_loc3_);
                  if(Boolean(_loc4_))
                  {
                     _loc6_ = _loc4_.itemId;
                     _loc7_ = _loc4_.treasureLevel;
                  }
               }
               if(_loc6_ != 0 && _loc7_ != 0)
               {
                  _loc8_ = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc6_);
                  _loc9_ = SoulModel.getInstance().getSoulTreasurePercent().getValue(_loc7_);
                  if(!_loc9_ || !_loc8_)
                  {
                     return;
                  }
                  this.addEquipAttrArrPercent(_loc8_.Param,_loc9_.getPercent(_loc2_));
               }
            }
            _loc11_++;
         }
      }
      
      public function getWeaponSoulAttr(param1:int, param2:int, param3:Array) : void
      {
         var _loc4_:Array = null;
         var _loc5_:WeaponSoulXmlData = null;
         var _loc6_:int = 0;
         if(param3 == null)
         {
            return;
         }
         for each(_loc5_ in SoulModel.getInstance().getWeaponSoul().content)
         {
            if(_loc5_)
            {
               if(param2 >= _loc5_.level)
               {
                  this.addEquipAttrArr(_loc5_.baseParam,param3);
                  _loc4_ = _loc5_.destParam;
               }
               else
               {
                  _loc4_ = _loc5_.lowParam;
               }
               if(param1 >= _loc5_.level * 10)
               {
                  this.addEquipAttrArr(_loc4_,param3);
               }
               else
               {
                  _loc6_ = param1 - (_loc5_.level - 1) * 10;
                  if(_loc6_ > 0)
                  {
                     this.addEquipAttrArrPercent(_loc4_,_loc6_ * 10,param3);
                  }
               }
            }
         }
      }
      
      public function getInscription(param1:Array, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:InscriptionXmlData = null;
         for each(_loc4_ in param1)
         {
            _loc3_ = SoulModel.getInstance().getInscription().getValue(_loc4_);
            if(_loc3_)
            {
               this.addEquipAttrArr(_loc3_.param,param2);
            }
         }
      }
      
      public function getSoulTreasureAttr(param1:int, param2:int, param3:int, param4:Array) : void
      {
         var _loc5_:SoulTreasureBaseXmlData = SoulModel.getInstance().getSoulTreasureBase().getValue(param1);
         var _loc6_:SoulTreasurePercentXmlData = SoulModel.getInstance().getSoulTreasurePercent().getValue(param2);
         if(!_loc6_ || !_loc5_)
         {
            return;
         }
         this.addEquipAttrArrPercent(_loc5_.Param,_loc6_.getPercent(param3),param4);
      }
      
      private function addEquipAttrArr(param1:Array, param2:Array = null) : void
      {
         if(param2 == null)
         {
            param2 = this.m_equipAttr;
         }
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            this.addEquipOneAttr(param1[_loc3_],param2);
            _loc3_++;
         }
      }
      
      private function addEquipOneAttr(param1:String, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = StringUtil.extractStringToArray(param1,",");
         if(_loc3_[0] == "ADD")
         {
            _loc4_ = getAttrIdx(_loc3_[1]);
            param2[_loc4_] += int(_loc3_[2]);
         }
         else if(_loc3_[0] == "MUL")
         {
         }
      }
      
      private function addEquipAttrArrPercent(param1:Array, param2:int, param3:Array = null) : void
      {
         if(param3 == null)
         {
            param3 = this.m_equipAttr;
         }
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            this.addEquipOneAttrPercent(param1[_loc4_],param2,param3);
            _loc4_++;
         }
      }
      
      private function addEquipOneAttrPercent(param1:String, param2:int, param3:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Array = StringUtil.extractStringToArray(param1,",");
         if(_loc4_[0] == "ADD")
         {
            _loc5_ = getAttrIdx(_loc4_[1]);
            param3[_loc5_] += int(Math.round(_loc4_[2] * param2 / 100));
         }
         else if(_loc4_[0] == "MUL")
         {
         }
      }
      
      private function calcBuffAttr(param1:PropBaseData) : void
      {
         var _loc4_:int = 0;
         var _loc5_:BuffData = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc2_:Array = param1.soulBallPassiveSkill;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = int(_loc2_[_loc3_]);
            _loc5_ = DataSkillControl.getInstance().readBuffCFG(_loc4_);
            if(_loc5_)
            {
               _loc6_ = _loc5_.values;
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc8_ = StringUtil.extractStringToArray(_loc6_[_loc7_]);
                  _loc9_ = getAttrIdx(_loc8_[1]);
                  if(_loc8_[0] == "ADD")
                  {
                     this.m_buffAttrAdd[_loc9_] += parseFloat(_loc8_[2]);
                  }
                  else if(_loc8_[0] == "MUL")
                  {
                     this.m_buffAttrMul[_loc9_] += parseFloat(_loc8_[2]);
                  }
                  _loc7_++;
               }
            }
            _loc3_++;
         }
      }
      
      private function clearAttr() : void
      {
         this.m_soulAttr.length = 0;
         this.m_equipAttr.length = 0;
         this.m_buffAttrAdd.length = 0;
         this.m_buffAttrMul.length = 0;
         this.m_finalAttr.length = 0;
         this.m_orbmentAttr.length = 0;
         this.m_weaponOrbmentAttr.length = 0;
         this.m_enhanceAttr.length = 0;
         this.m_qiHunAttr.length = 0;
         this.m_soulAttr = null;
         this.m_equipAttr = null;
         this.m_buffAttrAdd = null;
         this.m_buffAttrMul = null;
         this.m_finalAttr = null;
         this.m_orbmentAttr = null;
         this.m_weaponOrbmentAttr = null;
         this.m_enhanceAttr = null;
         this.m_qiHunAttr = null;
      }
      
      private function calcSoulAttr(param1:PropBaseData) : void
      {
         var _loc2_:SoulAttrData = SoulModel.getInstance().getSoulAttr(param1);
         this.m_soulAttr[MAX_HP] = _loc2_.hp;
         this.m_soulAttr[ATK] = _loc2_.atk;
         this.m_soulAttr[DEF] = _loc2_.def;
         this.m_soulAttr[CRITICAL] = _loc2_.knowing;
         this.m_soulAttr[PARRY] = _loc2_.jouk;
         this.m_soulAttr[TEN] = _loc2_.ten;
         this.m_soulAttr[HIT] = _loc2_.hit;
         this.m_soulAttr[MAX_MP] = _loc2_.mp;
         _loc2_ = SoulModel.getInstance().getMaxAttr(param1);
         this.m_maxAttr[MAX_HP] = _loc2_.hp;
         this.m_maxAttr[ATK] = _loc2_.atk;
         this.m_maxAttr[DEF] = _loc2_.def;
         this.m_maxAttr[CRITICAL] = _loc2_.knowing;
         this.m_maxAttr[PARRY] = _loc2_.jouk;
         this.m_maxAttr[TEN] = _loc2_.ten;
         this.m_maxAttr[HIT] = _loc2_.hit;
      }
      
      private function resetAttr() : void
      {
         this.m_soulAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_soulAttr[MAX_MP] = 100;
         this.m_equipAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_orbmentAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_weaponOrbmentAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_skinAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_beastAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_foundAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_addPointAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_buffAttrAdd = new Array(0,0,0,0,0,0,0,0);
         this.m_buffAttrMul = new Array(0,0,0,0,0,0,0,0);
         this.m_enhanceAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_qiHunAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_finalAttr = new Array(0,0,0,0,0,0,0,0);
         this.m_maxAttr = new Array(0,0,0,0,0,0,0,0);
      }
      
      private function calcFinalAttr(param1:PropBaseData) : void
      {
         var _loc2_:int = MAX_HP;
         while(_loc2_ <= HIT)
         {
            this.m_finalAttr[_loc2_] = int((this.m_soulAttr[_loc2_] + this.m_equipAttr[_loc2_] + this.m_buffAttrAdd[_loc2_] + this.m_enhanceAttr[_loc2_] + this.m_qiHunAttr[_loc2_]) * (1 + this.m_buffAttrMul[_loc2_]));
            _loc2_++;
         }
         var _loc3_:SoulAttrData = SoulModel.getInstance().getSoulExtendAttr(param1);
         this.m_combat = (this.m_finalAttr[MAX_HP] + this.m_finalAttr[ATK] * 40 + this.m_finalAttr[DEF] * 8 + (this.m_finalAttr[HIT] + this.m_finalAttr[PARRY] + this.m_finalAttr[CRITICAL] + this.m_finalAttr[TEN]) * 6 + _loc3_.mp * 33) / 15 - param1.soulBallLv * 15;
         this.m_maxLvCombat = (this.m_maxAttr[MAX_HP] + this.m_maxAttr[ATK] * 40 + this.m_maxAttr[DEF] * 8 + (this.m_maxAttr[HIT] + this.m_maxAttr[PARRY] + this.m_maxAttr[CRITICAL] + this.m_maxAttr[TEN]) * 6) / 15 - 1500;
         this.m_orbmentCombat = (this.m_orbmentAttr[MAX_HP] + this.m_orbmentAttr[ATK] * 40 + this.m_orbmentAttr[DEF] * 8 + (this.m_orbmentAttr[HIT] + this.m_orbmentAttr[PARRY] + this.m_orbmentAttr[CRITICAL] + this.m_orbmentAttr[TEN]) * 6) / 15;
         this.m_skinCombat = (this.m_skinAttr[MAX_HP] + this.m_skinAttr[ATK] * 40 + this.m_skinAttr[DEF] * 8 + (this.m_skinAttr[HIT] + this.m_skinAttr[PARRY] + this.m_skinAttr[CRITICAL] + this.m_skinAttr[TEN]) * 6) / 15;
         this.m_beastCombat = (this.m_beastAttr[MAX_HP] + this.m_beastAttr[ATK] * 40 + this.m_beastAttr[DEF] * 8 + (this.m_beastAttr[HIT] + this.m_beastAttr[PARRY] + this.m_beastAttr[CRITICAL] + this.m_beastAttr[TEN]) * 6) / 15;
         this.m_combat = this.m_combat + this.m_beastCombat1 + this.m_weaponOrbmentCombat;
         var _loc4_:int = MAX_HP;
         while(_loc4_ <= HIT)
         {
            this.m_finalAttr[_loc4_] = int(this.m_finalAttr[_loc4_] + this.m_beastAttr[_loc4_] + this.m_weaponOrbmentAttr[_loc4_]);
            _loc4_++;
         }
         this.addEquipAttrArr(this.m_beastDesc);
         this.addEquipAttrArr(this.m_weaponOrbmentDesc);
      }
      
      private function initTraveler() : void
      {
         this.m_dicTravelerShield = new Dictionary();
         this.m_dicTravelerShield[DEF] = 1.02;
         this.m_dicTravelerShield[CRITICAL] = 0.98;
         this.m_dicTravelerShield[PARRY] = 0.98;
         this.m_dicTravelerRevenge = new Dictionary();
         this.m_dicTravelerRevenge[CRITICAL] = 1.02;
         this.m_dicTravelerRevenge[DEF] = 0.98;
         this.m_dicTravelerRevenge[TEN] = 0.98;
      }
      
      private function calTravelerAttr(param1:PropBaseData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1.iTraveler > 1)
         {
            if(Boolean(param1.travelerBaseList) && param1.travelerBaseList.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < param1.travelerBaseList.length)
               {
                  _loc5_ = SoulModel.getInstance().getWalkerPropRate(param1.iTraveler,param1.travelerBaseList[_loc4_][0]);
                  _loc3_ = this.getAttrKey(param1.travelerBaseList[_loc4_][0] % 100);
                  this.m_soulAttr[_loc3_] = this.m_soulAttr[_loc3_] + Math.floor(this.m_soulAttr[_loc3_] * (_loc5_ - 100) / 100) + param1.travelerBaseList[_loc4_][1];
                  _loc4_++;
               }
            }
         }
      }
      
      public function getAttrKey(param1:int) : int
      {
         switch(param1)
         {
            case 1:
               return MAX_HP;
            case 2:
               return ATK;
            case 3:
               return DEF;
            case 4:
               return HIT;
            case 5:
               return PARRY;
            case 6:
               return CRITICAL;
            case 7:
               return TEN;
            default:
               return 0;
         }
      }
      
      public function getArrrValueDesc(param1:int) : String
      {
         var _loc2_:String = "";
         if(this.soulAttrArr[param1] > 0)
         {
            _loc2_ += "\n" + "基础:   " + this.soulAttrArr[param1];
         }
         if(this.getEquipAttr(param1) > 0)
         {
            _loc2_ += "\n" + "神器:   " + this.getEquipAttr(param1);
         }
         if(this.m_orbmentAttr[param1] > 0)
         {
            _loc2_ += "\n" + "星魂:   " + this.m_orbmentAttr[param1];
         }
         if(this.m_skinAttr[param1] > 0)
         {
            _loc2_ += "\n" + "皮肤:   " + this.m_skinAttr[param1];
         }
         if(this.m_beastAttr[param1] > 0)
         {
            _loc2_ += "\n" + "天命兽:   " + this.m_beastAttr[param1];
         }
         if(this.m_addPointAttr[param1] > 0)
         {
            _loc2_ += "\n" + "封印加点:   " + this.m_addPointAttr[param1];
         }
         if(this.m_weaponOrbmentAttr[param1] > 0)
         {
            _loc2_ += "\n" + "神兵星魂:   " + this.m_weaponOrbmentAttr[param1];
         }
         if(this.m_foundAttr[param1] > 0)
         {
            _loc2_ += "\n" + "灵魂星辉:   " + this.m_foundAttr[param1];
         }
         if(this.m_enhanceAttr[param1] > 0)
         {
            _loc2_ += "\n" + "技能灵炼:   " + this.m_enhanceAttr[param1];
         }
         if(this.m_qiHunAttr[param1] > 0)
         {
            _loc2_ += "\n" + "器魂:   " + this.m_qiHunAttr[param1];
         }
         return _loc2_;
      }
   }
}

