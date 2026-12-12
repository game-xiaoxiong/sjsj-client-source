package func.destinyTrial
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.destinyTrial.Send;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class DestinyTrialReset extends CommonWindow
   {
      
      private var m_btn1:SimpleButton;
      
      private var m_btn2:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_price:TextField;
      
      public function DestinyTrialReset()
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
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30614);
         m_grid.addOrUpdateIcon(_loc2_);
         m_price = m_mainView["fla_txtPrice"];
         var _loc1_:MallData = MallDataControl.getInstance().getMallDataByIndex(1601);
         m_price.text = _loc1_.price;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DestinyTrialOpen_RES";
         mainViewClass = "SJ_DestinyTrialOpen_Reset";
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
         Send.sendOpenDestinyTrial(1);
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

