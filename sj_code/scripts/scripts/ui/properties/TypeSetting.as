package ui.properties
{
   import cfg.Global;
   import cfg.constCFG;
   import common.DefineIk;
   import control.data.DataBackpackMrg;
   import data.BuffData;
   import data.FitRateData;
   import data.GameData;
   import data.beast.BeastIntXmlData;
   import data.beast.BeastXmlData;
   import data.medal.MedalItemData;
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.mentalMethod.MentalMethodXmlData;
   import data.player.PlayerModel;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import data.propData.PropChestData;
   import data.propData.PropFitData;
   import data.propData.PropMissionData;
   import data.propData.PropRenewData;
   import data.propData.PropStuffData;
   import data.propData.SuitData;
   import data.propData.WeaponGhostData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import data.soul.SoulTreasureBaseXmlData;
   import data.soul.SoulTreasureGodXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.GlowFilter;
   import flash.text.StyleSheet;
   import flash.utils.Dictionary;
   import utils.DataUtils;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class TypeSetting
   {
      
      private static var t_arr:Array;
      
      private static var t_startDic:Dictionary;
      
      private static var m_propDic:Dictionary;
      
      public static const ColorWhite:uint = 16777215;
      
      public static const ColorGreen:uint = 65280;
      
      public static const ColorBlue:uint = 43775;
      
      public static const ColorPurple:uint = 10027263;
      
      public static const ColorGold:uint = 16763904;
      
      public function TypeSetting()
      {
         super();
      }
      
      public static function getCSS() : StyleSheet
      {
         var _loc1_:StyleSheet = new StyleSheet();
         _loc1_.parseCSS("body1{font-size:14;}" + "body2{font-size:7}" + "body{font-size:12}" + ".name{color:#8cc4c9;font-weight:bold;}" + ".quality_1{color:#ffffff;}" + ".quality_2{color:#00ff30;}" + ".quality_3{color:#0a2ff;}" + ".quality_4{color:#ff01f0;}" + ".quality_5{color:#ffb400;}" + ".white{color:#ffffff;}" + ".yellow{color:#fff000;}" + ".gray{color:#333333;}" + ".plus{color:#00ff00;}" + ".inlineLeft{color:#ffffff; text-align:left;leading:-50;}" + ".inlineCenter{color:#ffffff; text-align:center;leading:-50;}" + ".left{color:#ffffff; text-align:left;}" + ".center{color:#ffffff; text-align:center;}" + ".right{color:#ffffff; text-align:right;}" + ".blue{color:#8cc4c9;}" + ".red{color:#ff0000;}" + ".quality{color:#8cc4c9;text-align:right}" + ".sight{color:#938c96;text-align:center;}");
         return _loc1_;
      }
      
      public static function setType(param1:PropBaseData, param2:Boolean = false) : String
      {
         if(param1.ItemKind1 == constCFG.IK1_EQUIP)
         {
            if(param1.ItemKind2 == constCFG.IK2_SOUL)
            {
               return getSoulHTML(param1);
            }
            if(DataUtils.isSuitProp(param1))
            {
               return getSuitHTML(PropFitData(param1),param2);
            }
            return getFitHTML(PropFitData(param1));
         }
         if(param1.ItemKind1 == constCFG.IK1_GOLD)
         {
            return getMoneyHTML(PropFitData(param1));
         }
         if(param1.ItemKind1 == constCFG.IK1_NEW_GOLD)
         {
            return getMoneyHTML(PropFitData(param1));
         }
         if(param1.ItemKind1 == constCFG.IK1_EXP)
         {
            return getExpHTML(PropFitData(param1));
         }
         if(param1.ItemKind1 == constCFG.IK1_TOKEN_NUM)
         {
            return getTokenHTML(PropFitData(param1));
         }
         if(param1.ItemKind1 == DefineIk.IK1_SOUL_TREASURE)
         {
            return getTreasureHTML(PropFitData(param1),param2);
         }
         if(param1.ItemKind2 == DefineIk.IK2_BEAST)
         {
            return getBeastHTML(param1);
         }
         if(param1.ItemKind2 == DefineIk.IK2_MENTAL_METHOD)
         {
            return getMentalMethodHTML(param1);
         }
         return getOtherHTML(PropFitData(param1),param2);
      }
      
      private static function getStoneRemark(param1:String) : String
      {
         if(param1 == null)
         {
            return "";
         }
         return "<font color=\"#ffffff\">【用途】：" + param1 + "</font>";
      }
      
      private static function getStoneName(param1:String, param2:uint) : String
      {
         if(param1 == null)
         {
            return "";
         }
         if(param2 >= 1 && param2 <= 3)
         {
            return "<font color=\"#00ff30\">" + "<b>" + param1 + "</b>" + "</font>";
         }
         if(param2 >= 4 && param2 <= 6)
         {
            return "<font color=\"#0a2ff\">" + "<b>" + param1 + "</b>" + "</font>";
         }
         if(param2 >= 7 && param2 <= 8)
         {
            return "<font color=\"#ff01f0\">" + "<b>" + param1 + "</b>" + "</font>";
         }
         if(param2 == 9)
         {
            return "<font color=\"#ff7e05\">" + "<b>" + param1 + "</b>" + "</font>";
         }
         return "";
      }
      
      private static function getRidingHTML(param1:PropRenewData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<br/>";
         _loc2_ += "<p class=\"left\">【类型】：骑乘道具" + "</p>";
         _loc2_ += "<p class=\"left\">【用途】：" + param1.remark + "</p>";
         _loc2_ += priceToString(param1);
         _loc2_ += "【使用等级】：" + levelLimitToString(param1.levelLimit);
         return _loc2_ + "</body></html>";
      }
      
      private static function getTransHTML(param1:PropRenewData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<br/>";
         _loc2_ += "<p class=\"left\">【类型】：传送道具" + "</p>";
         _loc2_ += "<p class=\"left\">【用途】：" + param1.remark + "</p>";
         _loc2_ += priceToString(param1);
         _loc2_ += "【使用等级】：" + levelLimitToString(param1.levelLimit);
         return _loc2_ + "</body></html>";
      }
      
      private static function getChestHTML(param1:PropChestData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<br/>";
         _loc2_ += "<p class=\"left\">【类型】：" + param1.name + "</p>";
         _loc2_ += "<p class=\"left\">【用途】：" + param1.remark + "</p>";
         _loc2_ += "<p class=\"left\">【售价】：" + getSellPrice(param1.canSell,param1.price) + "</p>";
         _loc2_ += "【使用等级】：" + levelLimitToString(param1.levelLimit);
         _loc2_ += "\n" + "<p class=\"left\"> 鼠标双击使用</p>";
         return _loc2_ + "</body></html>";
      }
      
      private static function getSellPrice(param1:int, param2:int) : String
      {
         var _loc3_:String = "不可出售";
         if(param1 > 0)
         {
            _loc3_ = param2 + "";
         }
         return _loc3_;
      }
      
      private static function getRenewHTML(param1:PropRenewData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<br/>";
         _loc2_ += "<p class=\"left\">【类型】：消耗品" + "</p>";
         _loc2_ += "<p class=\"left\">【用途】：" + param1.remark + "</p>";
         _loc2_ += priceToString(param1);
         _loc2_ += "【使用等级】：" + levelLimitToString(param1.levelLimit);
         return _loc2_ + "</body></html>";
      }
      
      private static function getStuffHTML(param1:PropStuffData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<br/>";
         _loc2_ += "<p class=\"left\">【类型】：材料" + "</p>";
         _loc2_ += "<p class=\"left\">【用途】：" + param1.remark + "</p>";
         _loc2_ += "<p class=\"left\">" + priceToString(PropBaseData(param1)) + "</p>";
         return _loc2_ + "<html><body >";
      }
      
      private static function getMissionHTML(param1:PropMissionData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<br/>";
         _loc2_ += "<p class=\"left\">【售价】：" + "不可出售" + "</p>";
         _loc2_ += "<br/>";
         _loc2_ += "<p class=\"left\">" + param1.remark + "</p>";
         return _loc2_ + "<html><body >";
      }
      
      private static function getFitHTML(param1:PropFitData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + StarLve(param1) + "</body1>";
         _loc2_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         _loc2_ += getWeaponKindDes(param1.weaponKind);
         _loc2_ += "需要武魂等级：" + levelLimitToString(param1.levelLimit);
         _loc2_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc2_ += getDecodedAttHTML(param1);
         _loc2_ += getSocketHTML(param1);
         _loc2_ += buyBackToString(param1);
         if(Boolean(param1.remark))
         {
            _loc2_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.remark + "</font>" + "</p>";
         }
         _loc2_ += "<p>" + "<font color=\"#FF0000\">" + "双击装备" + "</font></p>";
         _loc2_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         return _loc2_ + "</body></html>";
      }
      
      private static function getTreasureHTML(param1:PropFitData, param2:Boolean = false) : String
      {
         var _loc3_:String = "<html><body >";
         _loc3_ += "<body1>" + nameQuality(param1.soulTreasureShow.Name,param1.quality) + "</body1>";
         _loc3_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         _loc3_ += "<p class=\"left\">" + "等级：" + param1.treasureLevel * 10 + "</p>";
         _loc3_ += "<p class=\"left\">" + "品质：" + getTreasureQuality(param1.quality) + "</p>";
         _loc3_ += getType(param1);
         _loc3_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc3_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.soulTreasureShow.Describe + "</font>" + "</p>";
         _loc3_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc3_ += "<p class=\"left\">" + getTreasureAttr(param1.itemId,param1.treasureLevel) + "</p>";
         _loc3_ += getTreasureSkill(param1.itemId);
         return _loc3_ + "</body></html>";
      }
      
      private static function getMentalMethodHTML(param1:PropBaseData, param2:Boolean = false) : String
      {
         var _loc3_:String = "<html><body >";
         _loc3_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc3_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         _loc3_ += "<p class=\"left\">" + "类型：" + "心法" + "</p>";
         if(Boolean(param1.specId) && param1.specId != "")
         {
            _loc3_ += "<p class=\"left\">" + "品质：" + getTreasureQuality(param1.quality) + "</p>";
            _loc3_ += "<p class=\"left\">" + getMentalMehtodAttr(param1) + "</p>";
         }
         else if(Boolean(param1.mentalMethodEntryList) && Boolean(param1.mentalMethodEntryList.length > 0) && param1.mentalMethodEntryList.length <= 2)
         {
            _loc3_ += "<p class=\"left\">" + "品质：" + getTreasureQuality(param1.quality) + "</p>";
            _loc3_ += "<p class=\"left\">" + getMentalMehtodAttr(param1) + "</p>";
         }
         else
         {
            if(param1.quality == 5)
            {
               _loc3_ += "<p class=\"left\">" + "品质：" + "橙色" + "</p>";
            }
            else
            {
               _loc3_ += "<p class=\"left\">" + "品质：" + "随机" + "</p>";
            }
            _loc3_ += "<p class=\"left\">" + getMentalMethodRandomAttr(param1) + "</p>";
         }
         _loc3_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc3_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.remark + "</font>" + "</p>";
         _loc3_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         return _loc3_ + "</body></html>";
      }
      
      private static function getMentalMethodRandomAttr(param1:PropBaseData) : String
      {
         var _loc5_:MentalMethodAttrXmlData = null;
         var _loc7_:Array = null;
         var _loc2_:String = "\n随机生成以下某种属性：" + "\n";
         var _loc3_:MentalMethodXmlData = SoulModel.getInstance().getMentalMethod().getValue(param1.itemId);
         var _loc4_:Array = _loc3_.entriesList;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc7_ = _loc4_[_loc6_];
            _loc5_ = SoulModel.getInstance().getMentalMethodAttr().getValue(_loc7_[0]);
            _loc2_ += _loc5_.name + "\n";
            _loc6_++;
         }
         return _loc2_;
      }
      
      private static function getMentalMehtodAttr(param1:PropBaseData) : String
      {
         var _loc6_:MentalMethodAttrXmlData = null;
         var _loc8_:Number = NaN;
         var _loc2_:Number = 0;
         var _loc3_:MentalMethodXmlData = SoulModel.getInstance().getMentalMethod().getValue(param1.itemId);
         var _loc4_:String = "";
         var _loc5_:Number = Number(_loc3_.getQualityRate(param1.quality));
         var _loc7_:int = 0;
         while(_loc7_ < param1.mentalMethodEntryList.length)
         {
            if(_loc7_ == 0)
            {
               _loc4_ += "\n";
            }
            _loc6_ = SoulModel.getInstance().getMentalMethodAttr().getValue(param1.mentalMethodEntryList[_loc7_]);
            _loc8_ = Number(_loc6_.getLvlGroupAddValue(param1.mentalMethodSlotLvl));
            _loc2_ = _loc6_.initialValue * _loc8_ * _loc5_;
            if(_loc6_.percentage)
            {
               _loc4_ = _loc4_ + _loc6_.name + "：" + "<font color=\'#ffff00\'>" + (_loc2_ * 100).toFixed(2) + "%" + "</font>";
            }
            else
            {
               _loc4_ = _loc4_ + _loc6_.name + "：" + "<font color=\'#ffff00\'>" + _loc2_.toFixed(2) + "</font>";
            }
            if(_loc7_ < param1.mentalMethodEntryList.length - 1)
            {
               _loc4_ += "\n";
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      private static function getOtherHTML(param1:PropFitData, param2:Boolean = false) : String
      {
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:PropFitData = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:Object = null;
         var _loc15_:Object = null;
         var _loc16_:int = 0;
         var _loc17_:Array = null;
         var _loc18_:PropBaseData = null;
         var _loc3_:String = "<html><body >";
         _loc3_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc3_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         if(Boolean(param1.limitTime))
         {
            _loc5_ = DateManage.getInstance().getTime().time;
            _loc6_ = param1.limitTimeStamp * 1000;
            _loc4_ = DateManage.getInstance().getDistanceDay(_loc5_,_loc6_);
            if(_loc4_ > 0)
            {
               _loc3_ += "<p class=\"left\">" + "<font color=\"#cc3300\">剩余天数: " + _loc4_ + "</font>" + "</p>";
            }
            else
            {
               _loc3_ += "<p class=\"left\">" + "<font color=\"#cc3300\">有效期" + param1.limitTime + "天</font>" + "</p>";
            }
            _loc3_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         }
         _loc3_ += getType(param1);
         if(!param2)
         {
            _loc3_ += getPackHTML(param1);
         }
         if(param1.levelLimit != 1 || param1.ItemKind1 != constCFG.IK1_STONE && param1.ItemKind1 != constCFG.IK1_FOOD && param1.ItemKind1 != constCFG.IK1_MAT)
         {
            _loc3_ += "需要武魂等级：" + levelLimitToString(param1.levelLimit);
         }
         if(param1.ItemKind1 == DefineIk.IK1_ORBMENT_ITEM)
         {
            _loc7_ = NewPropDataList.g_propList.getProp(param1.itemId) as PropFitData;
            _loc8_ = _loc7_.descString;
            _loc9_ = 0;
            while(_loc9_ < _loc8_.length)
            {
               _loc10_ = StringUtil.extractStringToArray(_loc8_[_loc9_]);
               _loc11_ = int(SoulAttrCalculater.getAttrIdx(_loc10_[1]));
               if(_loc10_[0] == "ADD")
               {
                  _loc12_ = SoulAttrCalculater.ATTR_NAME[_loc11_] + ":+" + _loc10_[2] + "  ";
                  _loc3_ += "<p class=\"left\">" + "<font color=\"#2de133\">" + _loc12_ + "</font>" + "</p>";
               }
               else if(_loc10_[0] == "MUL")
               {
               }
               _loc9_++;
            }
         }
         _loc3_ += buyBackToString(param1);
         _loc3_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         if(Boolean(param1.remark))
         {
            if(param1.itemId == 18682 || param1.itemId == 18683 || param1.itemId == 18684 || param1.itemId == 18685 || param1.itemId == 18686)
            {
               _loc13_ = "";
               _loc14_ = Global.g_ResourcesManager.namespace1::getResXMLObject("propSoulTransfer");
               for each(_loc15_ in _loc14_)
               {
                  if(Boolean(_loc15_) && !(_loc15_ is String))
                  {
                     _loc16_ = int(_loc15_["Item2Del"]);
                     if(_loc16_ == param1.itemId)
                     {
                        _loc17_ = _loc15_["AllSoul"].split(",");
                        break;
                     }
                  }
               }
               _loc13_ += "\n";
               _loc3_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.remark + _loc13_ + "</font>" + "</p>";
            }
            else
            {
               _loc3_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.remark + "</font>" + "</p>";
            }
         }
         if(param1.ItemKind1 == constCFG.IK1_FOOD)
         {
            _loc3_ += "<p>" + "<body4>" + "</body4>" + "</p>";
            _loc3_ += "<p>" + "<font color=\"#FF0000\">" + "双击使用" + "</font></p>";
         }
         if(param1.ItemKind1 != DefineIk.IK1_WEAPON_AWAKE)
         {
            _loc3_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         }
         return _loc3_ + "</body></html>";
      }
      
      private static function getSuitHTML(param1:PropFitData, param2:Boolean = false) : String
      {
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:String = "<html><body >";
         _loc3_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc3_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         _loc3_ += getType(param1);
         _loc3_ += buyBackToString(param1);
         _loc3_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         if(param1.limitTime > 0)
         {
            _loc5_ = DateManage.getInstance().getTime().time;
            _loc6_ = param1.limitTimeStamp * 1000;
            _loc4_ = DateManage.getInstance().getDistanceDay(_loc5_,_loc6_);
            if(_loc6_ == 0)
            {
               _loc3_ += "<p class=\"left\"><font color=\"#cc3300\">永久</font></p>";
            }
            else if(_loc4_ > 0)
            {
               _loc3_ += "<p class=\"left\">" + "<font color=\"#cc3300\">剩余天数: " + _loc4_ + "</font>" + "</p>";
            }
            else
            {
               _loc3_ += "<p class=\"left\">" + "<font color=\"#cc3300\">有效期" + param1.limitTime + "天</font>" + "</p>";
            }
         }
         if(Boolean(param1.remark))
         {
            _loc3_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.remark + "</font>" + "</p>";
         }
         if(param1.ItemKind1 == constCFG.IK1_FOOD)
         {
            _loc3_ += "<p>" + "<body4>" + "</body4>" + "</p>";
            _loc3_ += "<p>" + "<font color=\"#FF0000\">" + "双击使用" + "</font></p>";
         }
         _loc3_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         return _loc3_ + "</body></html>";
      }
      
      private static function getMoneyHTML(param1:PropFitData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<p></p><p></p>";
         _loc2_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         return _loc2_ + "</body></html>";
      }
      
      private static function getExpHTML(param1:PropFitData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         if(Boolean(param1.remark))
         {
            _loc2_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.remark + "</font>" + "</p>";
         }
         _loc2_ += "<p></p><p></p>";
         _loc2_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         return _loc2_ + "</body></html>";
      }
      
      private static function getTokenHTML(param1:PropFitData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         if(Boolean(param1.remark))
         {
            _loc2_ += "<p class=\"left\">" + "<font color=\"#8CEA00\">" + param1.remark + "</font>" + "</p>";
         }
         _loc2_ += "<p></p><p></p>";
         _loc2_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         return _loc2_ + "</body></html>";
      }
      
      private static function getBeastHTML(param1:PropBaseData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         if(param1.isShowAttrTip)
         {
            _loc2_ += getBeastAttr(param1);
         }
         _loc2_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc2_ += "<p>" + "<font color=\"#f9f900\">" + "天赋技能" + "</font></p>";
         _loc2_ += getBeastSkill(param1);
         _loc2_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc2_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         return _loc2_ + "</body></html>";
      }
      
      private static function getSoulHTML(param1:PropBaseData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += "<body1>" + nameQuality(param1.name,param1.quality) + "</body1>";
         _loc2_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         _loc2_ += getSoulLv(param1);
         _loc2_ += getSoulWeaponKind(param1);
         _loc2_ += getSoulWeaponKindClass(param1);
         _loc2_ += "<p>" + "<body2>" + "</body2>" + "</p>";
         if(param1.isShowAttrTip)
         {
            _loc2_ += getSoulAttr(param1);
         }
         _loc2_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc2_ += getSoulSkills(param1);
         _loc2_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc2_ += getDIYSoul(param1);
         _loc2_ += getTreasureSoul(param1);
         _loc2_ += "<p>" + "<body3>" + "</body3>" + "</p>";
         _loc2_ += "<p>" + "<font color=\"#FF0000\">" + "双击装备" + "</font></p>";
         _loc2_ += "<p class=\"left\">" + "Tips：Shift+单击左键发送到聊天框" + "</p>";
         return _loc2_ + "</body></html>";
      }
      
      private static function getTreasureSoul(param1:PropBaseData) : String
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:SoulTreasureBaseXmlData = null;
         var _loc2_:String = "";
         var _loc3_:Boolean = false;
         var _loc6_:Vector.<PropBaseData> = param1.getSoulTreasureVec();
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc7_];
            _loc5_ = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc4_.itemId) as SoulTreasureBaseXmlData;
            if(_loc5_.Quality == 6)
            {
               _loc3_ = true;
            }
            _loc7_++;
         }
         if(Boolean(_loc6_.length) && _loc3_)
         {
            _loc2_ = "<p class=\"left\">" + "<font color=\"#ffff00\">" + "突破100级异宝：" + "</font>" + "</p>";
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc7_];
               _loc5_ = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc4_.itemId) as SoulTreasureBaseXmlData;
               if(_loc5_.Quality == 6)
               {
                  _loc2_ += "<p class=\"left\">" + _loc4_.name + "" + _loc4_.treasureLevel * 10 + "</p>";
               }
               _loc7_++;
            }
         }
         return _loc2_;
      }
      
      private static function getDIYSoul(param1:PropBaseData) : String
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:String = "";
         if(Boolean(param1.soulSkinItem > 0) || Boolean(param1.SpecialAct) || Boolean(param1.footId))
         {
            _loc2_ = "<p class=\"left\">" + "<font color=\"#0066ff\">" + "个性 ：" + "</font>" + "</p>";
            if(param1.soulSkinItem > 0)
            {
               _loc3_ = GameData.g_propList.getProp(param1.soulSkinItem);
               _loc2_ += "<p class=\"left\">" + "皮肤 ：" + _loc3_.name + "</p>";
            }
            if(Boolean(param1.SpecialAct))
            {
               _loc3_ = GameData.g_propList.getProp(param1.SpecialAct);
               _loc2_ += "<p class=\"left\">" + "动作 ：" + _loc3_.name + "</p>";
            }
            if(Boolean(param1.footId))
            {
               _loc3_ = GameData.g_propList.getProp(param1.footId);
               _loc2_ += "<p class=\"left\">" + "足迹 ：" + _loc3_.name + "</p>";
            }
         }
         return _loc2_;
      }
      
      private static function getSoulLv(param1:PropBaseData) : String
      {
         return "<p class=\"left\">" + "等级 ：" + String(param1.soulBallLv) + "</p>";
      }
      
      private static function getSoulInt(param1:PropBaseData) : String
      {
         return "<p class=\"left\">" + "资质 ：" + String(param1.soulBallInt) + "</p>";
      }
      
      private static function getSoulQuality(param1:PropBaseData) : String
      {
         return "<p class=\"left\">" + "品质 ：" + String(param1.soulBallQuality) + "</p>";
      }
      
      private static function getSoulWeaponKind(param1:PropBaseData) : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = "";
         if(param1.deityWeaponId != "")
         {
            if(param1.deityWeaponQuality == 1)
            {
               _loc2_ = 4;
            }
            else if(param1.deityWeaponQuality == 0.98)
            {
               _loc2_ = 3;
            }
            else if(param1.deityWeaponQuality == 0.96)
            {
               _loc2_ = 2;
            }
            else if(param1.deityWeaponQuality == 0.94)
            {
               _loc2_ = 1;
            }
            if(Boolean(_loc2_))
            {
               _loc3_ = "  " + nameQuality("已装备神兵",_loc2_);
            }
         }
         return "<p class=\"left\">" + "武器 ：" + param1.soulBallWeapon + _loc3_ + "</p>";
      }
      
      private static function getSoulWeaponKindClass(param1:PropBaseData) : String
      {
         var _loc2_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         return "<p class=\"left\">" + "武器类型 ：" + constCFG.SoulWeaponClassName[_loc2_.weaponType] + "</p>";
      }
      
      private static function getBeastAttr(param1:PropBaseData) : String
      {
         var _loc3_:int = 0;
         var _loc2_:BeastXmlData = SoulModel.getInstance().getBeastBase().getValue(param1.id);
         if(param1.quality == 6)
         {
            _loc3_ = 5;
         }
         else
         {
            _loc3_ = int(param1.quality);
         }
         var _loc4_:BeastIntXmlData = SoulModel.getInstance().getBeastInt().getValue(_loc3_);
         var _loc5_:Number = Number(_loc4_.rate);
         var _loc6_:String = int(_loc5_ * 1000) / 10 + "%";
         var _loc7_:String = "";
         var _loc8_:int = 1;
         if(param1.beastLvl > 0)
         {
            _loc8_ = int(param1.beastLvl);
         }
         var _loc9_:Array = ["","地","水","火","风","暗","雷","冰"];
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         if(Boolean(_loc2_))
         {
            _loc10_ = int(_loc2_.startParam[0] + (_loc8_ - 1) * _loc2_.attrInt[0] * SoulModel.SOUL_BEAST_ABILITY[param1.beastAbility]);
            _loc11_ = int(_loc2_.startParam[1] + (_loc8_ - 1) * _loc2_.attrInt[1] * SoulModel.SOUL_BEAST_ABILITY[param1.beastAbility]);
            _loc12_ = int(_loc2_.startParam[2] + (_loc8_ - 1) * _loc2_.attrInt[2] * SoulModel.SOUL_BEAST_ABILITY[param1.beastAbility]);
            _loc7_ = "<p class=\"left\">" + "属性 ：" + String(_loc9_[_loc2_.element]) + "</p>";
            _loc7_ += "<p class=\"left\">" + "等级 ：" + _loc8_ + "</p>";
            _loc7_ += "<p class=\"left\">" + "资质 ：" + String(param1.beastAbility) + "</p>";
            _loc7_ += "<p></p><p></p>";
            _loc7_ += "<p class=\"left\">" + "气血 ：" + String(_loc10_ + 2000 * param1.beastAbility / 20 * _loc8_ / 20) + "</p>";
            _loc7_ += "<p class=\"left\">" + "攻击 ：" + String(_loc11_) + "</p>";
            _loc7_ += "<p class=\"left\">" + "防御 ：" + String(_loc12_) + "</p>";
            _loc7_ += "<p class=\"left\">" + "转换比例 ：" + _loc6_ + "</p>";
         }
         return _loc7_;
      }
      
      private static function getSoulAttr(param1:PropBaseData) : String
      {
         if(!param1.soulBallQuality && !param1.deityWeaponId)
         {
            if(param1.quality == 3)
            {
               param1.soulBallQuality = 98;
            }
            else if(param1.quality == 4)
            {
               param1.soulBallQuality = 100;
            }
            param1.deityWeaponId = "";
         }
         SoulAttrCalculater.getInstance().calcAttr(param1);
         var _loc2_:Array = SoulAttrCalculater.getInstance().finalAttrArr;
         var _loc3_:String = "";
         if(Boolean(_loc2_))
         {
            _loc3_ = "<p class=\"left\">" + "综合战力 ：" + String(SoulAttrCalculater.getInstance().combat) + "</p>";
            _loc3_ += "<p class=\"left\">" + "气血 ：" + String(_loc2_[0]) + "</p>";
            _loc3_ += "<p class=\"left\">" + "攻击 ：" + String(_loc2_[2]) + "</p>";
            _loc3_ += "<p class=\"left\">" + "防御 ：" + String(_loc2_[3]) + "</p>";
            _loc3_ += "<p class=\"left\">" + "命中 ：" + String(_loc2_[7]) + "</p>";
            _loc3_ += "<p class=\"left\">" + "闪避 ：" + String(_loc2_[5]) + "</p>";
            _loc3_ += "<p class=\"left\">" + "暴击 ：" + String(_loc2_[4]) + "</p>";
            _loc3_ += "<p class=\"left\">" + "韧性 ：" + String(_loc2_[6]) + "</p>";
         }
         return _loc3_;
      }
      
      private static function getBeastSkill(param1:PropBaseData) : String
      {
         var _loc2_:String = null;
         var _loc4_:SkillData = null;
         var _loc3_:BeastXmlData = SoulModel.getInstance().getBeastBase().getValue(param1.id);
         if(Boolean(_loc3_))
         {
            _loc4_ = SkillData.skillAll.getSkill(_loc3_.skillId);
            if(Boolean(_loc4_))
            {
               _loc2_ = "<p class=\"left\">" + _loc4_.learnItem.skillDesc + "</p>";
            }
         }
         return _loc2_;
      }
      
      private static function getSoulSkills(param1:PropBaseData) : String
      {
         var _loc2_:SkillData = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            if(_loc4_ == 0)
            {
               _loc3_ = "<p class=\"left\">" + "<font color=\"#f9f900\">" + "天赋技能 ：" + "</font>" + "</p>";
            }
            else if(_loc4_ == 2)
            {
               _loc3_ += "<p class=\"left\">" + "<font color=\"#f9f900\">" + "主动技能 ：" + "</font>" + "</p>";
            }
            else if(_loc4_ == 4)
            {
               _loc3_ += "<p class=\"left\">" + "<font color=\"#f9f900\">" + "被动技能 ：" + "</font>" + "</p>";
            }
            if(_loc4_ != 0)
            {
               _loc2_ = SkillData.skillAll.getSkill(param1.soulBallSkillArr[_loc4_]);
               if(Boolean(_loc2_))
               {
                  _loc3_ += "<p class=\"left\">" + _loc2_.name + " " + String(_loc2_.level) + "级" + "</p>";
               }
               else
               {
                  _loc3_ += "<p class=\"left\">" + "未习得 " + "</p>";
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private static function suitToSting(param1:PropFitData) : String
      {
         if(param1.suitId == -1 || param1.suitId == 0)
         {
            return "";
         }
         var _loc2_:PropBaseData = NewPropDataList.g_propList.getProp(param1.suitId);
         var _loc3_:String = "";
         var _loc4_:String = "";
         _loc3_ += getSuitName(SuitData(_loc2_),param1);
         _loc4_ += getSuitPro(SuitData(_loc2_),param1);
         return "<p>" + "<body2>" + "</body2>" + "</p>" + _loc3_ + _loc4_;
      }
      
      private static function getSuitName(param1:SuitData, param2:PropFitData) : String
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:String = "";
         var _loc4_:String = "";
         var _loc7_:Array = param1.equipIdStr.split(",");
         _loc4_ = getChildName(param1.equipIdStr,param2);
         _loc6_ = 0;
         while(_loc6_ < t_arr.length)
         {
            if(DataBackpackMrg.getCountByTypeAndSubType(constCFG.PROP_FIT,PropFitData(t_arr[_loc6_]).itemId) != 0)
            {
               _loc5_++;
            }
            _loc6_++;
         }
         _loc3_ = "<p class=\"left\">" + "<font color=\"#ffc20e\">" + param1.name + "(" + _loc5_ + "/" + _loc7_.length + ")" + "</font>" + "</p>";
         return _loc3_ + _loc4_;
      }
      
      private static function getSuitPro(param1:SuitData, param2:PropFitData) : String
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:String = "";
         var _loc5_:Array = param1.suitCount.split(",");
         _loc6_ = 0;
         while(_loc6_ < t_arr.length)
         {
            if(DataBackpackMrg.getCountByTypeAndSubType(constCFG.PROP_FIT,PropFitData(t_arr[_loc6_]).itemId) != 0)
            {
               _loc4_++;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            if(_loc4_ >= int(_loc5_[_loc6_]))
            {
               _loc7_ = int(_loc5_[_loc6_]);
            }
            _loc6_++;
         }
         _loc3_ = "<p class=\"left\">" + "<font color=\"#0a2ff\">" + getBloodlust(param1.suitProID,param1.suitProValue,3,param1.suitCount,_loc7_) + "</font>" + "</p>";
         return "<p>" + "<body2>" + "</body2>" + "</p>" + _loc3_;
      }
      
      private static function getChildName(param1:String, param2:PropFitData) : String
      {
         var _loc3_:PropBaseData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = "";
         t_arr = new Array();
         var _loc7_:Array = param1.split(",");
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc3_ = NewPropDataList.g_propList.getProp(int(_loc7_[_loc5_]));
            t_arr.push(_loc3_);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < t_arr.length)
         {
            _loc4_ = int(DataBackpackMrg.getCountByTypeAndSubType(constCFG.PROP_FIT,PropFitData(t_arr[_loc5_]).itemId));
            if(_loc4_ != 0)
            {
               _loc6_ += nameQuality(PropFitData(t_arr[_loc5_]).name,6);
            }
            else
            {
               _loc6_ += nameQuality(PropFitData(t_arr[_loc5_]).name,7);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public static function buyBackToString(param1:PropBaseData) : String
      {
         var _loc2_:String = "";
         if(param1.buyBack <= 0)
         {
            return "";
         }
         _loc2_ = "<p class=\"left\">回收价格：" + String(param1.buyBack);
         if(param1.SellState == 0)
         {
            _loc2_ += "未知" + "</p>";
         }
         else if(param1.SellState == 1)
         {
            _loc2_ += "铜币" + "</p>";
         }
         else if(param1.SellState == 2)
         {
            _loc2_ += "绑定铜币" + "</p>";
         }
         else if(param1.SellState == 3)
         {
            _loc2_ += "元宝" + "</p>";
         }
         else
         {
            _loc2_ += "点卷" + "</p>";
         }
         return _loc2_;
      }
      
      public static function priceToString(param1:PropBaseData) : String
      {
         var _loc2_:String = "";
         if(param1.price <= 0)
         {
            return "<p class=\"left\">出售价格：不可出售</p>";
         }
         _loc2_ = "<p class=\"left\">出售价格：" + String(param1.price);
         if(param1.SellState == 0)
         {
            _loc2_ += "未知" + "</p>";
         }
         else if(param1.SellState == 1)
         {
            _loc2_ += "铜币" + "</p>";
         }
         else if(param1.SellState == 2)
         {
            _loc2_ += "绑定铜币" + "</p>";
         }
         else if(param1.SellState == 3)
         {
            _loc2_ += "元宝" + "</p>";
         }
         else
         {
            _loc2_ += "点卷" + "</p>";
         }
         return _loc2_;
      }
      
      private static function subTypeToString(param1:int) : String
      {
         var _loc2_:int = param1;
         switch(0)
         {
            default:
               return "";
         }
      }
      
      private static function typeToString(param1:int) : String
      {
         var _loc2_:int = param1;
         switch(0)
         {
            default:
               return "";
         }
      }
      
      private static function getBloodlust(param1:String, param2:String, param3:int = 1, param4:String = "", param5:int = 0, param6:int = 0) : String
      {
         var _loc11_:uint = 0;
         if(param1 == "")
         {
            return "";
         }
         if(param2 == "")
         {
            return "";
         }
         if(param1 == null)
         {
            if(param6 == 0)
            {
               return "";
            }
            return "<font color=\"#FF33FF\">属性未激活" + "</font>" + "<br/>";
         }
         if(param2 == null)
         {
            return "";
         }
         var _loc7_:Array = param1.split(",");
         var _loc8_:Array = param2.split(",");
         var _loc9_:Array = param4.split(",");
         var _loc10_:String = "";
         if(_loc7_.length == 0)
         {
            return "";
         }
         while(_loc11_ < _loc7_.length)
         {
            switch(int(_loc7_[_loc11_]))
            {
               case FitRateData.m_AttackPhy:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 5 && _loc8_[_loc11_] <= 15)
                     {
                        _loc10_ += "<font color=\"#00ff30\">物理攻击提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 20 && _loc8_[_loc11_] <= 30)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">物理攻击提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 35 && _loc8_[_loc11_] <= 45)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">物理攻击提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 50)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">物理攻击提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理攻击提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理攻击提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理攻击提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_defPhy:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">物理防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">物理防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">物理防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">物理防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理防御提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理防御提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理防御提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_defMp:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">法术防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">法术防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">法术防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">法术防御提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术防御提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术防御提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术防御提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_attackStrength:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">攻击强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">攻击强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">攻击强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">攻击强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "攻击强度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "攻击强度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "攻击强度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_magicStrength:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">法术强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">法术强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">法术强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">法术强度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术强度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术强度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术强度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_nicety:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 20 && _loc8_[_loc11_] <= 60)
                     {
                        _loc10_ += "<font color=\"#00ff30\">命中值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 80 && _loc8_[_loc11_] <= 120)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">命中值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 140 && _loc8_[_loc11_] <= 180)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">命中值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 200)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">命中值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "命中值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "命中值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "命中值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_crit:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 20 && _loc8_[_loc11_] <= 60)
                     {
                        _loc10_ += "<font color=\"#00ff30\">会心值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 80 && _loc8_[_loc11_] <= 120)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">会心值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 140 && _loc8_[_loc11_] <= 180)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">会心值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 200)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">会心值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "会心值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "会心值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "会心值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_phyPenetration:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">物理穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">物理穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">物理穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">物理穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理穿透提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理穿透提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "物理穿透提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_magicPenetration:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 > _loc11_)
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术穿透提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_tenacityLevel:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">韧性等级提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">韧性等级提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">韧性等级提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">韧性等级提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "韧性等级提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "韧性等级提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "韧性等级提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_MaxHp:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 150 && _loc8_[_loc11_] <= 450)
                     {
                        _loc10_ += "<font color=\"#00ff30\">生命值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 600 && _loc8_[_loc11_] <= 900)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">生命值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 1050 && _loc8_[_loc11_] <= 1350)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">生命值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 1500)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">生命值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "生命值上限提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "生命值上限提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "生命值上限提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_MaxMp:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 150 && _loc8_[_loc11_] <= 450)
                     {
                        _loc10_ += "<font color=\"#00ff30\">法力值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 600 && _loc8_[_loc11_] <= 900)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">法力值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 1050 && _loc8_[_loc11_] <= 1050)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">法力值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 1500)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">法力值上限提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法力值上限提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法力值上限提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法力值上限提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_moveSpeed:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">移动速度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">移动速度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">移动速度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">移动速度提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "移动速度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "移动速度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "移动速度提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_jumpLevel:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">跳跃力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">跳跃力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">跳跃力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">跳跃力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "跳跃力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "跳跃力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "跳跃力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_str:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">力量提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">力量提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">力量提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">力量提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "力量提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "力量提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "力量提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_int:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">灵力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">灵力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">灵力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">灵力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "灵力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "灵力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "灵力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_Sta:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">体力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">体力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">体力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">体力提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "体力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "体力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "体力提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_Dex:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">精准提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">精准提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">精准提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">精准提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "精准提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "精准提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "精准提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_Agi:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">灵巧提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">灵巧提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">灵巧提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">灵巧提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "灵巧提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "灵巧提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "灵巧提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_AttackMp:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 5 && _loc8_[_loc11_] <= 15)
                     {
                        _loc10_ += "<font color=\"#00ff30\">法术攻击" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 20 && _loc8_[_loc11_] <= 30)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">法术攻击" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 35 && _loc8_[_loc11_] <= 45)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">法术攻击" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 50)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">法术攻击" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术攻击" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术攻击" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "法术攻击" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  break;
               case FitRateData.m_jouk:
                  if(param3 == 1)
                  {
                     if(_loc8_[_loc11_] >= 1 && _loc8_[_loc11_] <= 29)
                     {
                        _loc10_ += "<font color=\"#00ff30\">闪避值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 30 && _loc8_[_loc11_] <= 59)
                     {
                        _loc10_ += "<font color=\"#0a2ff\">闪避值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 60 && _loc8_[_loc11_] <= 89)
                     {
                        _loc10_ += "<font color=\"#ff01f0\">闪避值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                     else if(_loc8_[_loc11_] >= 90 && _loc8_[_loc11_] <= 100)
                     {
                        _loc10_ += "<font color=\"#ff7e05\">闪避值提高" + String(_loc8_[_loc11_]) + "</font>" + getShiftValue(0) + "<br/>";
                     }
                  }
                  else if(param3 == 2)
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "闪避值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else if(param5 >= _loc9_[_loc11_])
                  {
                     _loc10_ += "<p>" + "<font color=\"#00ff30\">" + "（" + _loc9_[_loc11_] + "）套装：" + "闪避值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
                  else
                  {
                     _loc10_ += "<p>" + "<font color=\"#666666\">" + "（" + _loc9_[_loc11_] + "）套装：" + "闪避值提高" + String(_loc8_[_loc11_]) + "</font>" + "</p>";
                  }
            }
            _loc11_++;
         }
         if(param3 != 1)
         {
            return _loc10_;
         }
         return "<p>" + "<body2>" + "</body2>" + "</p>" + _loc10_;
      }
      
      private static function getShiftValue(param1:int) : String
      {
         if(param1 == FitRateData.m_canShift)
         {
            return "<font color=\"#00CC00\">" + "（可转移）" + "</font>" + "</b>";
         }
         if(param1 == FitRateData.m_NoShift)
         {
            return "<font color=\"#FF0000\">" + "（不可转移）" + "</font>" + "</b>";
         }
         return "";
      }
      
      private static function getAgileHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.agile);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "敏捷：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getDexterousHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.dexterous);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "闪避：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getCriticalHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.critical);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "暴击：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getTenHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.ten);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "坚韧：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getMovespeedHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.moveSpeed);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "移动：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getDexHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.strictfp);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + "：命中";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + "</p>";
      }
      
      private static function getStaminaHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.stamina);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "体质：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getIntelligenceHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.intelligence);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "智力：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getStrengthHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.strength);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "力量：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      public static function getChildSort(param1:uint) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = "头盔";
               break;
            case 2:
               _loc2_ = "项链";
               break;
            case 3:
               _loc2_ = "肩铠";
               break;
            case 4:
               _loc2_ = "披风";
               break;
            case 5:
               _loc2_ = "上衣";
               break;
            case 6:
               _loc2_ = "裙裤";
               break;
            case 7:
               _loc2_ = "腰带";
               break;
            case 8:
               _loc2_ = "手套";
               break;
            case 9:
               _loc2_ = "鞋子";
               break;
            case 10:
               _loc2_ = "武器";
               break;
            case 11:
               _loc2_ = "戒指";
               break;
            case 12:
               _loc2_ = "配饰";
               break;
            case 13:
               _loc2_ = "时装衣服";
               break;
            case 14:
               _loc2_ = "时装裤子";
         }
         return "<p class=\"left\">" + _loc2_ + "</p>";
      }
      
      public static function getWeaponKindDes(param1:int) : String
      {
         return "<p class=\"left\">" + "适合" + SoulModel.WeapKind[param1] + "类武魂使用" + "</p>";
      }
      
      public static function getType(param1:PropFitData) : String
      {
         var _loc2_:String = "";
         if(param1.ItemKind1 == constCFG.IK1_NIUDAN)
         {
            return "<p class=\"left\">" + "类型：扭蛋" + "</p>";
         }
         if(param1.ItemKind1 == DefineIk.IK1_WEAPON_AWAKE)
         {
            if(param1.ItemKind2 == DefineIk.IK2_SOUL_REBIRTH || param1.ItemKind2 == DefineIk.IK2_SOUL_SEAL_ITEM)
            {
               return "<p class=\"left\">" + "类型：封印物品" + "</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_DEITY_WEAPON_MATERIAL)
            {
               return "<p class=\"left\">" + "类型：神兵材料" + "</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_SOUL_PEERLESS)
            {
               return "<p class=\"left\">" + "类型：无双觉醒" + "</p>";
            }
            return "<p class=\"left\">" + "类型：觉醒、突破物品" + "</p>";
         }
         if(param1.ItemKind1 == DefineIk.IK1_MENTAL_METHOD)
         {
            if(param1.ItemKind2 == DefineIk.IK2_MENTAL_METHOD)
            {
               return "<p class=\"left\">" + "类型：心法" + "</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_MENTAL_METHOD_MATERIAL)
            {
               return "<p class=\"left\">" + "类型：心法材料" + "</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_MENTAL_METHOD_EXPLOIT)
            {
               return "<p class=\"left\">" + "类型：军功" + "</p>";
            }
         }
         else
         {
            if(param1.ItemKind1 == DefineIk.IK1_AWAKE_SOUL)
            {
               return "<p class=\"left\">" + "类型：觉醒、突破物品" + "</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_VIP_ITEM)
            {
               return "<p class=\"left\">" + "类型：系统道具" + "</p>";
            }
            if(param1.ItemKind1 == DefineIk.IK1_SOUL_CASTING)
            {
               return "<p class=\"left\">" + "类型：铸魂道具" + "</p>";
            }
            if(param1.ItemKind1 == DefineIk.IK1_SOUL_SKIN)
            {
               return "<p class=\"left\">" + "类型：武魂皮肤" + "</p>";
            }
            if(param1.ItemKind1 == DefineIk.IK1_UNIFY)
            {
               if(param1.ItemKind2 == DefineIk.IK2_BARRACK_TRAIN_RES)
               {
                  return "<p class=\"left\">" + "类型：城池道具" + "</p>";
               }
               return "<p class=\"left\">" + "类型：资源" + "</p>";
            }
            if(param1.ItemKind1 == DefineIk.IK1_SPIRIT)
            {
               return "<p class=\"left\">类型：器魂</p>";
            }
            if(param1.ItemKind1 == DefineIk.IK1_WEAPON_SOUL)
            {
               return "<p class=\"left\">类型：武魂进阶</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_MATERIAL)
            {
               return "<p class=\"left\">类型：天命兽材料</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_EGGS)
            {
               return "<p class=\"left\">类型：天命兽</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_FOOT)
            {
               return "<p class=\"left\">类型：足迹</p>";
            }
            if(param1.ItemKind2 == DefineIk.IK2_ACTION)
            {
               return "<p class=\"left\">类型：动作</p>";
            }
            if(param1.ItemKind1 == constCFG.IK1_EQUIP)
            {
               switch(param1.ItemKind2)
               {
                  case constCFG.IK2_CLOTHETC:
                  case constCFG.IK2_CLOTH_FACE:
                  case constCFG.IK2_CLOTH_TROUSERS:
                  case constCFG.IK2_CLOTH_SHOES:
                  case constCFG.IK2_CLOTH_BACKGROUND:
                     return "<p class=\"left\">" + "类型：时装" + "</p>";
                  case constCFG.IK2_CLOTHETC_HEAD:
                  case constCFG.IK2_CLOTHETC_BODY:
                  case constCFG.IK2_CLOTHETC_WEAPON:
                  case constCFG.IK2_CLOTHETC_BACK:
                     return "<p class=\"left\">" + "类型：时装" + "</p>";
                  case constCFG.IK2_SOUL:
                     return "<p class=\"left\">" + "类型：武魂" + "</p>";
                  case constCFG.IK2_CLOTHETC_SPIRIT:
                     return "<p class=\"left\">" + "类型：梦兽" + "</p>";
                  case constCFG.IK2_JADE:
                     return "<p class=\"left\">" + "类型：玉佩" + "</p>";
                  case constCFG.IK2_SOUL_BACKGROUND:
                     return "<p class=\"left\">" + "类型：时装" + "</p>";
                  default:
                     return "<p class=\"left\">" + "类型：未知" + param1.ItemKind2.toString() + "</p>";
               }
            }
            else
            {
               if(param1.ItemKind1 == DefineIk.IK1_TOKEN_ATIVITY)
               {
                  return "<p class=\"left\">" + "类型：活动道具" + "</p>";
               }
               if(param1.ItemKind1 == DefineIk.IK1_SOUL_TREASURE)
               {
                  switch(param1.ItemKind2)
                  {
                     case DefineIk.IK2_WEAPON_SOUL:
                        return "<p class=\"left\">" + "类型：武魂进阶" + "</p>";
                     case DefineIk.IK2_SOUL_TREASURE1:
                        return "<p class=\"left\">" + "类型：异宝.马匹" + "</p>";
                     case DefineIk.IK2_SOUL_TREASURE2:
                        return "<p class=\"left\">" + "类型：异宝.铠甲" + "</p>";
                     case DefineIk.IK2_SOUL_TREASURE3:
                        return "<p class=\"left\">" + "类型：异宝.印" + "</p>";
                     case DefineIk.IK2_SOUL_TREASURE4:
                        return "<p class=\"left\">" + "类型：异宝.壁" + "</p>";
                     case DefineIk.IK2_SOUL_TREASURE5:
                        return "<p class=\"left\">" + "类型：异宝.书" + "</p>";
                     case DefineIk.IK2_SOUL_TREASURE6:
                        return "<p class=\"left\">" + "类型：异宝.符" + "</p>";
                  }
               }
               else
               {
                  switch(param1.ItemKind2)
                  {
                     case constCFG.IK2_FILLSTONE:
                        return "<p class=\"left\">" + "类型：镶嵌宝石" + "</p>";
                     case constCFG.IK2_STARSTONE:
                        return "<p class=\"left\">" + "类型：加星宝石" + "</p>";
                     case constCFG.IK2_FOOD:
                        return "<p class=\"left\">" + "类型：药品" + "</p>";
                     case constCFG.IK2_TASK_HERO:
                        return "<p class=\"left\">" + "类型：普通物品" + "</p>";
                     case constCFG.IK2_JADEBOOK:
                        return "<p class=\"left\">" + "类型：玉佩技能书" + "</p>";
                     case constCFG.IK2_GUAXIANGMAT:
                        return "<p class=\"left\">" + "类型：升级玉佩卦象的物品" + "</p>";
                     case constCFG.IK2_SOULBOOK:
                        return "<p class=\"left\">" + "类型：武魂的智慧之书" + "</p>";
                     case constCFG.IK2_SYSTEM:
                        return "<p class=\"left\">" + "类型：系统道具" + "</p>";
                     case DefineIk.IK2_EXTEND_EXP:
                        return "<p class=\"left\">" + "类型：水晶" + "</p>";
                     case DefineIk.IK2_ORBMENT_STONE:
                        return "<p class=\"left\">" + "类型：星魂石" + "</p>";
                     case DefineIk.IK2_ORBMENT_SEPITH:
                        return "<p class=\"left\">" + "类型：星魂碎片" + "</p>";
                     case DefineIk.IK2_VIP_EXPERIENCE:
                        return "<p class=\"left\">" + "类型：GP体验卡" + "</p>";
                     case DefineIk.IK2_SUMMON:
                        return "<p class=\"left\">" + "类型：怪物兵卡" + "</p>";
                     case DefineIk.IK2_SOULCLIP:
                        return "<p class=\"left\">" + "类型：武魂碎片" + "</p>";
                     case DefineIk.IK2_ACTIVITY_BLADE:
                        return "<p class=\"left\">" + "类型：器灵道具" + "</p>";
                     case DefineIk.IK2_WALKER_BOOK:
                        return "<p class=\"left\">" + "类型：行者道具" + "</p>";
                     case DefineIk.IK2_WEAPON_CLIP:
                        return "<p class=\"left\">" + "类型：图纸碎片" + "</p>";
                     case DefineIk.IK2_SYSTEM_CLIP:
                        return "<p class=\"left\">" + "类型：道具碎片" + "</p>";
                     case DefineIk.IK2_DEITY_WEAPON:
                        return "<p class=\"left\">" + "类型：神兵" + "</p>";
                     case DefineIk.IK2_HALO:
                        return "<p class=\"left\">" + "类型：光环" + "</p>";
                     case DefineIk.IK2_WATER:
                        return "<p class=\"left\">" + "类型：御灵" + "</p>";
                     case DefineIk.IK2_SKILL_SLOT:
                        return "<p class=\"left\">" + "类型：灵炼词条" + "</p>";
                     default:
                        return "<p class=\"left\">" + "类型：未知" + param1.ItemKind2.toString() + "</p>";
                  }
               }
            }
         }
         return "";
      }
      
      private static function getTimeLimit(param1:uint) : String
      {
         if(param1 > 0)
         {
            return "<p class=\"left\"><font color=\'#ff0000\'>剩余天数：" + param1 + "天</font>" + "</p>";
         }
         return "";
      }
      
      public static function getVocation(param1:String) : String
      {
         var t_limitArr:*;
         var t_str:*;
         var t_getStr:*;
         var t_bRed:*;
         var i:*;
         var _arg1:String = param1;
         var _vocation:* = _arg1;
         var getStr:* = function(param1:String):Array
         {
            switch(param1)
            {
               case "1":
                  return ["职业1",1];
               case "2":
                  return ["职业2",2];
               case "3":
                  return ["职业3",3];
               case "4":
                  return ["职业4",4];
               case "5":
                  return ["职业5",5];
               case "6":
                  return ["职业6",6];
               default:
                  return ["",0];
            }
         };
         if(!PlayerModel.me)
         {
            return "";
         }
         if(_vocation == "-1")
         {
            return "无限制";
         }
         t_limitArr = _vocation.split(/,/);
         t_str = "";
         t_getStr = "";
         t_bRed = false;
         i = 0;
         while(i < t_limitArr.length)
         {
            t_getStr = getStr(t_limitArr[i])[0];
            if(!t_bRed)
            {
               t_bRed = getStr(t_limitArr[i])[1] == PlayerModel.me.classID;
            }
            if(t_getStr != "")
            {
               t_str += t_getStr + "  ";
            }
            i += 1;
         }
         if(Boolean(t_bRed))
         {
            t_str = "<p class=\"white\">" + t_str + "</p>";
         }
         else
         {
            t_str = "<p class=\"red\">" + t_str + "</p>";
         }
         return t_str;
      }
      
      private static function getAtteributeHTML(param1:PropFitData) : String
      {
         var _loc2_:int = param1.physicsAttack - PropFitData(NewPropDataList.g_propList.getProp(param1.itemId)).physicsAttack;
         if(param1.physicsAttack == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "物理攻击提高：" + "<p class=\"white\">" + param1.physicsAttack.toString() + getStarBiValue(param1,param1.physicsAttack) + "</p>";
      }
      
      private static function getDecodedAttHTML(param1:PropFitData) : String
      {
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:String = "";
         var _loc4_:String = "";
         var _loc5_:String = "";
         var _loc6_:String = "";
         var _loc7_:String = "";
         while(_loc2_ < param1.descString.length)
         {
            _loc7_ += "<p class=\"left\">";
            _loc8_ = StringUtil.extractStringToArray(String(param1.descString[_loc2_]),",");
            if(param1.ItemKind2 != constCFG.IK2_JADE && param1.ItemKind2 != constCFG.IK2_JADEBOOK && _loc8_.length == 3)
            {
               switch(_loc8_[0])
               {
                  case "ADD":
                     _loc5_ = "+ ";
                     break;
                  case "MUL":
                     _loc5_ = "* ";
                     break;
                  case "SET":
                     _loc5_ = "= ";
               }
               switch(_loc8_[1])
               {
                  case "STR":
                     _loc4_ = "力量：";
                     break;
                  case "STA":
                     _loc4_ = "体质：";
                     break;
                  case "INT":
                     _loc4_ = "智力：";
                     break;
                  case "DEX":
                     _loc4_ = "敏捷：";
                     break;
                  case "CRITICAL":
                     _loc4_ = "暴击：";
                     break;
                  case "PARRY":
                     _loc4_ = "闪避：";
                     break;
                  case "TEN":
                     _loc4_ = "韧性：";
                     break;
                  case "HIT":
                     _loc4_ = "命中：";
                     break;
                  case "DEF":
                     _loc4_ = "防御：";
                     break;
                  case "ATK":
                     _loc4_ = "攻击：";
                     break;
                  case "MAX_HP":
                  case "HP":
                     _loc4_ = "气血：";
                     break;
                  case "MAX_MP":
                  case "MP":
                     _loc4_ = "内力：";
                     break;
                  case "SPEED":
                     _loc4_ = "速度：";
                     break;
                  case "ATK_ATTR_TYPE":
                     _loc4_ = "";
                     break;
                  case "ATK_ATTR":
                     if(_loc6_ == "ATTR_TYPE_EARTH")
                     {
                        _loc4_ = "土";
                     }
                     if(_loc6_ == "ATTR_TYPE_FIRE")
                     {
                        _loc4_ = "火";
                     }
                     if(_loc6_ == "ATTR_TYPE_GOLD")
                     {
                        _loc4_ = "金";
                     }
                     if(_loc6_ == "ATTR_TYPE_WOOD")
                     {
                        _loc4_ = "木";
                     }
                     if(_loc6_ == "ATTR_TYPE_WATER")
                     {
                        _loc4_ = "水";
                     }
               }
               _loc6_ = _loc8_[2];
            }
            if(param1.ItemKind2 == constCFG.IK2_JADEBOOK && _loc8_.length == 2)
            {
               _loc9_ = StringUtil.extractStringToArray(String(_loc8_[_loc2_]),"=");
               switch(_loc9_[0])
               {
                  case "SkillKind":
                     _loc4_ = "玉佩技能";
                     if(_loc9_[1] == "1")
                     {
                        _loc5_ = " 移动技能 ";
                     }
                     if(_loc9_[1] == "2")
                     {
                        _loc5_ = " 变身技能 ";
                     }
                     if(_loc9_[1] == "3")
                     {
                        _loc5_ = " 控制技能 ";
                     }
                     break;
                  case "SkillId":
                     _loc4_ = "玉佩技能ID ";
                     _loc5_ = _loc8_[1];
               }
               _loc6_ = "";
            }
            if(_loc4_ != "")
            {
               if(_loc2_ > 0)
               {
                  _loc7_ += getFontColor(param1.quality);
               }
               else
               {
                  _loc7_ += "<font color=\"#FFFFFF\">";
               }
               _loc7_ += _loc4_;
               _loc7_ += _loc6_;
               _loc7_ += "</font>" + "</p>";
            }
            _loc2_++;
         }
         return _loc7_;
      }
      
      private static function getAtkHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.atk);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "攻击：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getDefHTML(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.def);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "防御：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getPhysicsAttackHTML(param1:PropFitData) : String
      {
         var _loc2_:int = param1.physicsAttack - PropFitData(NewPropDataList.g_propList.getProp(param1.itemId)).physicsAttack;
         if(param1.physicsAttack == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "物理攻击提高：" + "<p class=\"white\">" + param1.physicsAttack.toString() + getStarBiValue(param1,param1.physicsAttack) + "</p>";
      }
      
      private static function getPhysicsRecoveryHTML(param1:PropFitData) : String
      {
         var _loc2_:int = param1.physicsRecovery - PropFitData(NewPropDataList.g_propList.getProp(param1.itemId)).physicsRecovery;
         if(param1.physicsRecovery == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "物理防御提高：" + "<p class=\"white\">" + param1.physicsRecovery.toString() + getStarBiValue(param1,param1.physicsRecovery) + "</p>";
      }
      
      private static function getMagicAttackHTML(param1:PropFitData) : String
      {
         var _loc2_:int = param1.magicAttack - PropFitData(NewPropDataList.g_propList.getProp(param1.itemId)).magicAttack;
         if(param1.magicAttack == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "法术攻击提高：" + "<p class=\"white\">" + param1.magicAttack.toString() + getStarBiValue(param1,param1.magicAttack) + "</p>";
      }
      
      private static function getMagicRecoveryHTML(param1:PropFitData) : String
      {
         var _loc2_:int = param1.magicRecovery - PropFitData(NewPropDataList.g_propList.getProp(param1.itemId)).magicRecovery;
         if(param1.magicRecovery == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "法术防御提高：" + "<p class=\"white\">" + param1.magicRecovery.toString() + getStarBiValue(param1,param1.magicRecovery) + "</p>";
      }
      
      private static function getMoveSpeed(param1:PropFitData) : String
      {
         if(param1.moveSpeed == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "移动速度：" + "<p class=\"white\">" + "+" + param1.moveSpeed.toString() + "</p>";
      }
      
      private static function getAttackStrength(param1:PropFitData) : String
      {
         if(param1.attackStrength == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "攻击强度：" + "<p class=\"white\">" + "+" + param1.attackStrength.toString() + "</p>";
      }
      
      private static function getMagicStrength(param1:PropFitData) : String
      {
         if(param1.magicStrength == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "魔法强度：" + "<p class=\"white\">" + "+" + param1.magicStrength.toString() + "</p>";
      }
      
      private static function getDurabilityHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Math.ceil(param1.curDurability / 100);
         if(_loc2_ <= 10)
         {
            return "<p class=\"white\">" + "耐久度：" + "<font color=\"#FF0000\">" + _loc2_.toString() + "</font>" + "/" + param1.maxDurability.toString() + "</p>";
         }
         return "<p class=\"white\">" + "耐久度：" + _loc2_.toString() + "/" + param1.maxDurability.toString() + "</p>";
      }
      
      private static function getWaterEffHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.waterEff);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "水系攻击：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getFireEffHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.fireEff);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "火系攻击：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getEarthEffHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.earthEff);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "土系攻击：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getWoodEffHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.woodEff);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "木系攻击：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getThunderEffHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.thunderEff);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "金系攻击：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getJadebookHtml(param1:PropFitData) : String
      {
         var _loc2_:int = int(param1.jadeSkillKind);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "玉佩技能攻击：";
         if(_loc2_ == 1)
         {
            _loc3_ += " 移动技能 ";
         }
         if(_loc2_ == 2)
         {
            _loc3_ += " 变身技能 ";
         }
         if(_loc2_ == 3)
         {
            _loc3_ += " 控制技能 ";
         }
         _loc3_ += "</font>" + "</p>";
         _loc2_ = int(param1.jadeSkillID);
         if(_loc2_ == 0)
         {
            return _loc3_;
         }
         _loc3_ = "<p class=\"left\">" + getFontColor(param1.quality) + "玉佩技能ID：";
         _loc3_ += String(_loc2_);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getJadeHtml(param1:PropFitData) : String
      {
         var _loc2_:int = int(param1.jadeType);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "玉佩属性：";
         if(_loc2_ == 1)
         {
            _loc3_ += " 金 ";
         }
         if(_loc2_ == 2)
         {
            _loc3_ += " 木 ";
         }
         if(_loc2_ == 3)
         {
            _loc3_ += " 水 ";
         }
         if(_loc2_ == 4)
         {
            _loc3_ += " 火 ";
         }
         if(_loc2_ == 5)
         {
            _loc3_ += " 土 ";
         }
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getPoisonEffHtml(param1:PropFitData) : String
      {
         if(param1.poisonEff == 0)
         {
            return "";
         }
         return "<p class=\"left\">" + "毒抗性" + "  +" + param1.poisonEff.toString() + "<p class=\"white\">" + "</p>";
      }
      
      private static function getSocketHTML(param1:PropFitData) : String
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:String = "";
         if(param1.canMakeHole == 0)
         {
            return "";
         }
         _loc3_ = "<p>" + "<body4>" + "</body4>" + "</p>";
         _loc3_ += "<p class=\"left\">" + "宝石孔数 ：" + getStoneNum(param1) + "/3" + "</p>";
         var _loc4_:int = int(param1.holeCount);
         if(_loc4_ > 0)
         {
            _loc3_ += "<p class=\"left\">" + "①    ";
            _loc3_ += getStoneInfor(param1,0);
            _loc3_ += "</p>";
         }
         if(_loc4_ > 1)
         {
            _loc3_ += "<p class=\"left\">" + "②    ";
            _loc3_ += getStoneInfor(param1,1);
            _loc3_ += "</p>";
         }
         if(_loc4_ > 2)
         {
            _loc3_ += "<p class=\"left\">" + "③    ";
            _loc3_ += getStoneInfor(param1,2);
            _loc3_ += "</p>";
         }
         if(_loc4_ > 3)
         {
            _loc3_ += "<p class=\"left\">" + "④    ";
            _loc3_ += getStoneInfor(param1,3);
            _loc3_ += "</p>";
         }
         if(_loc4_ > 4)
         {
            _loc3_ += "<p class=\"left\">" + "⑤    ";
            _loc3_ += getStoneInfor(param1,4);
            _loc3_ += "</p>";
         }
         return _loc3_ + ("<p>" + "<body5>" + "</body5>" + "</p>");
      }
      
      private static function getPackHTML(param1:PropFitData) : String
      {
         if(param1.ItemKind1 == DefineIk.IK1_TOKEN_ATIVITY)
         {
            return "<p class=\"left\">" + "物品数量 ：" + String(param1.curHeapNum) + "</p>";
         }
         return "<p class=\"left\">" + "可叠加数 ：" + String(param1.curHeapNum) + "/" + String(param1.maxHeapNum) + "</p>";
      }
      
      private static function getStoneNum(param1:PropFitData) : int
      {
         return param1.holeCount;
      }
      
      private static function getStoneInfor(param1:PropFitData, param2:int) : String
      {
         var _loc4_:String = null;
         var _loc5_:PropFitData = null;
         var _loc6_:Array = null;
         var _loc3_:int = int(param1.holeList[param2]);
         if(_loc3_ <= 0)
         {
            return "此孔未镶嵌宝石";
         }
         _loc5_ = NewPropDataList.g_propList.getProp(_loc3_) as PropFitData;
         _loc6_ = _loc5_.descString[0].split(",");
         switch(_loc6_[1])
         {
            case "ATK":
               _loc4_ = _loc5_.name + " 攻击+" + _loc6_[2];
               break;
            case "DEF":
               _loc4_ = _loc5_.name + " 防御+" + _loc6_[2];
               break;
            case "HP":
            case "MAX_HP":
               _loc4_ = _loc5_.name + " 气血+" + _loc6_[2];
               break;
            case "HIT":
               _loc4_ = _loc5_.name + " 命中+" + _loc6_[2];
               break;
            case "PARRY":
               _loc4_ = _loc5_.name + " 闪避+" + _loc6_[2];
               break;
            case "CRITICAL":
               _loc4_ = _loc5_.name + " 暴击+" + _loc6_[2];
               break;
            case "TEN":
               _loc4_ = _loc5_.name + " 韧性+" + _loc6_[2];
               break;
            case "MP":
            case "MAX_MP":
               _loc4_ = _loc5_.name + " 内力+" + _loc6_[2];
               break;
            default:
               _loc4_ = _loc5_.name + "未知属性" + _loc6_[2];
         }
         return _loc4_;
      }
      
      private static function getFitStoneInfo(param1:String, param2:uint, param3:String) : String
      {
         if(param1 == null)
         {
            return "";
         }
         if(param2 >= 1 && param2 <= 3)
         {
            return "<p class=\"left\">" + "<font color=\"#00ff30\">" + param3 + "：" + param1 + "</font>" + "</p>";
         }
         if(param2 >= 4 && param2 <= 6)
         {
            return "<p class=\"left\">" + "<font color=\"#0a2ff\">" + param3 + "：" + param1 + "</font>" + "</p>";
         }
         if(param2 >= 7 && param2 <= 8)
         {
            return "<p class=\"left\">" + "<font color=\"#ff01f0\">" + param3 + "：" + param1 + "</font>" + "</p>";
         }
         if(param2 == 9)
         {
            return "<p class=\"left\">" + "<font color=\"#ff7e05\">" + param3 + "：" + param1 + "</font>" + "</p>";
         }
         return "";
      }
      
      private static function getAddHPHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.maxHPadd);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "生命值上限：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getAddMPHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.maxMPadd);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "法力值上限：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getMPbackHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.MPback);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "内力：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function getHPbackHtml(param1:PropFitData) : String
      {
         var _loc2_:Number = Number(param1.HPback);
         if(_loc2_ == 0)
         {
            return "";
         }
         var _loc3_:String = "<p class=\"left\">" + getFontColor(param1.quality) + "气血：";
         if((_loc2_ & 3) == 0)
         {
            _loc3_ += " + ";
         }
         if((_loc2_ & 3) == 1)
         {
            _loc3_ += " * ";
         }
         if((_loc2_ & 3) == 2)
         {
            _loc3_ += " = ";
         }
         _loc3_ += String(_loc2_ >> 2);
         return _loc3_ + ("</font>" + "</p>");
      }
      
      private static function canDestroy(param1:uint) : String
      {
         if(param1 != 1)
         {
            return "不可销毁";
         }
         return "可销毁";
      }
      
      public static function iconQuality(param1:uint) : Array
      {
         switch(param1)
         {
            case 0:
            case 1:
               return [new GlowFilter(16777215,1,2,2,3,BitmapFilterQuality.HIGH)];
            case 2:
               return [new GlowFilter(65280,1,2,2,3,BitmapFilterQuality.HIGH)];
            case 3:
               return [new GlowFilter(43775,1,2,2,3,BitmapFilterQuality.HIGH)];
            case 4:
               return [new GlowFilter(10027263,1,2,2,3,BitmapFilterQuality.HIGH)];
            case 5:
               return [new GlowFilter(16763904,1,2,2,3,BitmapFilterQuality.HIGH)];
            default:
               return [];
         }
      }
      
      public static function nameQuality(param1:String, param2:uint) : String
      {
         switch(param2)
         {
            case 0:
            case 1:
               return "<p>" + "<font color=\"#FFFFFF\">" + param1 + "</font>" + "</p>";
            case 2:
               return "<p>" + "<font color=\"#00FF00\">" + param1 + "</font>" + "</p>";
            case 3:
               return "<p>" + "<font color=\"#00AAFF\">" + param1 + "</font>" + "</p>";
            case 4:
               return "<p>" + "<font color=\"#9900FF\">" + param1 + "</font>" + "</p>";
            case 5:
               return "<p>" + "<font color=\"#FFCC00\">" + param1 + "</font>" + "</p>";
            case 6:
               return "<p>" + "<font color=\"#CCFF00\">" + param1 + "</font>" + "</p>";
            default:
               return "";
         }
      }
      
      public static function nameQuality1(param1:String, param2:uint) : String
      {
         switch(param2)
         {
            case 0:
            case 1:
               return "<font color=\"#FFFFFF\">" + param1 + "</font>";
            case 2:
               return "<font color=\"#00FF00\">" + param1 + "</font>";
            case 3:
               return "<font color=\"#00AAFF\">" + param1 + "</font>";
            case 4:
               return "<font color=\"#9900FF\">" + param1 + "</font>";
            case 5:
               return "<font color=\"#FFCC00\">" + param1 + "</font>";
            case 6:
               return "<font color=\"#CCFF00\">" + param1 + "</font>";
            default:
               return "";
         }
      }
      
      public static function getTreasureQuality(param1:uint) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = "白";
               break;
            case 2:
               _loc2_ = "绿";
               break;
            case 3:
               _loc2_ = "蓝";
               break;
            case 4:
               _loc2_ = "紫";
               break;
            case 5:
               _loc2_ = "橙";
               break;
            case 6:
               _loc2_ = "神";
         }
         return _loc2_;
      }
      
      public static function getTreasureAttr(param1:uint, param2:uint) : String
      {
         var _loc6_:int = 0;
         var _loc9_:SoulTreasureBaseXmlData = null;
         var _loc10_:SoulTreasureBaseXmlData = null;
         var _loc3_:String = "";
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         _loc6_ = int(SoulAttrCalculater.ATTR_START);
         while(_loc6_ <= SoulAttrCalculater.ATTR_END)
         {
            _loc4_[_loc6_] = 0;
            _loc5_[_loc6_] = 0;
            _loc6_++;
         }
         SoulAttrCalculater.getInstance().getSoulTreasureAttr(param1,param2,10,_loc4_);
         var _loc7_:PropBaseData = SoulModel.getInstance().curTreasure;
         var _loc8_:Boolean = false;
         if(Boolean(_loc7_))
         {
            _loc9_ = SoulModel.getInstance().getSoulTreasureBase().getValue(param1);
            _loc10_ = SoulModel.getInstance().getSoulTreasureBase().getValue(_loc7_.itemId);
            if(_loc9_.Position == _loc10_.Position)
            {
               _loc8_ = true;
               SoulAttrCalculater.getInstance().getSoulTreasureAttr(_loc7_.itemId,_loc7_.treasureLevel,10,_loc5_);
            }
         }
         _loc6_ = int(SoulAttrCalculater.ATTR_START);
         while(_loc6_ <= SoulAttrCalculater.ATTR_END)
         {
            if(_loc4_[_loc6_] != 0 || _loc5_[_loc6_] != 0)
            {
               _loc3_ += "<font color=\"#00FF00\">";
               _loc3_ += SoulAttrCalculater.ATTR_NAME[_loc6_] + "：+" + _loc4_[_loc6_];
               _loc3_ += "</font>";
               if(Boolean(_loc7_) && _loc8_)
               {
                  _loc5_[_loc6_] = _loc4_[_loc6_] - _loc5_[_loc6_];
                  if(_loc5_[_loc6_] < 0)
                  {
                     _loc3_ += "<font color=\"#FF0000\"> ↓";
                     _loc5_[_loc6_] *= -1;
                  }
                  else if(_loc5_[_loc6_] == 0)
                  {
                     _loc3_ += "<font color=\"#FFFFFF\"> →";
                  }
                  else
                  {
                     _loc3_ += "<font color=\"#00FF00\"> ↑";
                  }
                  _loc3_ += _loc5_[_loc6_] + "</font>";
               }
               _loc3_ += "\n";
            }
            _loc6_++;
         }
         return _loc3_ + "<font color=\"#00FFFF\">（器灵达到10阶可发挥全部实力）</font>";
      }
      
      public static function getTreasureSkill(param1:uint) : String
      {
         var _loc2_:String = "";
         var _loc3_:SoulTreasureBaseXmlData = SoulModel.getInstance().getSoulTreasureBase().getValue(param1);
         if(_loc3_.Quality != 6)
         {
            return _loc2_;
         }
         var _loc4_:SoulTreasureGodXmlData = SoulModel.getInstance().getSoulTreasureGod().getValue(_loc3_.Position);
         _loc2_ += "<p class=\"left\"><font color=\"#FFCC00\">";
         _loc2_ += "\n附加技能:" + _loc4_.Name + "\n";
         _loc2_ += _loc4_.Disc;
         return _loc2_ + "</font></p>";
      }
      
      public static function getFontColor(param1:uint) : String
      {
         switch(param1)
         {
            case 0:
            case 1:
               return "<font color=\"#FFFFFF\">";
            case 2:
               return "<font color=\"#00FF00\">";
            case 3:
               return "<font color=\"#00AAFF\">";
            case 4:
               return "<font color=\"#CC00FF\">";
            case 5:
               return "<font color=\"#FFCC00\">";
            default:
               return "<font color=\"#FFFFFF\">";
         }
      }
      
      public static function levelLimitToString(param1:uint) : String
      {
         if(PlayerModel.me != null)
         {
            if(PlayerModel.me.level >= param1)
            {
               return "<p><font color=\'#FFFFFF\'>" + param1 + "</font></p>";
            }
         }
         return "<p><font color=\'#FF0000\'>" + param1 + "</font></p>";
      }
      
      public static function setSkillType(param1:SkillData) : String
      {
         return getSkillHTML(param1);
      }
      
      private static function getSkillHTML(param1:SkillData) : String
      {
         return param1.tips + "<br/>";
      }
      
      public static function setMedalType(param1:MedalItemData) : String
      {
         return getMedalHTML(param1);
      }
      
      private static function getMedalHTML(param1:MedalItemData) : String
      {
         var _loc2_:String = null;
         _loc2_ = "<font color=\"#fff000\" size=\'15\'>LV" + param1.level.toString() + "   " + param1.name + "</font><br/><br/>";
         _loc2_ = _loc2_ + "<font color=\"#FDD017\">" + param1.desc + "</font><br/><br/>";
         _loc2_ = _loc2_ + "当前荣誉值： " + param1.nowPoint.toString() + "<br/><br/>";
         if(param1.nexPoint >= 0)
         {
            _loc2_ = _loc2_ + "再获得<font color=\"#00ff30\">" + param1.nexPoint.toString() + "</font>荣誉值， 勋章成长到下一级<br/>";
         }
         else
         {
            _loc2_ += "勋章已成长到最高等级<br/>";
         }
         return _loc2_ + "<br/>";
      }
      
      public static function setBuffType(param1:BuffData) : String
      {
         return getBuffHTML(param1);
      }
      
      public static function getBuffHTML(param1:BuffData) : String
      {
         var _loc2_:String = "<html><body >";
         _loc2_ += nameQuality(param1.name,5);
         return _loc2_ + "</body></html>";
      }
      
      public static function setWeaponGhostType(param1:WeaponGhostData) : String
      {
         var _loc8_:String = null;
         var _loc2_:String = param1.weaponOwerName;
         if(_loc2_ == null || _loc2_ == "")
         {
            _loc2_ = "通用";
         }
         var _loc3_:String = "<html><body>";
         _loc3_ += "<p><b><font size=\'14\'>" + getFontColor(param1.quality) + param1.name + "</font>&nbsp;&nbsp;Lv" + param1.level + "</font></b></p>";
         _loc3_ += "<p></p>";
         _loc3_ += "<p><font color=\'#ffff00\'>穿戴类型：</font>" + (param1.attr == 1 ? "攻击" : "防御") + "</p>";
         _loc3_ += "<p><font color=\'#ffff00\'>专属武魂：</font>" + _loc2_ + "</p>";
         _loc3_ += "<p></p>";
         var _loc4_:String = param1.describe;
         var _loc5_:int = int(param1.level);
         _loc4_ = _loc4_.replace("$PARAM$",_loc5_);
         var _loc6_:int = int(param1.describeBase.length);
         var _loc7_:String = "";
         var _loc9_:int = 0;
         while(_loc9_ < _loc6_)
         {
            _loc7_ = (Number(param1.describeBase[_loc9_]) + _loc5_ * Number(param1.describeParam[_loc9_])).toFixed(2);
            _loc8_ = "$PARAM" + (_loc9_ + 1) + "$";
            _loc4_ = _loc4_.replace(_loc8_,_loc7_);
            _loc9_++;
         }
         _loc3_ += "<p>" + _loc4_ + "</p>";
         return _loc3_ + "</body></html>";
      }
      
      private static function getStarBiValue(param1:PropFitData, param2:uint) : String
      {
         if(param1.bloodThirst == 0)
         {
            return "";
         }
         if(param2 == 0)
         {
            return "";
         }
         switch(param1.bloodThirst)
         {
            case 1:
               return "<b>" + "<font color=\"#00ff30\">+" + getStarEffectValue(1,param2) + "</font>" + "</b>";
            case 2:
               return "<b>" + "<font color=\"#00ff30\">+" + getStarEffectValue(2,param2) + "</font>" + "</b>";
            case 3:
               return "<b>" + "<font color=\"#00ff30\">+" + getStarEffectValue(3,param2) + "</font>" + "</b>";
            case 4:
               return "<b>" + "<font color=\"#00ff30\">+" + getStarEffectValue(4,param2) + "</font>" + "</b>";
            case 5:
               return "<b>" + "<font color=\"#00ff30\">+" + getStarEffectValue(5,param2) + "</font>" + "</b>";
            case 6:
               return "<b>" + "<font color=\"#0a2ff\">+" + getStarEffectValue(6,param2) + "</font>" + "</b>";
            case 7:
               return "<b>" + "<font color=\"#0a2ff\">+" + getStarEffectValue(7,param2) + "</font>" + "</b>";
            case 8:
               return "<b>" + "<font color=\"#0a2ff\">+" + getStarEffectValue(8,param2) + "</font>" + "</b>";
            case 9:
               return "<b>" + "<font color=\"#0a2ff\">+" + getStarEffectValue(9,param2) + "</font>" + "</b>";
            case 10:
               return "<b>" + "<font color=\"#0a2ff\">+" + getStarEffectValue(10,param2) + "</font>" + "</b>";
            case 11:
               return "<b>" + "<font color=\"#ff01f0\">+" + getStarEffectValue(11,param2) + "</font>" + "</b>";
            case 12:
               return "<b>" + "<font color=\"#ff01f0\">+" + getStarEffectValue(12,param2) + "</font>" + "</b>";
            case 13:
               return "<b>" + "<font color=\"#ff01f0\">+" + getStarEffectValue(13,param2) + "</font>" + "</b>";
            case 14:
               return "<b>" + "<font color=\"#ff01f0\">+" + getStarEffectValue(14,param2) + "</font>" + "</b>";
            case 15:
               return "<b>" + "<font color=\"#ff01f0\">+" + getStarEffectValue(15,param2) + "</font>" + "</b>";
            case 16:
               return "<b>" + "<font color=\"#ff7e05\">+" + getStarEffectValue(16,param2) + "</font>" + "</b>";
            default:
               return "";
         }
      }
      
      private static function getStarEffectValue(param1:int, param2:int) : int
      {
         var _loc3_:int = getStarEffectRate(param1) * 0.01 * param2;
         if(_loc3_ < param1)
         {
            _loc3_ = param1;
         }
         return _loc3_;
      }
      
      private static function getStarEffectRate(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1 <= 5)
         {
            return 4 * param1;
         }
         if(param1 <= 10)
         {
            return (param1 - 3) * 10;
         }
         if(param1 <= 15)
         {
            return (param1 - 2) * 10;
         }
         if(param1 == 16)
         {
            return (param1 - 1) * 10;
         }
         return 0;
      }
      
      private static function StarLve(param1:PropFitData) : String
      {
         var _loc3_:int = 0;
         if(param1.star == 0)
         {
            return "";
         }
         var _loc2_:String = "<p> <font color=\"#FDD017\"> ";
         _loc3_ = 0;
         while(_loc3_ < param1.star && _loc3_ < 8)
         {
            _loc2_ += "☆";
            _loc3_++;
         }
         _loc2_ += "</font> </p>";
         if(param1.star > 8)
         {
            _loc2_ += "<p> <font color=\"#FDD017\"> ";
         }
         _loc3_ = 8;
         while(_loc3_ < param1.star)
         {
            _loc2_ += "☆";
            _loc3_++;
         }
         if(param1.star > 8)
         {
            _loc2_ += "</font> </p>";
         }
         return _loc2_;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
