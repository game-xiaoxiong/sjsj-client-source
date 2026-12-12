package func.chuochuowo.changeAbility
{
   import control.load.ResetBitmap;
   import data.soul.AbilityData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.filters.GlowFilter;
   import ui.soul.soulForce.ElementIcon;
   import ui.soul.soulInfo.SoulShopControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   import utils.TextFieldUtil;
   
   public class SoulAbilityIcon extends F_displayPlugin
   {
      
      private static var g_glowFilter:Array = [new GlowFilter(16737792,1,10,10,2,1)];
      
      private static const ABILITY_NAME_ARR:Array = ["","气血","攻击","防御","命中","闪避","暴击","坚韧","内力"];
      
      private var m_slot:MovieClip;
      
      private var m_iconHolder:MovieClip;
      
      private var m_elementIcon:ResetBitmap;
      
      private var m_tips:F_itemTip;
      
      private var m_btnBg:F_button;
      
      private var m_elementIndex:int;
      
      private var m_currentSlotId:int;
      
      private var m_index:int;
      
      public function SoulAbilityIcon(param1:MovieClip, param2:int = 0)
      {
         super(param1);
         m_slot = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_iconHolder = m_slot["fla_mcIconHolder"];
         m_btnBg = new F_button(m_slot["fla_btnBg"] as SimpleButton);
         m_tips = new F_itemTip(m_slot);
         m_tips.tipContent = "";
         m_elementIcon = new ResetBitmap();
         m_iconHolder.addChild(m_elementIcon);
         m_iconHolder.mouseChildren = false;
         m_iconHolder.mouseEnabled = false;
      }
      
      public function set elementIndex(param1:int) : void
      {
         m_elementIndex = param1;
         m_elementIcon.getBitmapDataByStr(SoulAbilityExtend.getInstance().getDataByIndex(m_elementIndex).iconName);
         m_tips.tipContent = getTips(param1);
         if(param1 > 7)
         {
            m_slot.filters = g_glowFilter;
            m_iconHolder.filters = g_glowFilter;
         }
         else
         {
            m_slot.filters = [];
            m_iconHolder.filters = [];
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_btnBg.selected = param1;
      }
      
      public function set buttonEnabled(param1:Boolean) : void
      {
         (m_btnBg.getSelf() as SimpleButton).mouseEnabled = param1;
      }
      
      public function set currentSlotID(param1:int) : void
      {
         m_currentSlotId = param1;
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
      
      private function getTips(param1:int) : String
      {
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc15_:String = SoulAbilityExtend.getInstance().getDataByIndex(param1).abilityName;
         var _loc7_:SoulSlotData = SoulModel.getInstance().getSoul(m_currentSlotId);
         if(_loc7_)
         {
            _loc11_ = int(_loc7_.ball.getExtendAbilityLevel());
            _loc2_ = int(_loc7_.ball.m_soulImproveQuality);
            if(_loc11_ > 0)
            {
               _loc15_ = this.updateSoulPowerQuality(_loc15_,_loc11_,_loc2_) + "\n";
            }
            else if(m_elementIndex == 0)
            {
               _loc15_ = "未解放\n";
               return _loc15_ + "提升武魂等级有机会解放魂力";
            }
            if(_loc11_ == 1)
            {
               _loc15_ += "\n" + TextFieldUtil.getHtmlFont("提升武魂等级有机会二段解放","66CC00") + "\n\n";
            }
            else
            {
               _loc15_ += "\n" + TextFieldUtil.getHtmlFont("使用魂力结晶可以提升魂力的等级","66CC00") + "\n\n";
            }
            if(_loc11_ < 1)
            {
               _loc11_ = 1;
            }
            var _loc16_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(param1);
            var _loc14_:Array = _loc16_.abilitys[_loc11_ - 1];
            var _loc3_:Array = _loc16_.abilitys[_loc11_];
            var _loc4_:String = "附加属性\n";
            var _loc8_:Number = Number(SoulShopControl.getInstance().getImproveQualityRate(_loc2_));
            _loc5_ = 0;
            while(_loc5_ < _loc14_.length)
            {
               _loc13_ = int(_loc14_[_loc5_]);
               _loc6_ = Number(_loc14_[_loc5_]);
               _loc9_ = _loc6_ + _loc6_ * _loc8_;
               if(_loc13_ > 0)
               {
                  _loc4_ += getAttrName(_loc5_) + ":" + int(_loc9_) + "\n";
               }
               _loc5_++;
            }
            if(_loc8_ > 0)
            {
               _loc4_ += "\n" + TextFieldUtil.getHtmlFont("品质加成:+" + _loc8_ * 100 + "%",ElementIcon.FONT_COLOR[_loc2_ - 1]) + "\n";
            }
            _loc15_ = _loc15_ + _loc4_ + "\n";
            if(_loc3_)
            {
               _loc4_ = "下一级附加属性：\n";
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc13_ = int(_loc3_[_loc5_]);
                  _loc12_ = Number(_loc3_[_loc5_]);
                  _loc10_ = _loc12_ + _loc12_ * _loc8_;
                  if(_loc13_ > 0)
                  {
                     _loc4_ += getAttrName(_loc5_) + ":" + int(_loc10_) + "\n";
                  }
                  _loc5_++;
               }
            }
            else
            {
               _loc4_ = "满级";
            }
            return _loc15_ + TextFieldUtil.getHtmlFont(_loc4_,"FF0000");
         }
         return "魂力解放--" + _loc15_;
      }
      
      private function getAttrName(param1:int) : String
      {
         return ABILITY_NAME_ARR[param1];
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function get elementIndex() : int
      {
         return m_elementIndex;
      }
   }
}

