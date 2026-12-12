package ui.steel
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class HammerNumView
   {
      
      private var m_mcView:MovieClip;
      
      private var m_txtHammerNum:F_label;
      
      public function HammerNumView(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         m_mcView.visible = false;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         _loc2_ = new F_absGrid(1,m_mcView["fla_mcItemGrid"]);
         _loc1_ = GameData.g_propList.getProp(30099);
         _loc1_.curHeapNum = 1;
         _loc2_.addOrUpdateIcon(_loc1_);
         m_txtHammerNum = new F_label(m_mcView["fla_txtMoonCakeNum"]);
         onUpdateData();
      }
      
      public function onUpdateData() : void
      {
         m_txtHammerNum.text = MakerSteelData.instance.iHasHammer.toString();
      }
   }
}

