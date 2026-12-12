package func.VeteranReturn
{
   import data.GameData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.VeteranReturn.Vnew.VeteranReturnNewControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class VeteranReturnRewardPanel extends CommonWindow
   {
      
      private static var REWARD_ITEM:Array = [[35,1],[83,2333],[12033,6],[12037,6],[18416,1]];
      
      private var m_btnGet:SimpleButton;
      
      private var m_txtName:F_label;
      
      public function VeteranReturnRewardPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 225;
         m_mainView.y = 98;
         m_btnGet = m_mainView["fla_btnGet"];
         m_btnGet.addEventListener("click",onGetClick);
         var _loc1_:Array = VeteranReturnNewControl.getInstance().getNewReturnItem();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc3_ = new F_absGrid(_loc2_,m_mainView["fla_mcGrid" + _loc2_]);
            _loc3_.addOrUpdateIcon(_loc1_[_loc2_]);
            _loc2_++;
         }
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_txtName.text = GameData.me.name;
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         VeteranReturnSend.requestVeteranReturnOnceReward();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "VeteranReturn";
         mainViewClass = "VeteranReturn_Reward";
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
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
   }
}

