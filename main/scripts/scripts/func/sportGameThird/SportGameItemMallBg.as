package func.sportGameThird
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import event.ParameterEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class SportGameItemMallBg extends CommonSubUI
   {
      
      private var m_mallItemId:Array = [526,527,528];
      
      private var m_grid:F_absGrid;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnPre:SimpleButton;
      
      public function SportGameItemMallBg(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"]);
         m_btnBuy = m_content["fla_btnBuy"];
         m_btnPre = m_content["fla_btnPreview"];
         m_btnBuy.addEventListener("click",onBuyClick);
         m_btnPre.addEventListener("click",onPreClick);
         var _loc1_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_mallItemId[m_uiIndex - 1]);
         m_grid.addOrUpdateIcon(_loc1_.prop);
      }
      
      private function onPreClick(param1:MouseEvent) : void
      {
         dispatchEvent(new ParameterEvent("ShowSubPage",m_uiIndex));
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyItemWindowByIndex(m_mallItemId[m_uiIndex - 1]);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

