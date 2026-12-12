package ui.room.quickBuy
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class PassRoomQuickBuyItem
   {
      
      private var m_index:int;
      
      private var m_itemIndex:int;
      
      private var m_content:MovieClip;
      
      private var m_textPrice:F_label;
      
      private var m_btnBuy:F_button;
      
      private var m_mcItemGrid:F_absGrid;
      
      private var m_mcMonyTypeHolder:MovieClip;
      
      private var m_mallData:MallData;
      
      public function PassRoomQuickBuyItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         m_itemIndex = param2 + 1001;
         this.initName();
         this.resetData();
      }
      
      private function initName() : void
      {
         m_textPrice = new F_label(m_content["fla_textPrice"] as TextField);
         m_btnBuy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_mcItemGrid = new F_absGrid(this.m_index,m_content["fla_mcItemGrid"] as MovieClip);
         m_mcMonyTypeHolder = m_content["fla_mcMonyTypeHolder"] as MovieClip;
      }
      
      private function resetData() : void
      {
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(m_itemIndex) as MallData;
         if(!m_mallData)
         {
            this.m_content.visible = false;
            trace("没有配置要卖的物品");
            return;
         }
         this.m_mcItemGrid.addOrUpdateIcon(m_mallData.prop);
         this.m_textPrice.text = m_mallData.price.toString();
         if(this.m_mallData.sellState > 8)
         {
            this.m_mcMonyTypeHolder.gotoAndStop(this.m_mallData.sellState - 5);
         }
         else
         {
            this.m_mcMonyTypeHolder.gotoAndStop(this.m_mallData.sellState);
         }
         this.m_btnBuy.addEventListener("click",onClickBuy);
      }
      
      private function onClickBuy(param1:MouseEvent) : void
      {
         if(m_mallData.prop.itemId == 7)
         {
            m_mallData.prop.maxHeapNum = 999 - GameData.me.woodL;
         }
         else if(m_mallData.prop.itemId == 9)
         {
            m_mallData.prop.maxHeapNum = 999 - GameData.me.foodL;
         }
         ShopControl.getInstance().openBuyWindow(this.m_mallData.prop,2,0,m_mallData,true);
      }
   }
}

