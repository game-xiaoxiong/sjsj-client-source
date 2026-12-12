package data.propData
{
   import cfg.Global;
   import cfg.constCFG;
   import common.DefineIk;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import utils.HashMap;
   import utils.StringUtil;
   
   public class PropList
   {
      
      private const PACKAGE_STR:String = "game.data.PropList";
      
      private var m_map:HashMap = new HashMap();
      
      public function PropList()
      {
         super();
      }
      
      public function deleteProp(param1:int) : void
      {
         this.m_map.remove(param1);
      }
      
      public function addProp(param1:int, param2:PropBaseData) : void
      {
         this.m_map.put(param1,param2);
      }
      
      public function getProp(param1:int) : PropBaseData
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:PropFitData = null;
         if(this.m_map.getValue(param1) == null)
         {
            _loc3_ = this.getPropItemXML(param1);
            if(!Boolean(_loc3_))
            {
               return null;
            }
            _loc3_.curHeapNum = 1;
            this.addProp(_loc3_.itemId,_loc3_);
         }
         _loc3_ = this.cloneObject(this.m_map.getValue(param1));
         if(_loc3_.ItemKind2 == DefineIk.IK2_SOUL)
         {
            _loc3_.soulBallLv = 1;
            _loc3_.getDefaultSkill();
         }
         return _loc3_;
      }
      
      public function clearProp() : void
      {
         this.m_map.clear();
      }
      
      public function getValues() : Array
      {
         var _loc2_:uint = 0;
         var _loc1_:Array = new Array();
         while(_loc2_ < this.m_map.values().length)
         {
            _loc1_.push(this.cloneObject(this.m_map.values()[_loc2_]));
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function cloneObject(param1:Object) : *
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc2_:String = getQualifiedClassName(param1);
         var _loc3_:String = _loc2_.split("::")[0];
         var _loc4_:Class = getDefinitionByName(_loc2_) as Class;
         registerClassAlias(_loc2_,_loc4_);
         var _loc5_:ByteArray = new ByteArray();
         _loc5_.writeObject(param1);
         _loc5_.position = 0;
         return _loc5_.readObject();
      }
      
      private function getPropItemXML(param1:uint) : PropFitData
      {
         var _loc8_:SoulSlotXmlData = null;
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:PropFitData = null;
         var _loc5_:* = null;
         var _loc6_:* = param1;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("PropItem");
         _loc3_ = _loc2_[_loc6_];
         _loc4_ = new PropFitData();
         if(!_loc3_)
         {
            return null;
         }
         _loc4_.destroy = uint(_loc3_.CanDrop);
         _loc4_.icon = String(_loc3_.ResId);
         _loc4_.actId = int(_loc3_.ResId);
         _loc4_.imageSmall = String(_loc3_.SwfId);
         _loc4_.index = -1;
         _loc4_.maxHeapNum = uint(_loc3_.PackMax);
         _loc4_.name = String(_loc3_.Name);
         _loc4_.price = Number(_loc3_.SellPrice);
         _loc4_.canSell = int(_loc3_.CanTrade);
         _loc4_.canMakeHole = int(_loc3_.CanMakeHole);
         _loc4_.usePanel = int(_loc3_.usePanel);
         _loc4_.autoUse = int(_loc3_.autoUse);
         _loc4_.limitTime = int(_loc3_.LimitTime);
         _loc4_.itemId = int(_loc3_.ID);
         _loc4_.id = _loc4_.itemId;
         _loc4_.type = constCFG.PROP_FIT;
         _loc4_.levelLimit = uint(_loc3_.ItemLevel);
         _loc4_.suitId = int(_loc3_.SuitId);
         _loc4_.remark = String(_loc3_.Describe);
         _loc4_.ItemKind1 = int(_loc3_.ItemKind1);
         _loc4_.ItemKind2 = int(_loc3_.ItemKind2);
         _loc4_.SellState = int(_loc3_.SellState);
         _loc4_.buyGroupLimit = int(_loc3_.BuyGroupLimit);
         _loc4_.buyBack = int(_loc3_.BuyBack);
         _loc4_.coolTime = int(_loc3_.CdTime);
         var _loc7_:Array = StringUtil.extractStringToIntArray(_loc3_.CDList);
         _loc4_.coolType = int(_loc7_[0]);
         _loc4_.coolCommonTime = int(_loc7_[1]);
         _loc4_.canntUseInPass = int(_loc3_.CanntUseInPass);
         _loc4_.canntUseInPK = int(_loc3_.CanntUseInPK);
         _loc4_.weaponKind = int(_loc3_.WeaponKind);
         _loc4_.strength = Number(0);
         _loc4_.stamina = Number(0);
         _loc4_.intelligence = Number(0);
         _loc4_.agile = Number(0);
         _loc4_.critical = Number(0);
         _loc4_.dexterous = Number(0);
         _loc4_.ten = Number(0);
         _loc4_.strictfp = int(0);
         _loc4_.def = Number(0);
         _loc4_.atk = Number(0);
         _loc4_.maxHPadd = Number(0);
         _loc4_.maxMPadd = Number(0);
         _loc4_.HPback = Number(0);
         _loc4_.MPback = Number(0);
         _loc4_.moveSpeed = Number(0);
         _loc4_.earthEff = Number(0);
         _loc4_.fireEff = Number(0);
         _loc4_.thunderEff = Number(0);
         _loc4_.woodEff = Number(0);
         _loc4_.waterEff = Number(0);
         _loc4_.jadeSkillKind = int(0);
         _loc4_.jadeSkillID = int(0);
         _loc4_.jadeType = int(0);
         _loc4_.descString = StringUtil.extractStringToArray(String(_loc3_.DestParam1),";");
         _loc4_.needSoul = int(_loc3_.NeedSoul);
         _loc4_.needSex = int(_loc3_.NeedSex);
         _loc4_.childSort = uint(0);
         _loc4_.maxConsolidateNum = int(16);
         _loc4_.jouk = int(0);
         _loc4_.jumpSpeed = int(0);
         _loc4_.knowing = int(0);
         _loc4_.magicAttack = int(0);
         _loc4_.magicRecovery = int(0);
         _loc4_.maxDurability = uint(100);
         _loc4_.moveSpeed = int(0);
         _loc4_.physicsAttack = int(0);
         _loc4_.physicsRecovery = int(0);
         _loc4_.point = uint(10);
         _loc4_.poisonEff = Number(0);
         _loc4_.quality = int(_loc3_.Color);
         _loc4_.attackStrength = int(0);
         _loc4_.magicStrength = int(0);
         _loc4_.curDurability = 10000;
         _loc4_.vocation = String("1");
         _loc4_.socket1 = 0;
         _loc4_.socket2 = 0;
         _loc4_.socket3 = 0;
         _loc4_.restrictedArea = String("1");
         _loc4_.randomable = int(1);
         if(Boolean(_loc3_.GetWayParam))
         {
            _loc4_.getWayParam = StringUtil.extractStringToStringArrayArr(String(_loc3_.GetWayParam));
         }
         if(_loc4_.ItemKind1 == constCFG.IK1_EQUIP && _loc4_.ItemKind2 == constCFG.IK2_SOUL)
         {
            _loc8_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc4_.itemId);
            _loc4_.soulBallWeapon = _loc8_.weaponKind;
         }
         if(_loc4_.ItemKind1 == constCFG.IK1_FOOD && _loc4_.ItemKind2 == DefineIk.IK2_SUMMON)
         {
            SummonData.setSummonArray(_loc4_.itemId,_loc3_.DestParam1);
         }
         return _loc4_;
      }
      
      private function getSuitXML(param1:uint) : SuitData
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = param1;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("SuitData");
         _loc3_ = _loc2_[_loc5_];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new SuitData();
         _loc4_.name = String(_loc3_.suitName);
         _loc4_.subType = int(_loc3_.Id);
         _loc4_.equipMaxNum = int(_loc3_.equipMaxSize);
         _loc4_.equipIdStr = String(_loc3_.equipIdStr);
         _loc4_.suitCount = String(_loc3_.suitCount);
         _loc4_.suitProID = String(_loc3_.suitProID);
         _loc4_.suitProValue = String(_loc3_.suitProValue);
         return _loc4_;
      }
      
      private function getMissionXML(param1:uint) : PropMissionData
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = param1;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("PropMissionData");
         _loc3_ = _loc2_[_loc5_];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new PropMissionData();
         _loc4_.destroy = uint(_loc3_.CanDestroy);
         _loc4_.icon = String(_loc3_.image_big);
         _loc4_.imageSmall = String(_loc3_.image_small);
         _loc4_.packStation = -1;
         _loc4_.maxHeapNum = uint(_loc3_.GroupNumber);
         _loc4_.name = String(_loc3_.cname);
         _loc4_.price = Number(_loc3_.BasePrice);
         _loc4_.quality = uint(_loc3_.Quality);
         _loc4_.remark = String(_loc3_.remark);
         _loc4_.subType = int(_loc3_.ID);
         _loc4_.type = constCFG.PROP_MISSION;
         _loc4_.canSell = int(_loc3_.CanSell);
         _loc4_.binding = Number(_loc3_.BlindingType);
         return _loc4_;
      }
      
      private function getRenewXML(param1:uint) : PropRenewData
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = param1;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("PropRenewData");
         _loc3_ = _loc2_[_loc5_];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new PropRenewData();
         _loc4_.coolTime = uint(_loc3_.Coolingtime);
         _loc4_.destroy = uint(_loc3_.CanDestroy);
         _loc4_.icon = String(_loc3_.image_big);
         _loc4_.imageSmall = String(_loc3_.image_small);
         _loc4_.packStation = -1;
         _loc4_.maxHeapNum = uint(_loc3_.GroupNumber);
         _loc4_.name = String(_loc3_.cname);
         _loc4_.quality = uint(_loc3_.Quality);
         _loc4_.remark = String(_loc3_.remark);
         _loc4_.skillID = uint(_loc3_.SkillsID);
         _loc4_.subType = int(_loc3_.ID);
         _loc4_.addHP = int(_loc3_.addHP);
         _loc4_.addMP = int(_loc3_.addMP);
         _loc4_.addStr = int(_loc3_.addStr);
         _loc4_.addInt = int(_loc3_.addInt);
         _loc4_.type = constCFG.PROP_RENEW;
         _loc4_.price = Number(_loc3_.BasePrice);
         _loc4_.canSell = int(_loc3_.CanSell);
         _loc4_.limitation = String(_loc3_.UsageLimitation);
         _loc4_.levelLimit = uint(_loc3_.MinGrade);
         _loc4_.m_transID = int(_loc3_.transID);
         return _loc4_;
      }
      
      private function getTransXML(param1:uint) : PropRenewData
      {
         var _loc2_:PropRenewData = this.getRenewXML(param1);
         _loc2_.type = constCFG.PROP_TRANS;
         return _loc2_;
      }
      
      private function getChestXML(param1:uint) : PropChestData
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = param1;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("PropChestData");
         _loc3_ = _loc2_[_loc5_];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new PropChestData();
         _loc4_.icon = String(_loc3_.image_big);
         _loc4_.imageSmall = String(_loc3_.image_small);
         _loc4_.packStation = -1;
         _loc4_.maxHeapNum = uint(_loc3_.GroupNumber);
         _loc4_.name = String(_loc3_.cname);
         _loc4_.quality = uint(_loc3_.Quality);
         _loc4_.remark = String(_loc3_.remark);
         _loc4_.subType = int(_loc3_.ID);
         _loc4_.m_type = int(_loc3_.chestType);
         _loc4_.type = constCFG.PROP_CHEST;
         _loc4_.price = Number(_loc3_.BasePrice);
         _loc4_.canSell = int(_loc3_.CanSell);
         _loc4_.levelLimit = uint(_loc3_.MinGrade);
         _loc4_.destroy = uint(_loc3_.CanDestroy);
         _loc4_.m_propList = String(_loc3_.IDList).split(",");
         return _loc4_;
      }
      
      private function getRidingXML(param1:uint) : PropRenewData
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = param1;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("PropRidingData");
         _loc3_ = _loc2_[_loc5_];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new PropRenewData();
         _loc4_.coolTime = uint(_loc3_.Coolingtime);
         _loc4_.destroy = uint(_loc3_.CanDestroy);
         _loc4_.icon = String(_loc3_.image_big);
         _loc4_.imageSmall = String(_loc3_.image_small);
         _loc4_.packStation = -1;
         _loc4_.maxHeapNum = uint(_loc3_.GroupNumber);
         _loc4_.name = String(_loc3_.cname);
         _loc4_.quality = uint(_loc3_.Quality);
         _loc4_.remark = String(_loc3_.remark);
         _loc4_.skillID = uint(_loc3_.SkillsID);
         _loc4_.subType = int(_loc3_.ID);
         _loc4_.addHP = int(_loc3_.addHP);
         _loc4_.addMP = int(_loc3_.addMP);
         _loc4_.addStr = int(_loc3_.addStr);
         _loc4_.addInt = int(_loc3_.addInt);
         _loc4_.type = constCFG.PROP_RIRDING;
         _loc4_.price = Number(_loc3_.BasePrice);
         _loc4_.canSell = int(_loc3_.CanSell);
         _loc4_.limitation = String(_loc3_.UsageLimitation);
         _loc4_.levelLimit = uint(_loc3_.MinGrade);
         return _loc4_;
      }
      
      private function getStuffXML(param1:uint) : PropStuffData
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = param1;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("PropStuffData");
         _loc3_ = _loc2_.subsort[_loc5_];
         if(_loc3_ == null)
         {
            return null;
         }
         _loc4_ = new PropStuffData();
         _loc4_.destroy = uint(_loc3_.CanDestroy);
         _loc4_.icon = String(_loc3_.image_big);
         _loc4_.imageSmall = String(_loc3_.image_small);
         _loc4_.packStation = -1;
         _loc4_.maxHeapNum = uint(_loc3_.GroupNumber);
         _loc4_.name = String(_loc3_.cname);
         _loc4_.price = Number(_loc3_.remark);
         _loc4_.quality = uint(_loc3_.Quality);
         _loc4_.remark = String(_loc3_.remark);
         _loc4_.subType = int(_loc3_.ID);
         _loc4_.type = constCFG.PROP_STUFF;
         _loc4_.price = Number(_loc3_.BasePrice);
         _loc4_.canSell = int(_loc3_.CanSell);
         _loc4_.levelLimit = uint(_loc3_.MinGrade);
         _loc4_.starType = int(_loc3_.starType);
         return _loc4_;
      }
   }
}

