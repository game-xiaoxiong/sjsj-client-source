package func.weddingSnow.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.specialReward.SpecialRewardControl;
   import func.weddingSnow.WeddingSnowControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   
   public class WeddingFixShipPanel extends CommonWindow
   {
      
      private var m_grid:F_absGrid;
      
      private var m_btnChuizi:SimpleButton;
      
      private var m_mcTip:MovieClip;
      
      private var m_btnGetAxe:SimpleButton;
      
      public function WeddingFixShipPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         m_btnChuizi = m_mainView["fla_btnFix"];
         m_btnChuizi.addEventListener("click",onChuiiClick);
         m_mcTip = m_mainView["fla_mcTip"];
         SpecialRewardControl.getInstance().pushMovieClip(m_mcTip,35);
         m_btnGetAxe = m_mainView["fla_btnRewardAxe"];
         m_btnGetAxe.addEventListener("click",onGetAxeClick);
      }
      
      private function onGetAxeClick(param1:MouseEvent) : void
      {
         WeddingSnowControl.getInstance().openPanel(1);
      }
      
      private function onChuiiClick(param1:MouseEvent) : void
      {
         switch(WeddingSnowControl.getInstance().checkCanFixShipStatus())
         {
            case 0:
               WeddingSnowControl.getInstance().openPanel(3);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("每次修补需要消耗5个妖木，你的妖木不足");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeddingFixShip";
         mainViewClass = "WeddingFixShip_FixShip_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         var _loc2_:PropBaseData = GameData.g_propList.getProp(18119);
         var _loc1_:int = WeddingSnowControl.getInstance().getItemCnt(18119);
         _loc2_.curHeapNum = _loc1_;
         m_grid.addOrUpdateIcon(_loc2_);
         SpecialRewardControl.getInstance().updateCount(35,Math.floor(_loc1_ / 5));
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

