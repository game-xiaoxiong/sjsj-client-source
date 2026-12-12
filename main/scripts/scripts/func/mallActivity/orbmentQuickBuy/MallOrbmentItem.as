package func.mallActivity.orbmentQuickBuy
{
   import cfg.staticCFG;
   import control.load.ResetBitmap;
   import control.mall.MallData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class MallOrbmentItem
   {
      
      protected var m_content:MovieClip;
      
      protected var m_data:MallData;
      
      private var m_txtItemTitle:F_label;
      
      private var m_btnBuy:F_button;
      
      private var m_txtPresentCost:F_label;
      
      private var m_mcHintHot:MovieClip;
      
      private var m_mcHintNew:MovieClip;
      
      private var m_mcHintOnSale:MovieClip;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_mcType:MovieClip;
      
      public function MallOrbmentItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      protected function initPanel() : void
      {
         m_txtItemTitle = new F_label(m_content["fla_textTitle"] as TextField);
         m_btnBuy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_txtPresentCost = new F_label(m_content["fla_txtPresentCost"] as TextField);
         m_mcHintHot = m_content["fla_mcHintHot"] as MovieClip;
         m_mcHintNew = m_content["fla_mcHintNew"] as MovieClip;
         m_mcHintOnSale = m_content["fla_mcHintOnSale"] as MovieClip;
         m_mcType = m_content["fla_mcMoneyType"] as MovieClip;
         m_mcIcon = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         m_btnBuy.addEventListener("click",onClickBuy);
      }
      
      public function setData(param1:MallData = null) : void
      {
         m_data = param1;
         update();
      }
      
      protected function update() : void
      {
         if(m_data == null || m_data.prop == null)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_txtItemTitle.text = m_data.prop.name;
         m_txtPresentCost.text = String(m_data.price);
         m_mcHintHot.visible = false;
         m_mcHintNew.visible = false;
         m_mcHintOnSale.visible = false;
         if(m_mcType.numChildren > 0)
         {
            m_mcType.removeChildAt(0);
         }
         switch(int(m_data.sellState) - 2)
         {
            case 0:
               m_mcType.addChild(new ResetBitmap("SJ_Money_Type_BindCopper"));
               break;
            case 1:
               m_mcType.addChild(new ResetBitmap("SJ_Money_Type_Gold"));
               break;
            case 7:
               m_mcType.addChild(new ResetBitmap("SJ_Money_Type_CatCoin"));
               break;
            case 8:
               m_mcType.addChild(new ResetBitmap("SJ_Money_Type_Tael"));
         }
         switch(int(m_data.frameState) - 1)
         {
            case 0:
               break;
            case 1:
               m_mcHintHot.visible = true;
               break;
            case 2:
               m_mcHintNew.visible = true;
         }
         m_mcIcon.addOrUpdateIcon(m_data.prop);
      }
      
      protected function onClickBuy(param1:MouseEvent) : void
      {
         var _loc2_:PropBaseData = null;
         if(this.m_data)
         {
            _loc2_ = this.m_data.prop;
            if(_loc2_ is PropFitData)
            {
               if((_loc2_ as PropFitData).buyGroupLimit >= 1000)
               {
                  ShopControl.getInstance().openBuyAndUseWindow(_loc2_,0,0,m_data,true,staticCFG.count_OrbmentBag[(_loc2_ as PropFitData).buyGroupLimit]);
               }
               else
               {
                  ShopControl.getInstance().openBuyAndUseWindow(_loc2_,0,0,m_data,true);
               }
            }
         }
      }
   }
}

