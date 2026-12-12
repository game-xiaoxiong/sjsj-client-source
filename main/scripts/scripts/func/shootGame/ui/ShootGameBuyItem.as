package func.shootGame.ui
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.shootGame.data.ShootGameData;
   import ui.commonComponent.CommonSubUI;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ShootGameBuyItem extends CommonSubUI
   {
      
      private var m_grid:F_absGrid;
      
      private var m_txtItemName:F_label;
      
      private var m_txtItemPrice:F_label;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_txtScore:F_label;
      
      public function ShootGameBuyItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"]);
         m_txtItemName = new F_label(m_content["fla_txtItemName"]);
         m_txtItemPrice = new F_label(m_content["fla_txtCost"]);
         m_btnBuy = m_content["fla_btnBuy"];
         m_txtScore = new F_label(m_content["fla_txtScore"]);
         m_btnBuy.addEventListener("click",onBuyClick);
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(ShootGameData.MALL_ID_ARR[m_uiIndex - 1]);
         ShopControl.getInstance().openBuyItemWindowByIndex(_loc2_);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc2_:int = int(ShootGameData.MALL_ID_ARR[m_uiIndex - 1]);
         var _loc1_:MallData = MallDataControl.getInstance().getMallDataByIndex(_loc2_);
         m_txtItemName.text = _loc1_.prop.name;
         m_txtItemPrice.text = _loc1_.price.toString();
         m_txtScore.text = (_loc1_.shootScore / 10).toString();
         m_grid.addOrUpdateIcon(_loc1_.prop);
      }
   }
}

