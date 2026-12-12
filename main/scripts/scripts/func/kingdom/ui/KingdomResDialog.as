package func.kingdom.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class KingdomResDialog extends CommonWindow
   {
      
      private var m_buildingId:int;
      
      private var m_kingdomNeedItem:KingdomLevelProgress;
      
      private var m_btnConfirm:SimpleButton;
      
      public function KingdomResDialog(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function set buildingId(param1:int) : void
      {
         m_buildingId = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_kingdomNeedItem = new KingdomLevelProgress(m_mainView["fla_mcNeedProgress"],this,0);
         m_kingdomNeedItem.buildingId = m_buildingId;
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         m_btnConfirm.addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "KingdomLevel";
         mainViewClass = "KingdomLevel_ResDialog";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_kingdomNeedItem.buildingId = m_buildingId;
         m_kingdomNeedItem.abs_update();
      }
   }
}

