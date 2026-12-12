package func.mallActivity
{
   import control.load.ResetBitmap;
   import control.mall.MallData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class MallHotRankItem extends MallPropItem
   {
      
      private var m_type:MovieClip;
      
      private var m_icon:F_absGrid;
      
      private var m_name:F_label;
      
      private var m_price:F_label;
      
      private var m_buy:F_button;
      
      public function MallHotRankItem(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function initPanel() : void
      {
         m_icon = new F_absGrid(1,m_content["fla_mcIcon"] as MovieClip);
         m_type = m_content["fla_mcMoneyType"] as MovieClip;
         m_name = new F_label(m_content["fla_txtTitle"] as TextField);
         m_price = new F_label(m_content["fla_txtCost"] as TextField);
         m_buy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_buy.addEventListener("click",onClickBuy);
      }
      
      public function resetItem(param1:MallData = null) : void
      {
         if(param1 == null)
         {
            m_content.visible = false;
            return;
         }
         m_data = param1;
         m_name.text = param1.prop.name;
         m_price.text = String(param1.price);
         if(m_type.numChildren > 0)
         {
            m_type.removeChildAt(0);
         }
         switch(int(m_data.sellState) - 2)
         {
            case 0:
               m_type.addChild(new ResetBitmap("SJ_Money_Type_BindCopper"));
               break;
            case 1:
               m_type.addChild(new ResetBitmap("SJ_Money_Type_Gold"));
               break;
            case 7:
               m_mcType.addChild(new ResetBitmap("SJ_Money_Type_CatCoin"));
               break;
            case 8:
               m_mcType.addChild(new ResetBitmap("SJ_Money_Type_Tael"));
         }
         m_icon.addOrUpdateIcon(param1.prop);
      }
   }
}

