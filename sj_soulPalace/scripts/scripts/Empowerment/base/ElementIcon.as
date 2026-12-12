package Empowerment.base
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import data.propData.PropBaseData;
   import data.soul.AbilityData;
   import data.soul.SoulAbilityExtend;
   import flash.display.Sprite;
   import uiComponent.tip.F_itemTip;
   import utils.TextFieldUtil;
   
   public class ElementIcon extends Sprite
   {
      
      private var m_tips:F_itemTip;
      
      private var m_data:PropBaseData;
      
      private var m_icon:ResetBitmap;
      
      public function ElementIcon()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.m_icon = new ResetBitmap();
         this.m_tips = new F_itemTip(this);
         addChild(this.m_icon);
      }
      
      private function updateSoulPowerQuality(param1:String, param2:int, param3:int) : String
      {
         var _loc4_:String = null;
         var _loc5_:String = "#FFFFFF";
         switch(param3)
         {
            case 1:
            case 2:
               _loc5_ = "#FFFFFF";
               break;
            case 3:
               _loc5_ = "#00FF00";
               break;
            case 4:
               _loc5_ = "#29C5FF";
               break;
            case 5:
               _loc5_ = "#9900FF";
               break;
            case 6:
               _loc5_ = "#FF6600";
         }
         return "<font color=\'" + _loc5_ + "\'>魂力解放--" + param1 + "Lv" + param2 + "</font>";
      }
      
      public function update(param1:PropBaseData) : void
      {
         var _loc4_:int = 0;
         if(!param1)
         {
            return;
         }
         var _loc2_:int = int(param1.getExtendAbilityIndex());
         this.m_icon.getBitmapDataByStr(SoulAbilityExtend.getInstance().getDataByIndex(_loc2_).iconName);
         var _loc3_:String = SoulAbilityExtend.getInstance().getDataByIndex(_loc2_).abilityName;
         var _loc5_:int = int(param1.m_soulImproveQuality);
         if(_loc2_ > 0)
         {
            _loc4_ = int(param1.getExtendAbilityLevel());
            _loc3_ = this.updateSoulPowerQuality(_loc3_,_loc4_,_loc5_);
         }
         this.m_tips.tipContent = this.getTips(param1);
      }
      
      private function getTips(param1:PropBaseData) : String
      {
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:Array = null;
         var _loc2_:int = int(param1.getExtendAbilityIndex());
         var _loc3_:String = SoulAbilityExtend.getInstance().getDataByIndex(_loc2_).abilityName;
         var _loc5_:int = int(param1.m_soulImproveQuality);
         if(_loc2_ > 0)
         {
            _loc4_ = int(param1.getExtendAbilityLevel());
            _loc3_ = this.updateSoulPowerQuality(_loc3_,_loc4_,_loc5_) + "\n";
            if(_loc4_ == 1)
            {
               _loc3_ += "\n" + TextFieldUtil.getHtmlFont("提升武魂达60级有机会二段魂力解放","66CC00") + "\n\n";
            }
            else
            {
               _loc3_ += "\n" + TextFieldUtil.getHtmlFont("使用魂力结晶可以提升魂力的等级","66CC00") + "\n\n";
            }
            var _loc6_:AbilityData = SoulAbilityExtend.getInstance().getDataByIndex(_loc2_);
            var _loc7_:Array = _loc6_.abilitys[_loc4_ - 1];
            var _loc10_:String = "附加属性" + "\n";
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc9_ = int(_loc7_[_loc8_]);
               if(_loc9_ > 0)
               {
                  _loc10_ += this.getAttrName(_loc8_) + ":" + _loc9_.toString() + "\n";
               }
               _loc8_++;
            }
            _loc3_ = _loc3_ + _loc10_ + "\n";
            _loc10_ = "下一级附加属性：" + "\n";
            if(_loc4_ < 9)
            {
               _loc11_ = _loc6_.abilitys[_loc4_];
               _loc8_ = 0;
               while(_loc8_ < _loc11_.length)
               {
                  _loc9_ = int(_loc11_[_loc8_]);
                  if(_loc9_ > 0)
                  {
                     _loc10_ += this.getAttrName(_loc8_) + ":" + _loc9_.toString() + "\n";
                  }
                  _loc8_++;
               }
            }
            else
            {
               _loc10_ = "满级";
            }
            return _loc3_ + TextFieldUtil.getHtmlFont(_loc10_,TextFieldUtil.ColorString_Red);
         }
         _loc3_ = "未解放" + "\n\n";
         return _loc3_ + TextFieldUtil.getHtmlFont("提升武魂等级到30级有机会遇到水镜先生进行魂力解放","66CC00");
      }
      
      private function getAttrName(param1:int) : String
      {
         var _loc2_:Array = constCFG.SoulAttrName;
         return _loc2_[param1];
      }
      
      public function clear() : void
      {
         this.m_icon.getBitmapDataByStr("empty");
         this.m_tips.tipContent = "";
         this.m_data = null;
      }
   }
}

