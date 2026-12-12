package func.solaTermGiftBag
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SolaTermGiftBagItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcNowPrice:F_label;
      
      private var m_mcOldPrice:F_label;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_btn1:F_button;
      
      private var m_btn2:F_button;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_mcRedot:MovieClip;
      
      private var mallId:int;
      
      private var m_mallData:MallData;
      
      public function SolaTermGiftBagItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcNowPrice = new F_label(m_content["fla_mcNowPrice"] as TextField);
         m_mcOldPrice = new F_label(m_content["fla_mcOldPrice"] as TextField);
         m_mc1 = m_content["fla_mc1"];
         m_mc2 = m_content["fla_mc2"];
         m_btn1 = new F_button(m_content["fla_btn1"] as SimpleButton);
         m_btn2 = new F_button(m_content["fla_btn2"] as SimpleButton);
         m_btn1.addEventListener("click",OnBuy);
         m_btn2.addEventListener("click",OnBuy);
         m_mcIcon = new F_absGrid(0,m_content["fla_mcIcon"]);
         m_mcRedot = m_content["fla_mcRedot"];
         m_content.visible = false;
      }
      
      private function OnBuy(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyWindow(m_mallData.prop,0,0,m_mallData,true,1);
      }
      
      public function upDate(param1:int, param2:int) : void
      {
         mallId = param2;
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(mallId);
         m_mcIcon.addOrUpdateIconByPropId(m_mallData.prop.id);
         m_mcNowPrice.text = m_mallData.price.toString();
         m_mcOldPrice.text = m_mallData.oldPrice.toString();
         m_content.visible = true;
         var _loc3_:int = int(MallDataControl.getInstance().getBuyCnt(mallId));
         if(_loc3_ >= 1)
         {
            m_btn1.visible = false;
            m_btn2.visible = false;
            m_mcRedot.visible = false;
            if(param1 == 1)
            {
               m_mc1.visible = true;
               m_mc2.visible = false;
            }
            else
            {
               m_mc2.visible = true;
               m_mc1.visible = false;
            }
         }
         else if(param1 == 1)
         {
            m_mcRedot.visible = true;
            m_btn1.visible = true;
            m_btn2.visible = false;
            m_mc2.visible = false;
         }
         else
         {
            m_mcRedot.visible = false;
            m_btn1.visible = false;
            m_btn2.visible = true;
            m_mc1.visible = false;
         }
      }
   }
}

