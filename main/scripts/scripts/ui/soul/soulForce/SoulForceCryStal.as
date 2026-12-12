package ui.soul.soulForce
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SoulForceCryStal extends F_absGrid
   {
      
      private var m_slot:MovieClip;
      
      private var m_buyBtn:F_button;
      
      private var m_itemName:F_label;
      
      private var m_effect:F_label;
      
      private var m_price:F_label;
      
      private var m_mallData:MallData;
      
      private var m_itemID:int;
      
      public function SoulForceCryStal(param1:MovieClip, param2:int)
      {
         m_slot = param1;
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(param2);
         m_itemID = m_mallData.prop.itemId;
         super(0,param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_itemName = new F_label(m_slot["fla_textItemName"]);
         m_effect = new F_label(m_slot["fla_texNumber"]);
         m_price = new F_label(m_slot["fla_textPrice"]);
         m_buyBtn = new F_button(m_slot["fla_btnUse"]);
         var _loc2_:String = (m_mallData.prop as PropFitData).descString[0];
         var _loc1_:int = int(_loc2_.split(",")[0]);
         m_price.text = "价格：" + m_mallData.price + "元宝";
         m_effect.text = "魂力：" + _loc1_;
         m_itemName.text = m_mallData.prop.name;
         addOrUpdateIcon(m_mallData.prop);
         m_buyBtn.addEventListener("click",onBuyBtnClick);
      }
      
      public function updateData(param1:int) : void
      {
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(param1);
         m_itemID = m_mallData.prop.itemId;
         var _loc3_:String = (m_mallData.prop as PropFitData).descString[0];
         var _loc2_:int = int(_loc3_.split(",")[0]);
         m_price.text = "价格：" + m_mallData.price + "元宝";
         m_effect.text = "魂力：" + _loc2_;
         m_itemName.text = m_mallData.prop.name;
         addOrUpdateIcon(m_mallData.prop);
      }
      
      private function onBuyBtnClick(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyWindow(m_mallData.prop,2,0,m_mallData,true);
      }
   }
}

