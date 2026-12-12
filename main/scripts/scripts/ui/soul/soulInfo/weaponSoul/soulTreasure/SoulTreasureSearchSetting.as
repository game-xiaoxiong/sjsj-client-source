package ui.soul.soulInfo.weaponSoul.soulTreasure
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   
   public class SoulTreasureSearchSetting extends F_displayPlugin
   {
      
      private static const QUALITY_BEGIN:int = 2;
      
      private static const QUALITY_END:int = 4;
      
      private var m_mcMainView:MovieClip;
      
      private var m_vecQuality:Vector.<F_button>;
      
      public function SoulTreasureSearchSetting(param1:MovieClip)
      {
         super(param1);
         m_mcMainView = param1;
         InitUI();
         registerEvent();
      }
      
      private function InitUI() : void
      {
         var _loc1_:F_button = null;
         var _loc2_:int = 0;
         m_vecQuality = new Vector.<F_button>();
         _loc2_ = 2;
         while(_loc2_ <= 4)
         {
            _loc1_ = new F_button(m_mcMainView["fla_btnQuality" + _loc2_]);
            _loc1_.index = _loc2_;
            m_vecQuality.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function registerEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 2;
         while(_loc1_ <= 4)
         {
            m_vecQuality[_loc1_ - 2].addEventListener("click",OnBtnQualityClicked);
            _loc1_++;
         }
      }
      
      public function Update() : void
      {
         for each(var _loc2_:F_button in m_vecQuality)
         {
            _loc2_.selected = false;
         }
         var _loc1_:int = SoulTreasureControl.getInstance.usefulQuality;
         if(_loc1_ <= 2)
         {
            _loc1_ = 2;
         }
         if(_loc1_ > 4)
         {
            Send.setSoulTreasureUseful(1,4);
            m_vecQuality[4 - 2].selected = true;
         }
         else
         {
            m_vecQuality[_loc1_ - 2].selected = true;
         }
      }
      
      private function OnBtnQualityClicked(param1:MouseEvent) : void
      {
         var _loc3_:F_button = param1.target as F_button;
         var _loc2_:int = int(_loc3_.index);
         if(_loc2_ < 2 || _loc2_ > 4 || _loc2_ == SoulTreasureControl.getInstance.usefulQuality)
         {
            return;
         }
         Send.setSoulTreasureUseful(1,_loc2_);
      }
   }
}

