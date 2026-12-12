package ui.soul.soulForce
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import data.propData.PropBaseData;
   import data.soul.AbilityData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.Sprite;
   import ui.soul.soulInfo.SoulShopControl;
   import uiComponent.tip.F_itemTip;
   import utils.TextFieldUtil;
   
   public class ElementIcon extends Sprite
   {
      
      public static var FONT_COLOR:Array = ["FFFFFF","FFFFFF","00FF00","29C5FF","9900FF","FF6600"];
      
      private var m_tips:F_itemTip;
      
      private var m_data:PropBaseData;
      
      private var m_icon:ResetBitmap;
      
      private var m_soulSlot:int;
      
      private var m_soulSlotData:SoulSlotData;
      
      private var m_currentPos:int;
      
      public function ElementIcon()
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
      
      private function updateSoulPowerQuality(param1:String, param2:int, param3:int) : String
      {
         var _loc5_:* = null;
         var _loc4_:String = "#FFFFFF";
         switch(param3 - 1)
         {
            case 0:
            case 1:
               _loc4_ = "#FFFFFF";
               break;
            case 2:
               _loc4_ = "#00FF00";
               break;
            case 3:
               _loc4_ = "#29C5FF";
               break;
            case 4:
               _loc4_ = "#9900FF";
               break;
            case 5:
               _loc4_ = "#FF6600";
         }
         return "<font color=\'" + _loc4_ + "\'>魂力解放--" + param1 + "Lv" + param2 + "</font>";
      }
      
      public function update(param1:PropBaseData, param2:int = 1) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         if(!param1)
         {
            this.visible = false;
            return;
         }
         this.visible = true;
         m_currentPos = param2;
         if(m_currentPos == 1)
         {
            _loc4_ = int(param1.getExtendAbilityIndexFirst());
         }
         if(m_currentPos == 2)
         {
            _loc4_ = int(param1.getExtendAbilityIndexSecond());
         }
         if(m_currentPos == 3)
         {
            _loc4_ = int(param1.getExtendAbilityIndex());
         }
         m_icon.getBitmapDataByStr(SoulAbilityExtend.getInstance().getDataByIndex(_loc4_).iconName);
         var _loc6_:String = SoulAbilityExtend.getInstance().getDataByIndex(_loc4_).abilityName;
         m_soulSlot = RollAbilityControl.g_currentSlotID;
         m_soulSlotData = SoulModel.getInstance().getSoul(m_soulSlot);
         if(_loc4_ > 0)
         {
            _loc5_ = int(param1.getExtendAbilityLevel());
            _loc3_ = int(param1.m_soulImproveQuality);
            _loc6_ = this.updateSoulPowerQuality(_loc6_,_loc5_,_loc3_);
         }
         m_tips.tipContent = getTips(param1);
      }
      
      public function get tipContent() : String
      {
         return m_tips.tipContent;
      }
      
      private function getTips(param1:PropBaseData) : String
      {
         var _loc5_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc13_:int = 0;
         var _loc9_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc3_:Array = null;
         if(m_currentPos == 1)
         {
            _loc5_ = int(param1.getExtendAbilityIndexFirst());
         }
         if(m_currentPos == 2)
         {
            _loc5_ = int(param1.getExtendAbilityIndexSecond());
         }
         if(m_currentPos == 3)
         {
            _loc5_ = int(param1.getExtendAbilityIndex());
         }
         var _loc15_:String = SoulAbilityExtend.getInstance().getDataByIndex(_loc5_).abilityName;
         if(_loc5_ > 0)
         {
            _loc11_ = int(param1.getExtendAbilityLevel());
            _loc2_ = int(param1.m_soulImproveQuality);
            _loc15_ = this.updateSoulPowerQuality(_loc15_,_loc11_,_loc2_) + "\n";
            if(_loc11_ == 1)
            {
               _loc15_ += "\n" + TextFieldUtil.getHtmlFont("提升武魂达60级有机会二段魂力解放","66CC00") + "\n\n";
            }
            else
            {
               _loc15_ += "\n" + TextFieldUtil.getHtmlFont("使用魂力结晶或魂力魔晶可以提升魂力的等级","66CC00") + "\n\n";
               _loc15_ = _loc15_ + (TextFieldUtil.getHtmlFont("使用品质灵丹、品质金丹和高级洗魂珠可以提升魂力的品质","66CC00") + "\n\n");
            }
            var _loc16_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(_loc5_);
            var _loc14_:Array = _loc16_.abilitys[_loc11_ - 1];
            var _loc4_:String = "附加属性\n";
            var _loc8_:Number = Number(SoulShopControl.getInstance().getImproveQualityRate(_loc2_));
            _loc6_ = 0;
            while(_loc6_ < _loc14_.length)
            {
               _loc13_ = int(_loc14_[_loc6_]);
               _loc7_ = Number(_loc14_[_loc6_]);
               _loc9_ = _loc7_ + _loc7_ * _loc8_;
               if(_loc13_ > 0)
               {
                  _loc4_ += getAttrName(_loc6_) + ":" + int(_loc9_) + "\n";
               }
               _loc6_++;
            }
            if(_loc8_ > 0)
            {
               _loc4_ += "\n" + TextFieldUtil.getHtmlFont("品质加成:+" + _loc8_ * 100 + "%",FONT_COLOR[_loc2_ - 1]) + "\n";
            }
            _loc15_ = _loc15_ + _loc4_ + "\n";
            _loc4_ = "下一级附加属性：\n";
            if(_loc11_ <= 9)
            {
               _loc3_ = _loc16_.abilitys[_loc11_];
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc13_ = int(_loc3_[_loc6_]);
                  _loc12_ = Number(_loc3_[_loc6_]);
                  _loc10_ = _loc12_ + _loc12_ * _loc8_;
                  if(_loc13_ > 0)
                  {
                     _loc4_ += getAttrName(_loc6_) + ":" + int(_loc10_) + "\n";
                  }
                  _loc6_++;
               }
            }
            else
            {
               _loc4_ = "满级";
            }
            return _loc15_ + TextFieldUtil.getHtmlFont(_loc4_,"FF0000");
         }
         if(m_currentPos == 1)
         {
            _loc15_ = "未解放\n\n";
            _loc15_ = _loc15_ + TextFieldUtil.getHtmlFont("提升武魂等级到30级有机会遇到水镜先生进行魂力解放","66CC00");
         }
         else if(m_currentPos == 2)
         {
            _loc15_ = "未开启\n\n";
            _loc15_ = _loc15_ + TextFieldUtil.getHtmlFont("使用魂力神石即可进行魂力解放","66CC00");
         }
         return _loc15_;
      }
      
      private function getAttrName(param1:int) : String
      {
         var _loc2_:Array = constCFG.SoulAttrName;
         return _loc2_[param1];
      }
      
      public function clear() : void
      {
         m_icon.getBitmapDataByStr("empty");
         m_tips.tipContent = "";
         m_data = null;
      }
   }
}

