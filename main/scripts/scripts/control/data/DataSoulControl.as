package control.data
{
   import cfg.Global;
   import data.GameData;
   import data.beast.BeastIntXmlData;
   import data.beast.BeastLvlXmlData;
   import data.beast.BeastXmlData;
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.mentalMethod.MentalMethodStrenthenXmlData;
   import data.mentalMethod.MentalMethodXmlData;
   import data.propData.PropBaseData;
   import data.soul.DeityWeaponXmlData;
   import data.soul.InscriptionPercentXmlData;
   import data.soul.InscriptionXmlData;
   import data.soul.SoulLevelXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soul.SoulTreasureBaseXmlData;
   import data.soul.SoulTreasureGodXmlData;
   import data.soul.SoulTreasureOutXmlData;
   import data.soul.SoulTreasurePercentXmlData;
   import data.soul.SoulTreasureShowXmlData;
   import data.soul.SoulTreasureTransXmlData;
   import data.soul.WeaponSoulXmlData;
   import func.soulSkin.SoulSkinModule;
   import net.protocol.soul.Send;
   import utils.StringUtil;
   
   public class DataSoulControl
   {
      
      private static var g_instance:DataSoulControl;
      
      private var m_sealLotteryList:Array;
      
      private var m_sealExchangeList:Array;
      
      public function DataSoulControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : DataSoulControl
      {
         if(g_instance == null)
         {
            g_instance = new DataSoulControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         initSoulCFG();
         initSealLotteryCFG();
         initSealExchangeCFG();
      }
      
      private function initSealLotteryCFG() : void
      {
         var _loc2_:Object = null;
         var _loc6_:Array = null;
         var _loc3_:Array = null;
         var _loc1_:PropBaseData = null;
         var _loc4_:* = null;
         var _loc5_:Object = Global.g_ResourcesManager.getResXMLObject("PropRebirthSealLottery");
         if(!_loc5_)
         {
            throw new Error("PropRebirthSealLottery 配置不存在");
         }
         m_sealLotteryList = [];
         for each(_loc2_ in _loc5_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = StringUtil.extractStringToArray(_loc2_["ItemList"],";");
               _loc6_ = StringUtil.extractStringToIntArray(_loc3_[0]);
               _loc1_ = GameData.g_propList.getProp(_loc6_[0]);
               if(_loc1_)
               {
                  _loc1_.curHeapNum = _loc6_[1];
               }
               _loc2_["itemData"] = _loc1_;
               m_sealLotteryList.push(_loc2_);
            }
         }
         m_sealLotteryList.sort(compare);
      }
      
      private function initSealExchangeCFG() : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propRebirthSealExchange");
         if(!_loc1_)
         {
            throw new Error("propRebirthSealExchange 配置不存在");
         }
         m_sealExchangeList = [];
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ExchangeType"]);
               if(m_sealExchangeList[_loc3_] == null)
               {
                  m_sealExchangeList[_loc3_] = [];
               }
               m_sealExchangeList[_loc3_].push(_loc2_);
            }
         }
      }
      
      public function getSealExchangeList(param1:int) : Array
      {
         return m_sealExchangeList[param1];
      }
      
      public function getSealExchange(param1:int, param2:int) : Object
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:Array = m_sealExchangeList[param2];
         if(_loc3_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(_loc4_)
               {
                  if(int(_loc4_["ExchangeId"]) == param1)
                  {
                     return _loc4_;
                  }
               }
               _loc5_++;
            }
         }
         return null;
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         return param1["LotteryId"] - param2["LotteryId"];
      }
      
      public function getSealLotteryList() : Array
      {
         return m_sealLotteryList;
      }
      
      public function getSealLottery(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_sealLotteryList.length)
         {
            _loc2_ = m_sealLotteryList[_loc3_];
            if(_loc2_)
            {
               if(int(_loc2_["LotteryId"]) == param1)
               {
                  return _loc2_;
               }
            }
            _loc3_++;
         }
         return null;
      }
      
      private function initSoulCFG() : void
      {
         var _loc12_:XML = null;
         var _loc5_:SoulSlotXmlData = null;
         var _loc10_:SoulLevelXmlData = null;
         var _loc1_:WeaponSoulXmlData = null;
         var _loc21_:Object = null;
         var _loc14_:DeityWeaponXmlData = null;
         var _loc16_:InscriptionXmlData = null;
         var _loc9_:InscriptionPercentXmlData = null;
         var _loc2_:SoulTreasureOutXmlData = null;
         var _loc6_:SoulTreasureShowXmlData = null;
         var _loc22_:SoulTreasureBaseXmlData = null;
         var _loc17_:SoulTreasurePercentXmlData = null;
         var _loc7_:SoulTreasureTransXmlData = null;
         var _loc11_:SoulTreasureGodXmlData = null;
         var _loc8_:BeastXmlData = null;
         var _loc18_:BeastIntXmlData = null;
         var _loc23_:BeastLvlXmlData = null;
         var _loc4_:MentalMethodAttrXmlData = null;
         var _loc3_:MentalMethodXmlData = null;
         var _loc19_:MentalMethodStrenthenXmlData = null;
         var _loc20_:XML = Global.g_ResourcesManager.getResXML("propSoulAttr");
         var _loc13_:XMLList = _loc20_..item;
         for each(_loc12_ in _loc13_)
         {
            _loc5_ = parseToSoul(_loc12_);
            GameData.g_soulList.push(_loc5_);
            GameData.g_soulKeyBox.put(_loc5_.itemId,_loc5_);
         }
         SoulSkinModule.getInstance().initSoulSkinList();
         SoulSkinModule.getInstance().initSoulFootList();
         SoulSkinModule.getInstance().initSoulSpecialActList();
         Send.sendUpdateDiyBag(1);
         Send.sendUpdateDiyBag(2);
         _loc20_ = Global.g_ResourcesManager.getResXML("propSoulLevel");
         _loc13_ = _loc20_..item;
         for each(_loc12_ in _loc13_)
         {
            _loc10_ = parseToSoulLevel(_loc12_);
            SoulModel.getInstance().getLevelKeyBox().put(_loc10_.lv,_loc10_);
         }
         var _loc15_:Object = Global.g_ResourcesManager.getResXMLObject("propWeaponSoul");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc1_ = parseToWeaponSoul(_loc21_);
               SoulModel.getInstance().getWeaponSoul().put(_loc1_.level,_loc1_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propDeityWeapon");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc14_ = parseToDeityWeapon(_loc21_);
               SoulModel.getInstance().getDeityWeapon().put(_loc14_.weaponId,_loc14_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propDeityWeaponMake");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               SoulModel.getInstance().getDeityWeaponLuck().put(_loc21_["ItemId"],_loc21_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propInscription");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc16_ = parseToInscription(_loc21_);
               SoulModel.getInstance().getInscription().put(_loc16_.hole,_loc16_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propInscriptionPercent");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc9_ = parseToInscriptionPercent(_loc21_);
               SoulModel.getInstance().getInscriptionPercent().put(_loc9_.lock,_loc9_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propSoulTreasureOut");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc2_ = parseToSoulTreasureOut(_loc21_);
               SoulModel.getInstance().getSoulTreasureOut().put(_loc2_.level,_loc2_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propSoulTreasureShow");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc6_ = parseToSoulTreasureShow(_loc21_);
               SoulModel.getInstance().getSoulTreasureShow().put(_loc6_.numId,_loc6_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propSoulTreasureBase");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc22_ = parseToSoulTreasureBase(_loc21_);
               SoulModel.getInstance().getSoulTreasureBase().put(_loc22_.ItemID,_loc22_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propSoulTreasurePercent");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc17_ = parseToSoulTreasurePercent(_loc21_);
               SoulModel.getInstance().getSoulTreasurePercent().put(_loc17_.Level,_loc17_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propSoulTreasureTrans");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc7_ = parseToSoulTreasureTrans(_loc21_);
               SoulModel.getInstance().getSoulTreasureTrans().put(_loc7_.Level,_loc7_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propSoulTreasureGod");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc11_ = parseToSoulTreasureGod(_loc21_);
               SoulModel.getInstance().getSoulTreasureGod().put(_loc11_.Position,_loc11_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propBeast");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc8_ = new BeastXmlData();
               _loc8_.parseXML(_loc21_);
               SoulModel.getInstance().getBeastBase().put(_loc8_.id,_loc8_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propBeastInt");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc18_ = new BeastIntXmlData();
               _loc18_.parseXML(_loc21_);
               SoulModel.getInstance().getBeastInt().put(_loc18_.id,_loc18_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propBeastLevel");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc23_ = new BeastLvlXmlData();
               _loc23_.parseXML(_loc21_);
               SoulModel.getInstance().getBeastLvl().put(_loc23_.level,_loc23_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propMentalMethodAttr");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc4_ = new MentalMethodAttrXmlData();
               _loc4_.parseXML(_loc21_);
               SoulModel.getInstance().getMentalMethodAttr().put(_loc4_.id,_loc4_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propMentalMethod");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc3_ = new MentalMethodXmlData();
               _loc3_.parseXML(_loc21_);
               SoulModel.getInstance().getMentalMethod().put(_loc3_.id,_loc3_);
            }
         }
         _loc15_ = Global.g_ResourcesManager.getResXMLObject("propMentalMethodSlotLevel");
         for each(_loc21_ in _loc15_)
         {
            if(_loc21_ && !(_loc21_ is String))
            {
               _loc19_ = new MentalMethodStrenthenXmlData();
               _loc19_.parseXML(_loc21_);
               SoulModel.getInstance().getMentalMethodStrenthen().put(_loc19_.lv,_loc19_);
            }
         }
      }
      
      public function getSoulIdByAwakeItem(param1:int) : int
      {
         for each(var _loc2_:SoulSlotXmlData in GameData.g_soulKeyBox.content)
         {
            if(_loc2_.awakeItem && _loc2_.awakeItem[0] == param1)
            {
               return _loc2_.itemId;
            }
         }
         return 0;
      }
      
      private function parseToSoul(param1:XML) : SoulSlotXmlData
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:SoulSlotXmlData = new SoulSlotXmlData();
         _loc5_.itemId = int(param1.@ItemId);
         _loc5_.intMax = int(param1.@IntMax);
         _loc5_.group = int(param1.@Group);
         _loc5_.index = int(param1.@Index);
         _loc5_.name = param1.@Name;
         _loc5_.desc = param1.@Desc;
         _loc5_.condition = param1.@Condition;
         _loc5_.index = param1.@Index;
         _loc5_.country = param1.@SoulNation;
         _loc5_.soulType = param1.@SoulType;
         _loc5_.iWalkerOpen = int(param1.@WalkerOpen);
         if(param1.@AwakeItem != undefined)
         {
            _loc5_.awakeItem = extractToNumberArr(String(param1.@AwakeItem).split(","));
            _loc5_.awakeSkill = int(param1.@awakeSkill);
         }
         _loc5_.soulSex = param1.@SoulSex;
         _loc5_.weaponKind = String(param1.@WeaponKind);
         _loc5_.soulInt = extractToNumberArr(String(param1.@Int).split(","));
         _loc5_.startParam = extractToNumberArr(String(param1.@StartParam).split(","));
         _loc5_.activeSkills = extractToNumberArr(String(param1.@ActiveSkills).split(","));
         _loc5_.talentSkills = extractToNumberArr(String(param1.@TalentSkill).split(","));
         _loc5_.passiveSkills = extractToNumberArr(String(param1.@PassiveSkills).split(","));
         _loc5_.spiritParam = param1.@SpiritParam;
         _loc5_.show = int(param1.@Show) == 1 ? true : false;
         _loc5_.isGPSoul = int(param1.@GPSoul) == 1 ? true : false;
         _loc5_.weaponGhostOpen = int(param1.@SpiritOpen) == 1 ? true : false;
         _loc5_.isLegend = int(param1.@isLegend) == 1 ? true : false;
         _loc5_.mpMode = int(param1.@MpMode);
         _loc5_.skinList = StringUtil.extractStringToArrayArr(param1.@SkinList);
         _loc5_.awakeMode = int(param1.@AwakeMode);
         _loc5_.awakeType = int(param1.@AwakeType);
         _loc5_.subType = int(param1.@SubType);
         _loc5_.rebirth = int(param1.@RebirthOpen);
         _loc5_.weaponType = int(param1.@WeaponType);
         _loc5_.isGhost = int(param1.@IsGhost);
         _loc5_.runAndJump = int(param1.@RunAndJump) == 1;
         _loc5_.modelLayer = int(param1.@ModelLayer) == 1;
         _loc5_.hKeySkillId = int(param1.@HKeyId);
         _loc5_.hKeyCostItem = extractToNumberArr(String(param1.@HKeyCostItem).split(","));
         _loc5_.sealItem = int(param1.@SealItemId);
         SoulSkinModule.getInstance().initGroupSkinList(_loc5_.itemId,_loc5_.country,_loc5_.skinList);
         if(param1.@SoulballExp != "")
         {
            _loc5_.soulballExp = extractToNumberArr(String(param1.@SoulballExp).split(","));
         }
         if(param1.@SoulballItem != "")
         {
            _loc5_.soulballItem = extractToNumberArr(String(param1.@SoulballItem).split(","));
         }
         _loc5_.triggerHSkill = StringUtil.extractStringToArrayArr(param1.@TriggerHSkill);
         _loc5_.hSkillProtect = int(param1.@HSkillProtect);
         _loc5_.extraSkillConsume = extractToNumberArr(String(param1.@ExtraSkillConsume).split(","));
         _loc3_ = StringUtil.extractStringToArray(String(param1.@KeyBuff),";");
         if(_loc3_ && _loc3_[0])
         {
            _loc5_.keyBuff[0] = StringUtil.extractStringToIntArray(_loc3_[0]);
            if(_loc3_[1])
            {
               _loc5_.keyBuff[1] = StringUtil.extractStringToIntArray(_loc3_[1]);
            }
            if(_loc3_[2])
            {
               _loc5_.keyBuff[2] = StringUtil.extractStringToIntArray(_loc3_[2])[0];
            }
         }
         _loc5_.personalityActKeyCode = StringUtil.extractStringToArrayArr(param1.@personalityACTKeyCode);
         _loc5_.spSkillId = int(param1.@Spskill);
         _loc5_.balanceRatio = extractToNumberArr(String(param1.@BalanceRatio).split(","));
         _loc5_.deityWeaponId = int(param1.@DeityWeaponId);
         _loc5_.deityWeaponStartParam = extractToNumberArr(String(param1.@DeityWeaponStartParam).split(","));
         _loc5_.deityWeaponInt = extractToNumberArr(String(param1.@DeityWeaponInt).split(","));
         _loc5_.soulCastingItem = int(param1.@soulCastingItem);
         _loc5_.actInt = StringUtil.extractStringToArrayArr(param1.@ActInt);
         _loc5_.actType = int(param1.@ActType);
         _loc3_ = StringUtil.extractStringToArray(String(param1.@soulCastingSkill),";");
         for each(var _loc7_:String in _loc3_)
         {
            _loc4_ = StringUtil.extractStringToIntArray(_loc7_);
            _loc5_.soulCastingSkill.push(_loc4_);
         }
         if(_loc5_.triggerHSkill && _loc5_.triggerHSkill.length > 0)
         {
            _loc2_ = [];
            _loc6_ = 0;
            while(_loc6_ < _loc5_.triggerHSkill.length)
            {
               _loc2_ = _loc5_.triggerHSkill[_loc6_];
               if(_loc2_ && _loc2_.length > 0)
               {
                  if(_loc2_[0] == 1 || _loc2_[0] == 5 || _loc2_[0] == 6 || _loc2_[0] == 7)
                  {
                     _loc5_.doubleHitTriggerHSkill = true;
                     break;
                  }
               }
               _loc6_++;
            }
         }
         return _loc5_;
      }
      
      private function parseToDeityWeapon(param1:Object) : DeityWeaponXmlData
      {
         var _loc2_:DeityWeaponXmlData = new DeityWeaponXmlData();
         _loc2_.soulId = int(param1["SoulId"]);
         _loc2_.weaponId = int(param1["WeaponId"]);
         _loc2_.avatarRes = param1["avatarRes"];
         _loc2_.desc = param1["desc"];
         _loc2_.suitId = int(param1["SuitId"]);
         _loc2_.luckCount = int(param1["Count"]);
         _loc2_.makeMaterial = StringUtil.extractStringToArrayArr(param1["Material"]);
         _loc2_.makePaper = StringUtil.extractStringToArrayArr(param1["Paper"]);
         _loc2_.talentSkill = extractToNumberArr(param1["SkillU"].split(","));
         _loc2_.passiveSkill = extractToNumberArr(param1["SkillPassive"].split(","));
         _loc2_.returnMaterial1 = StringUtil.extractStringToArrayArr(param1["Return1"]);
         _loc2_.returnMaterial2 = StringUtil.extractStringToArrayArr(param1["Return2"]);
         _loc2_.returnMaterial3 = StringUtil.extractStringToArrayArr(param1["Return3"]);
         return _loc2_;
      }
      
      private function extractToNumberArr(param1:Array) : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc3_.length = param1.length;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_[_loc2_] = Number(param1[_loc2_]);
            _loc2_++;
         }
         return _loc3_;
      }
      
      private function parseToSoulLevel(param1:XML) : SoulLevelXmlData
      {
         var _loc2_:SoulLevelXmlData = new SoulLevelXmlData();
         _loc2_.lv = int(param1.@Level);
         _loc2_.exp = int(param1.@Exp);
         _loc2_.atk = int(param1.@Atk);
         _loc2_.def = int(param1.@Def);
         _loc2_.hp = int(param1.@Hp);
         _loc2_.rebirthExp = int(param1.@RebirthExp);
         return _loc2_;
      }
      
      private function parseToWeaponSoul(param1:Object) : WeaponSoulXmlData
      {
         var _loc2_:WeaponSoulXmlData = new WeaponSoulXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToInscription(param1:Object) : InscriptionXmlData
      {
         var _loc2_:InscriptionXmlData = new InscriptionXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToInscriptionPercent(param1:Object) : InscriptionPercentXmlData
      {
         var _loc2_:InscriptionPercentXmlData = new InscriptionPercentXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToSoulTreasureOut(param1:Object) : SoulTreasureOutXmlData
      {
         var _loc2_:SoulTreasureOutXmlData = new SoulTreasureOutXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToSoulTreasureShow(param1:Object) : SoulTreasureShowXmlData
      {
         var _loc2_:SoulTreasureShowXmlData = new SoulTreasureShowXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToSoulTreasureBase(param1:Object) : SoulTreasureBaseXmlData
      {
         var _loc2_:SoulTreasureBaseXmlData = new SoulTreasureBaseXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToSoulTreasurePercent(param1:Object) : SoulTreasurePercentXmlData
      {
         var _loc2_:SoulTreasurePercentXmlData = new SoulTreasurePercentXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToSoulTreasureTrans(param1:Object) : SoulTreasureTransXmlData
      {
         var _loc2_:SoulTreasureTransXmlData = new SoulTreasureTransXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      private function parseToSoulTreasureGod(param1:Object) : SoulTreasureGodXmlData
      {
         var _loc2_:SoulTreasureGodXmlData = new SoulTreasureGodXmlData();
         _loc2_.parseXML(param1);
         return _loc2_;
      }
      
      public function readActiveSkill(param1:PropBaseData) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1.itemId);
         if(!param1.soulBallActiveSkill)
         {
            param1.soulBallActiveSkill = [];
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.activeSkills.length)
         {
            if(int(param1.soulBallActiveSkill[_loc3_]) == 0)
            {
               param1.soulBallActiveSkill[_loc3_] = _loc2_.activeSkills[_loc3_];
            }
            _loc3_++;
         }
      }
      
      public function readTalentSkill(param1:PropBaseData) : void
      {
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1.itemId);
         param1.soulBallSkillArr[1] = _loc2_.talentSkills[1];
      }
   }
}

