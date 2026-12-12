package func.taoYuanFuLi
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class BuyPanel extends CommonWindow
   {
      
      private var m_btn1:SimpleButton;
      
      private var m_btn2:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      public function BuyPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btn1 = m_mainView["fla_btnOk"];
         m_btn1.addEventListener("click",onOk);
         m_btn2 = m_mainView["fla_btnCancle"];
         m_btn2.addEventListener("click",onCancle);
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(23013);
         m_grid.addOrUpdateIcon(_loc1_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TaoYuanFuLiPanel";
         mainViewClass = "SJ_TaoYuanFuLi_Buy";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onOk(param1:MouseEvent) : void
      {
         TaoYuanFuLiSend.requestBuyCard();
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
      }
   }
}

