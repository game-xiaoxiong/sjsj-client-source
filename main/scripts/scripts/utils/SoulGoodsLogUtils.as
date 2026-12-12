package utils
{
   import control.gp.GPControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import data.soul.AbilityData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import newFunc.mentalMethod.MentalMethodControl;
   
   public class SoulGoodsLogUtils
   {
      
      private static var QUALITY_DESC:Array = ["","一般","良","优","极"];
      
      public function SoulGoodsLogUtils()
      {
         super();
      }
      
      public static function createSoulData(param1:PropBaseData) : String
      {
         var _loc18_:int = 0;
         var _loc21_:SkillData = null;
         _loc21_ = null;
         _loc18_ = 0;
         var _loc11_:Object = null;
         var _loc8_:int = 0;
         _loc18_ = 0;
         var _loc24_:int = 0;
         var _loc12_:String = null;
         _loc18_ = 0;
         var _loc19_:int = 0;
         _loc19_ = 0;
         var _loc20_:String = "";
         _loc20_ = QUALITY_DESC[param1.quality] + "·" + param1.name + ":";
         _loc20_ = _loc20_ + ("等级" + param1.soulBallLv + "级,");
         SoulAttrCalculater.getInstance().calcAttr(param1);
         var _loc26_:int = int(SoulAttrCalculater.getInstance().combat);
         var _loc7_:int = int(SoulAttrCalculater.getInstance().combatOrbment);
         _loc20_ += "战力信息(总战力:" + _loc26_ + "、星魂战力:" + _loc7_ + "),";
         _loc20_ = _loc20_ + ("二代器灵等级" + param1.weaponSoulLevel + "阶,");
         var _loc16_:String = "技能信息(";
         _loc18_ = 0;
         while(_loc18_ < param1.soulBallActiveSkill.length)
         {
            _loc21_ = GameData.g_skillList.getSkill(param1.soulBallActiveSkill[_loc18_]);
            _loc21_ = GameData.g_skillAll.getSkill(param1.soulBallActiveSkill[_loc18_]);
            if(_loc21_)
            {
               _loc16_ += _loc21_.name + "-Lv." + _loc21_.level + "|";
            }
            _loc18_++;
         }
         _loc16_ += "),";
         _loc20_ += _loc16_;
         var _loc6_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         var _loc17_:int = int(param1.inscriptionNum);
         var _loc9_:int = 0;
         _loc18_ = 0;
         while(_loc18_ < _loc17_)
         {
            if(param1.getInscriptionHole(_loc18_ + 1) == _loc6_.country)
            {
               _loc9_++;
            }
            _loc18_++;
         }
         _loc20_ += "相同铭文洗炼数" + _loc9_ + "个,";
         var _loc3_:int = int(param1.getExtendAbilityIndex());
         var _loc22_:int = int(param1.getExtendAbilityLevel());
         var _loc10_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(_loc3_);
         if(_loc3_ >= 8)
         {
            _loc20_ += "是否稀有魂解(是、" + _loc3_ + "," + _loc22_ + "级),";
         }
         else
         {
            _loc20_ += "是否稀有魂解(否、" + _loc3_ + "," + _loc22_ + "级),";
         }
         var _loc27_:Array = param1.orbmentSlotList;
         var _loc23_:int = 0;
         var _loc13_:String = "";
         if(_loc27_)
         {
            _loc18_ = 0;
            while(_loc18_ < _loc27_.length)
            {
               _loc11_ = _loc27_[_loc18_];
               if(_loc11_)
               {
                  if(int(_loc11_.level > 0))
                  {
                     _loc23_++;
                     _loc13_ += "Lv." + _loc11_.level + "、";
                  }
               }
               _loc18_++;
            }
         }
         if(_loc6_.rebirth == 1)
         {
            if(param1.soulRebirth > 0)
            {
               _loc8_ = 0;
               _loc18_ = 1;
               while(_loc18_ <= param1.soulSealList.length)
               {
                  _loc24_ = int(param1.soulSealList[_loc18_]);
                  if(_loc24_ > 0)
                  {
                     _loc8_++;
                  }
                  _loc18_++;
               }
               _loc20_ += "转生(是,封印珠数量为" + _loc8_ + "),";
            }
            else
            {
               _loc20_ += "转生(否),";
            }
         }
         if(param1.deityWeaponId != "")
         {
            _loc12_ = "";
            _loc18_ = 0;
            while(_loc18_ < param1.deityWeaponOrbmentList.length)
            {
               _loc12_ += param1.deityWeaponOrbmentList[_loc18_] + ",";
               _loc18_++;
            }
            _loc20_ += "神兵信息(开孔数:" + param1.deityWeaponHoleCount + "、品质:" + param1.deityWeaponQuality + "、被动技能:" + param1.deityWeaponPassiveSkillId + "、星魂技能:" + _loc12_ + "),";
         }
         if(param1.beastId > 0)
         {
            _loc20_ += "天命兽信息(天命兽id:" + param1.beastId + "、等级:" + param1.beastLvl + "、资质:" + param1.beastAbility + "、穿戴个数:" + param1.beastList.length + "),";
         }
         if(param1.soulSkinItem > 0)
         {
            _loc20_ += "皮肤信息:" + param1.soulSkinItem + ",";
         }
         var _loc14_:String = "心法信息(";
         var _loc4_:Boolean = false;
         _loc19_ = 0;
         while(_loc19_ < param1.mentalMethodLvlList.length)
         {
            if(param1.mentalMethodLvlList[_loc19_] > 1)
            {
               _loc4_ = true;
               _loc14_ += "槽位" + (_loc19_ + 1) + ":" + "等级:" + param1.mentalMethodLvlList[_loc19_];
               if(param1.mentalMethodList[_loc19_] != "")
               {
                  if(MentalMethodControl.getInstance().getMentalMethodData(param1.mentalMethodList[_loc19_]))
                  {
                     _loc14_ += "、心法id:" + MentalMethodControl.getInstance().getMentalMethodData(param1.mentalMethodList[_loc19_]).itemId + "、心法品质:" + param1.mentalMethodQualityList[_loc19_];
                  }
               }
               _loc14_ += "|";
            }
            _loc19_++;
         }
         if(_loc4_)
         {
            _loc20_ += _loc14_ + "),";
         }
         var _loc15_:String = "灵炼信息(";
         var _loc5_:Boolean = false;
         var _loc2_:Array = param1.soulSkillEnhanceInfoList;
         var _loc25_:int = int(_loc2_.length);
         _loc19_ = 0;
         while(_loc19_ < _loc25_)
         {
            if(_loc2_[_loc19_][0] > 1)
            {
               _loc5_ = true;
               _loc15_ += "槽" + (_loc19_ + 1) + ":" + "id:" + _loc2_[_loc19_][0] + ",sq:" + _loc2_[_loc19_][1] + "|";
            }
            _loc19_++;
         }
         if(_loc5_)
         {
            _loc20_ += _loc15_ + "),";
         }
         if(_loc27_)
         {
            _loc20_ += "星魂解锁等级信息(" + _loc23_ + "/" + (_loc27_.length - 1) + " 等级:" + _loc13_ + ");";
         }
         else
         {
            _loc20_ += "星魂解锁等级信息(未开启);";
         }
         return _loc20_;
      }
      
      public static function createSendData(param1:String, param2:int) : String
      {
         var _loc5_:int = 0;
         var _loc7_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc8_:Array = GameData.g_goodsList.getAllSoulItems();
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc8_.length)
         {
            _loc7_ = _loc8_[_loc5_];
            if(_loc7_.orbmentSlotList)
            {
               _loc6_ = 1;
               while(_loc6_ < _loc7_.orbmentSlotList.length)
               {
                  if(_loc7_.orbmentSlotList[_loc6_].item >= 8001 && _loc7_.orbmentSlotList[_loc6_].item <= 10001)
                  {
                     _loc4_++;
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "SpecialCount":_loc4_,
            "soulDetail":param1,
            "soulCount":param2,
            "account":GameData.me.account.toString(),
            "createTime":GameData.g_createTime.toString(),
            "GpLvl":GPControl.getInstance().myGPData.vipLevel,
            "GpDay":GPControl.getInstance().myGPData.vipDays
         });
         ReportLogUtils.send(_loc3_,"roleSoulLog");
         return undefined;
      }
   }
}

