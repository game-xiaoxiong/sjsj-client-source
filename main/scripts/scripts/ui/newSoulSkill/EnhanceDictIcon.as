package ui.newSoulSkill
{
   import control.load.ResetBitmap;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import flash.display.Sprite;
   import flash.events.Event;
   import uiComponent.tip.F_itemTip;
   import utils.TextFieldUtil;
   
   public class EnhanceDictIcon extends Sprite
   {
      
      public static var FONT_COLOR:Array = ["FFFFFF","FFFFFF","00FF00","29C5FF","9900FF","FF6600"];
      
      private static const KEY_SLOT:Array = ["U","I","O"];
      
      private var m_tips:F_itemTip;
      
      private var m_data:PropBaseData;
      
      private var m_icon:ResetBitmap;
      
      private var m_soulSlot:int;
      
      private var m_soulSlotData:SoulSlotData;
      
      private var m_fromType:int;
      
      private var m_buffIdList:Array = [];
      
      private var m_keySlot:Array = [];
      
      private var m_tipWidth:int = 150;
      
      private var m_slot:int = 1;
      
      private var m_Width:int;
      
      public function EnhanceDictIcon()
      {
         super();
         initUI();
      }
      
      private function initUI() : void
      {
         m_icon = new ResetBitmap();
         m_tips = new F_itemTip(this);
         addChild(m_icon);
      }
      
      public function set tipWidth(param1:int) : void
      {
         this.m_tipWidth = param1;
      }
      
      public function get tipWidth() : int
      {
         return m_tipWidth;
      }
      
      public function set Slot(param1:int) : void
      {
         this.m_slot = param1;
      }
      
      public function get Slot() : int
      {
         return m_slot;
      }
      
      private function avatarComplete(param1:Event) : void
      {
         m_icon.setScale(m_Width,m_Width);
      }
      
      public function addAllListener() : void
      {
         m_icon.addEventListener("IconComplete",avatarComplete);
      }
      
      public function removeAddAllListener() : void
      {
         m_icon.removeEventListener("IconComplete",avatarComplete);
      }
      
      private function updateSoulSkillEnhanceQuality(param1:String, param2:int, param3:int, param4:*) : String
      {
         var _loc8_:String = null;
         var _loc10_:String = null;
         var _loc11_:String = "";
         var _loc9_:String = "";
         var _loc6_:String = "无";
         var _loc12_:String = "";
         var _loc13_:String = "#FFFFFF";
         switch(param3)
         {
            case 0:
               _loc13_ = "#FFFFFF";
               _loc6_ = "无";
               break;
            case 1:
               _loc13_ = "#FFFFFF";
               _loc6_ = "普通";
               break;
            case 2:
               _loc13_ = "#00FF00";
               _loc6_ = "精琢";
               break;
            case 3:
               _loc13_ = "#29C5FF";
               _loc6_ = "无暇";
               break;
            case 4:
               _loc13_ = "#9900FF";
               _loc6_ = "绝伦";
               break;
            case 5:
               _loc13_ = "#FF6600";
               _loc6_ = "完美";
               _loc11_ = "1星";
               break;
            case 6:
               _loc13_ = "#FF6600";
               _loc6_ = "完美";
               _loc11_ = "2星";
               break;
            case 7:
               _loc13_ = "#FF6600";
               _loc6_ = "完美";
               _loc11_ = "3星";
         }
         if(m_fromType == 1 || m_fromType == 5 && param4 == 0)
         {
            _loc10_ = SoulSkillControl.getInstance().getAllAtterDesc(param2,param3);
            _loc10_ = TextFieldUtil.getHtmlFont(_loc10_,"00FF00");
            _loc8_ = "<font color=\'" + _loc13_ + "\'>" + param1 + _loc9_ + "</font>" + "\n\n类型:" + this.updateCiTiaoType(param2) + "\n品质:" + _loc6_ + _loc11_ + "\n\n随机属性\n" + _loc10_;
         }
         else if(m_fromType == 6)
         {
            _loc10_ = SoulSkillControl.getInstance().getAtterDesc(param3,param4);
            _loc10_ = TextFieldUtil.getHtmlFont(_loc10_,"00FF00");
            _loc8_ = "<font color=\'" + _loc13_ + "\'>" + param1 + _loc9_ + "</font>" + "\n\n类型:" + this.updateCiTiaoType(param2) + "\n品质:" + _loc6_ + _loc11_ + "\n";
         }
         else
         {
            _loc10_ = SoulSkillControl.getInstance().getAtterDesc(param3,param4);
            _loc10_ = TextFieldUtil.getHtmlFont(_loc10_,"00FF00");
            _loc8_ = "<font color=\'" + _loc13_ + "\'>" + param1 + _loc9_ + "</font>" + "\n\n类型:" + this.updateCiTiaoType(param2) + "\n品质:" + _loc6_ + _loc11_ + "\n\n" + _loc10_;
            "\n";
         }
         var _loc7_:String = "";
         var _loc5_:int = this.updateAttrResultDesc(param3);
         if(_loc5_ != 0)
         {
         }
         if(m_fromType != 1)
         {
            _loc12_ = "\n" + _loc7_ + SoulSkillControl.getInstance().getBuffDescByBuffId(_loc5_) + "\n";
         }
         else
         {
            _loc12_ = SoulSkillControl.getInstance().getBuffDescByBuffId(_loc5_) + "\n";
         }
         return _loc8_ + _loc12_;
      }
      
      public function setCurrentData(param1:Array, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:String = null;
         if(param1[0] != 0)
         {
            _loc5_ = int(param1[0]);
            _loc3_ = int(param1[1]);
            _loc4_ = int(param1[2]);
            _loc6_ = SoulSkillControl.getInstance().getCiTiaoById(_loc5_);
            m_buffIdList = SoulSkillControl.getInstance().getBuffIdList(_loc5_);
            _loc6_ = this.updateSoulSkillEnhanceQuality(_loc6_,_loc5_,_loc3_,_loc4_);
            SoulSkillControl.getInstance().currentDesc = "\n当前使用的词条:\n" + _loc6_;
         }
         else
         {
            SoulSkillControl.getInstance().currentDesc = "";
         }
      }
      
      public function update(param1:Array, param2:int) : void
      {
         if(param1.length == 0)
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         this.m_fromType = param2;
         var _loc5_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc4_:int = int(param1[2]);
         this.m_Width = this.updateIconWidth();
         this.updateIconTipWidth(_loc3_,_loc5_);
         m_icon.setScale(m_Width,m_Width);
         if(param1 !== null)
         {
            this.addAllListener();
         }
         else
         {
            this.removeAddAllListener();
         }
         var _loc6_:int = _loc3_;
         if(_loc3_ >= 5)
         {
            _loc6_ = 5;
         }
         m_icon.getBitmapDataByStr("icon_lingliangbig_" + _loc6_ + "_" + _loc5_);
         var _loc7_:String = SoulSkillControl.getInstance().getCiTiaoById(_loc5_);
         _loc7_ = this.updateSoulSkillEnhanceQuality(_loc7_,_loc5_,_loc3_,_loc4_);
         m_buffIdList = SoulSkillControl.getInstance().getBuffIdList(_loc5_);
         m_keySlot = SoulSkillControl.getInstance().getKeySolt(_loc5_);
         m_tips.tipWidth = this.m_tipWidth;
         m_tips.tipContent = getTips(param1);
      }
      
      public function get tipContent() : String
      {
         return m_tips.tipContent;
      }
      
      private function getTips(param1:Array) : String
      {
         var _loc5_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc4_:int = int(param1[2]);
         var _loc7_:String = SoulSkillControl.getInstance().getCiTiaoById(_loc5_);
         _loc7_ = this.updateSoulSkillEnhanceQuality(_loc7_,_loc5_,_loc3_,_loc4_);
         m_buffIdList = SoulSkillControl.getInstance().getBuffIdList(_loc5_);
         m_keySlot = SoulSkillControl.getInstance().getKeySolt(_loc5_);
         var _loc6_:int = _loc3_ + 1;
         var _loc8_:String = "";
         var _loc2_:String = SoulSkillControl.getInstance().currentDesc;
         if(_loc3_ < 5)
         {
            if(m_fromType == 2 || m_fromType == 5)
            {
               _loc8_ = _loc2_;
            }
            else
            {
               _loc8_ = "\n下一品质:" + this.updateSoulSkillNextEnhanceQuality(_loc5_,_loc6_,_loc4_);
            }
         }
         else if(_loc3_ < 7)
         {
            if(m_fromType == 1)
            {
               _loc8_ = "\n下一品质:" + this.updateSoulSkillNextEnhanceQuality(_loc5_,_loc6_,_loc4_) + "\n下一品质:" + this.updateSoulSkillNextEnhanceQuality(_loc5_,_loc6_ + 1,_loc4_);
            }
            else if(m_fromType == 2 || m_fromType == 5)
            {
               _loc8_ = _loc2_;
            }
            else if(m_fromType == 3 || m_fromType == 4)
            {
               _loc8_ = "\n下一品质:" + this.updateSoulSkillNextEnhanceQuality(_loc5_,_loc6_,_loc4_);
            }
         }
         else if(m_fromType == 2 || m_fromType == 5)
         {
            _loc8_ = _loc2_;
         }
         else if(m_fromType == 6)
         {
            _loc8_ = "";
         }
         else
         {
            _loc8_ = "\n已达到最高品质";
            _loc8_ = TextFieldUtil.getHtmlFont(_loc8_,"FF0000");
         }
         return _loc7_ + _loc8_;
      }
      
      private function updateSoulSkillNextEnhanceQuality(param1:int, param2:int, param3:*) : String
      {
         var _loc12_:String = null;
         var _loc5_:String = null;
         var _loc7_:String = "";
         var _loc4_:String = "";
         var _loc8_:String = "无";
         var _loc10_:String = "";
         var _loc11_:String = "#FFFFFF";
         switch(param2)
         {
            case 0:
               _loc11_ = "#FFFFFF";
               _loc8_ = "无";
               break;
            case 1:
               _loc11_ = "#FFFFFF";
               _loc8_ = "普通";
               break;
            case 2:
               _loc11_ = "#00FF00";
               _loc8_ = "精琢";
               break;
            case 3:
               _loc11_ = "#29C5FF";
               _loc8_ = "无暇";
               break;
            case 4:
               _loc11_ = "#9900FF";
               _loc8_ = "绝伦";
               break;
            case 5:
               _loc11_ = "#FF6600";
               _loc8_ = "完美";
               _loc7_ = "1星";
               break;
            case 6:
               _loc11_ = "#FF6600";
               _loc8_ = "完美";
               _loc7_ = "2星";
               break;
            case 7:
               _loc11_ = "#FF6600";
               _loc8_ = "完美";
               _loc7_ = "3星";
         }
         _loc5_ = SoulSkillControl.getInstance().getAllAtterDesc(param1,param2);
         _loc5_ = TextFieldUtil.getHtmlFont(_loc5_,"00FF00");
         _loc12_ = _loc8_ + _loc7_ + "\n随机属性:\n" + _loc5_;
         var _loc9_:String = "";
         var _loc6_:int = this.updateAttrResultDesc(param2);
         if(_loc6_ != 0)
         {
         }
         if(m_fromType != 1)
         {
            _loc10_ = _loc9_ + SoulSkillControl.getInstance().getBuffDescByBuffId(_loc6_) + "\n";
         }
         else
         {
            _loc10_ = SoulSkillControl.getInstance().getBuffDescByBuffId(_loc6_) + "\n";
         }
         return _loc12_ + _loc10_;
      }
      
      private function updateAttrResultDesc(param1:int) : int
      {
         if(param1 >= 5)
         {
            return m_buffIdList[3];
         }
         if(param1 == 3)
         {
            return m_buffIdList[1];
         }
         if(param1 == 4)
         {
            return m_buffIdList[2];
         }
         return 0;
      }
      
      private function updateCiTiaoType(param1:int) : String
      {
         var _loc2_:Array = SoulSkillControl.getInstance().getKeySolt(param1);
         var _loc3_:String = "抵御";
         if(_loc2_[0] == 1)
         {
            return "破军";
         }
         return _loc3_;
      }
      
      private function updateKeySlot() : String
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(m_keySlot.length > 0)
         {
            if(m_keySlot[0] == 1)
            {
               return KEY_SLOT[0];
            }
            _loc2_ = 0;
            while(_loc2_ < m_keySlot.length)
            {
               if(m_keySlot[_loc2_] == this.Slot)
               {
                  return KEY_SLOT[this.Slot - 1];
               }
               _loc2_++;
            }
         }
         return KEY_SLOT[_loc1_];
      }
      
      public function updateIconWidth() : int
      {
         var _loc1_:int = 0;
         switch(m_fromType - 1)
         {
            case 0:
               _loc1_ = 70;
               break;
            case 1:
               _loc1_ = 78;
               break;
            case 2:
            case 5:
               _loc1_ = 70;
               break;
            case 3:
            case 4:
               _loc1_ = 100;
         }
         return _loc1_;
      }
      
      private function updateIconTipWidth(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         this.tipWidth = 170 + _loc3_;
         if(param2 == 6)
         {
            this.tipWidth = 220 + _loc3_;
         }
         else if(param2 == 10)
         {
            this.tipWidth = 210 + _loc3_;
         }
         else if(param2 == 8 || param2 == 11 || param2 == 12)
         {
            this.tipWidth = 190 + _loc3_;
         }
      }
      
      public function clear() : void
      {
         m_icon.getBitmapDataByStr("empty");
         m_tips.tipContent = "";
      }
   }
}

