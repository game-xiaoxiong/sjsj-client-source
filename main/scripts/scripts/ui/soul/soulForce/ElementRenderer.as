package ui.soul.soulForce
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import data.soul.AbilityData;
   import data.soul.SoulAbilityExtend;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import ui.soul.soulInfo.SoulShopControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.tip.F_itemTip;
   import utils.TextFieldUtil;
   
   public class ElementRenderer extends F_displayPlugin
   {
      
      private static var g_glowFilter:Array = [new GlowFilter(16737792,1,10,10,2,1)];
      
      private var m_slot:MovieClip;
      
      private var m_sealIcon:MovieClip;
      
      private var m_iconHolder:MovieClip;
      
      private var m_elementIcon:ResetBitmap;
      
      private var m_tips:F_itemTip;
      
      private var m_elementIndex:int;
      
      private var m_isSeal:Boolean;
      
      private var m_mouseEnabled:Boolean;
      
      public function ElementRenderer(param1:MovieClip)
      {
         super(param1);
         m_slot = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_iconHolder = m_slot["fla_mcIconHolder"];
         m_sealIcon = m_slot["fla_mcSealIcon"];
         m_tips = new F_itemTip(m_slot);
         m_elementIcon = new ResetBitmap();
         m_iconHolder.addChild(m_elementIcon);
         m_iconHolder.mouseChildren = false;
         m_iconHolder.mouseEnabled = false;
         m_sealIcon.mouseChildren = false;
         m_sealIcon.mouseEnabled = false;
         m_mouseEnabled = true;
         seal = false;
      }
      
      public function set mouseEnabled(param1:Boolean) : void
      {
         m_mouseEnabled = param1;
      }
      
      public function get mouseEnabled() : Boolean
      {
         return m_mouseEnabled;
      }
      
      public function set seal(param1:Boolean) : void
      {
         if(m_mouseEnabled == false)
         {
            return;
         }
         m_isSeal = param1;
         m_sealIcon.visible = m_isSeal;
      }
      
      public function get seal() : Boolean
      {
         return m_isSeal;
      }
      
      public function set elementIndex(param1:int) : void
      {
         m_elementIndex = param1;
         m_elementIcon.getBitmapDataByStr(SoulAbilityExtend.getInstance().getDataByIndex(param1).iconName);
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
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc14_:String = SoulAbilityExtend.getInstance().getDataByIndex(param1).abilityName;
         var _loc10_:int = int(SoulModel.getInstance().getSoul(RollAbilityControl.g_currentSlotID).ball.getExtendAbilityLevel());
         var _loc2_:int = int(SoulModel.getInstance().getSoul(RollAbilityControl.g_currentSlotID).ball.m_soulImproveQuality);
         if(param1 > 0)
         {
            _loc14_ = this.updateSoulPowerQuality(_loc14_,_loc10_,_loc2_) + "\n";
            if(_loc10_ == 1)
            {
               _loc14_ += "\n" + TextFieldUtil.getHtmlFont("提升武魂等级有机会二段解放","66CC00") + "\n\n";
            }
            else
            {
               _loc14_ += "\n" + TextFieldUtil.getHtmlFont("使用魂力结晶或魂力魔晶可以提升魂力的等级","66CC00") + "\n\n";
               _loc14_ = _loc14_ + (TextFieldUtil.getHtmlFont("使用品质灵丹、品质金丹和高级洗魂珠可以提升魂力的品质","66CC00") + "\n\n");
            }
            var _loc15_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(param1);
            var _loc13_:Array = _loc15_.abilitys[_loc10_ - 1];
            var _loc3_:Array = _loc15_.abilitys[_loc10_];
            if(_loc10_ < 1)
            {
               return "";
            }
            var _loc4_:String = "附加属性\n";
            var _loc7_:Number = Number(SoulShopControl.getInstance().getImproveQualityRate(_loc2_));
            _loc5_ = 0;
            while(_loc5_ < _loc13_.length)
            {
               _loc12_ = int(_loc13_[_loc5_]);
               _loc6_ = Number(_loc13_[_loc5_]);
               _loc8_ = _loc6_ + _loc6_ * _loc7_;
               if(_loc12_ > 0)
               {
                  _loc4_ += getAttrName(_loc5_) + ":" + int(_loc8_) + "\n";
               }
               _loc5_++;
            }
            if(_loc7_ > 0)
            {
               _loc4_ += "\n" + TextFieldUtil.getHtmlFont("品质加成:+" + _loc7_ * 100 + "%",ElementIcon.FONT_COLOR[_loc2_ - 1]) + "\n";
            }
            _loc14_ = _loc14_ + _loc4_ + "\n";
            if(_loc3_)
            {
               _loc4_ = "下一级附加属性：\n";
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc12_ = int(_loc3_[_loc5_]);
                  _loc11_ = Number(_loc3_[_loc5_]);
                  _loc9_ = _loc11_ + _loc11_ * _loc7_;
                  if(_loc12_ > 0)
                  {
                     _loc4_ += getAttrName(_loc5_) + ":" + int(_loc9_) + "\n";
                  }
                  _loc5_++;
               }
            }
            else
            {
               _loc4_ = "满级";
            }
            return _loc14_ + TextFieldUtil.getHtmlFont(_loc4_,"FF0000");
         }
         _loc14_ = "未解放\n";
         return _loc14_ + "提升武魂等级有机会解放魂力";
      }
      
      private function getAttrName(param1:int) : String
      {
         var _loc2_:Array = constCFG.SoulAttrName;
         return _loc2_[param1];
      }
      
      public function get elementIndex() : int
      {
         return m_elementIndex;
      }
   }
}

