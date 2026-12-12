package func.mallActivity.tryFashion
{
   import control.mall.MallData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class MallTryConfirmItem
   {
      
      protected var m_content:MovieClip;
      
      protected var m_data:MallData;
      
      private var m_icon:F_absGrid;
      
      private var m_name:F_label;
      
      private var m_price:F_label;
      
      private var m_cancel:F_label;
      
      private var m_buy:F_button;
      
      private var m_status:Boolean = true;
      
      private var m_id:int;
      
      public function MallTryConfirmItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      protected function initPanel() : void
      {
         m_icon = new F_absGrid(1,m_content["fla_mcIcon"] as MovieClip);
         m_name = new F_label(m_content["fla_txtTitle"] as TextField);
         m_price = new F_label(m_content["fla_txtCost"] as TextField);
         m_cancel = new F_label(m_content["fla_txtCancel"] as TextField);
         m_buy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_buy.addEventListener("click",onChangeStatus);
      }
      
      public function resetItem(param1:MallData = null) : void
      {
         if(param1 == null)
         {
            m_content.visible = false;
         }
         else
         {
            m_content.visible = true;
            m_data = param1;
            m_name.text = param1.prop.name;
            m_price.text = String(param1.price);
            m_icon.addOrUpdateIcon(param1.prop);
         }
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
      
      public function set status(param1:Boolean) : void
      {
         if(param1 == m_status)
         {
            return;
         }
         m_status = param1;
         switch(m_status)
         {
            case true:
               m_cancel.text = "取 消";
               m_content.filters = [];
               break;
            case false:
               m_cancel.text = "购 买";
               m_content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function onChangeStatus(param1:MouseEvent) : void
      {
         if(m_status)
         {
            this.status = false;
            MallTryConfirmControl.getInstance().cancelOrBuyItem(m_id,false);
         }
         else
         {
            this.status = true;
            MallTryConfirmControl.getInstance().cancelOrBuyItem(m_id,true);
         }
      }
   }
}

