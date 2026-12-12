package ui.soul.base
{
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.shop.ShopControl;
   import ui.soul.SoulControl;
   import ui.soul.soulForce.RollAbilityControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class QuickBuySlot extends F_displayPlugin
   {
      
      private var m_slot:MovieClip;
      
      private var m_itemID:int;
      
      private var m_grid:F_absGrid;
      
      private var m_propData:PropBaseData;
      
      private var m_mallData:MallData;
      
      private var m_price:F_label;
      
      private var m_button:F_button;
      
      private var m_isBuyItem:Boolean;
      
      private var m_funCallback:Function;
      
      public function QuickBuySlot(param1:MovieClip, param2:int, param3:Function = null)
      {
         super(param1);
         m_slot = param1;
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(param2);
         m_itemID = m_mallData.prop.itemId;
         m_funCallback = param3;
         init();
      }
      
      private function init() : void
      {
         m_price = new F_label(m_slot["fla_textPrice"]);
         m_button = new F_button(m_slot["fla_btnBuy"]);
         m_grid = new F_absGrid(0,m_slot);
         m_propData = GameData.g_propList.getProp(m_itemID);
         m_button.addEventListener("click",onBtnClick);
      }
      
      public function update() : void
      {
         m_propData.curHeapNum = DataBackpackControl.getInstance().getCountBySubType(m_propData.itemId);
         m_grid.addOrUpdateIcon(m_propData);
         if(m_propData.curHeapNum <= 0)
         {
            m_isBuyItem = true;
            m_button.label = "购 买";
         }
         else
         {
            m_isBuyItem = false;
            m_button.label = "使 用";
         }
         m_price.text = m_mallData.price.toString();
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         if(m_isBuyItem)
         {
            ShopControl.getInstance().openBuyWindow(m_mallData.prop,2,0,m_mallData,true);
         }
         else
         {
            if(m_funCallback != null)
            {
               m_funCallback(m_mallData.prop.itemId);
               return;
            }
            RollAbilityControl.g_currentSlotID = SoulModel.getInstance().getCurSoulId();
            SoulControl.getInstance().onRequestClearAbility(m_mallData.prop.itemId,RollAbilityControl.g_currentSlotID);
         }
      }
   }
}

