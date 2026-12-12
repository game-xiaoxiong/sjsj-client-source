package func.anniversary2.specialmall
{
   import control.mall.DiscountMallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SpecialMallUI
   {
      
      private var m_content:MovieClip;
      
      private var m_mcSold:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_btnBuy:F_button;
      
      private var m_txtPrice:F_label;
      
      private var m_dataItem:DiscountMallData;
      
      public function SpecialMallUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_txtPrice = new F_label(m_content["fla_textPrice"]);
         m_txtPrice.bold = true;
         m_mcSold = m_content["fla_mcSold"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_btnBuy = new F_button(m_content["fla_btnBuy"]);
         m_btnBuy.addEventListener("click",onBuyClick);
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyItemWindowByIndex(m_dataItem.mallData.index);
      }
      
      public function updateData(param1:int) : void
      {
         var _loc3_:int = 1;
         var _loc2_:Vector.<DiscountMallData> = MallDataControl.getInstance().getSeasonDiscountArr(_loc3_);
         var _loc5_:DiscountMallData;
         m_dataItem = _loc5_ = _loc2_[param1 - 1];
         var _loc4_:Boolean = MallDataControl.getInstance().getSpecialBuyCnt(m_dataItem.mallData.index) >= m_dataItem.buyLimit;
         m_mcSold.visible = _loc4_;
         m_btnBuy.enabled = !_loc4_;
         m_txtPrice.text = m_dataItem.mallData.price;
         if(_loc4_)
         {
         }
         m_grid.addOrUpdateIcon(_loc5_.mallData.prop);
      }
   }
}

