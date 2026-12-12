package newFunc.skinActivity
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SkinActivityItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_mcSkinTage:MovieClip;
      
      private var m_btnShow:F_button;
      
      private var m_btnBuyActivity:F_button;
      
      private var m_btnBuy:F_button;
      
      private var m_txtSkinName:F_label;
      
      private var m_txtPrice:F_label;
      
      private var m_txtActivityPirce:F_label;
      
      private var m_data:SkinActivityData;
      
      public function SkinActivityItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      private function init() : void
      {
         m_mcIcon = new F_absGrid(1,m_content["fla_mcIcon"]);
         m_btnShow = new F_button(m_content["fla_btnShow"]);
         m_btnBuyActivity = new F_button(m_content["fla_btnBuyActivity"]);
         m_btnBuyActivity.visible = false;
         m_btnBuy = new F_button(m_content["fla_btnBuy"]);
         m_txtSkinName = new F_label(m_content["fla_textSkinName"]);
         m_txtPrice = new F_label(m_content["fla_textPrice"]);
         m_txtActivityPirce = new F_label(m_content["fla_textActivityPrice"]);
         m_mcSkinTage = m_content["fla_mcSkinTage"];
         m_mcSkinTage.gotoAndStop(1);
         m_btnShow.addEventListener("click",onShow);
         m_btnBuyActivity.addEventListener("click",onBuyActivity);
         m_btnBuy.addEventListener("click",onBuyActivity);
      }
      
      public function update(param1:SkinActivityData) : void
      {
         var _loc2_:MallData = null;
         var _loc3_:MallData = null;
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_data = param1;
         m_content.visible = true;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(m_data.mallID);
         m_mcIcon.addOrUpdateIconByPropId(_loc2_.prop.id);
         m_txtSkinName.text = _loc2_.prop.name;
         m_txtPrice.text = _loc2_.price;
         m_mcSkinTage.gotoAndStop(m_data.tag);
         _loc3_ = MallDataControl.getInstance().getMallDataByIndex(m_data.mallIdActivity);
         m_txtActivityPirce.text = _loc3_.price;
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         SkinActivityControl.getInstance().onShow(m_data);
      }
      
      private function onBuyActivity(param1:MouseEvent) : void
      {
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_data.mallIdActivity);
         ShopControl.getInstance().checkAndOpenBuyWindow(_loc2_);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_data.mallID);
         ShopControl.getInstance().checkAndOpenBuyWindow(_loc2_);
      }
   }
}

