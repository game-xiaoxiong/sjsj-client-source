package func.barracks.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.protocal.GodCampSend;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class BarracksGainCoin
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGetCoin:F_button;
      
      public function BarracksGainCoin(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_btnGetCoin = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_btnGetCoin.addEventListener("click",onGainCoin);
         var _loc2_:F_absGrid = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(14023);
         _loc2_.addOrUpdateIcon(_loc1_);
      }
      
      private function onGainCoin(param1:MouseEvent) : void
      {
         GodCampSend.requestMemberReward(2);
      }
      
      public function set getCoin(param1:Boolean) : void
      {
         m_btnGetCoin.enabled = param1;
      }
   }
}

