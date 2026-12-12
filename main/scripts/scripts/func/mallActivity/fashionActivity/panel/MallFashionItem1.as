package func.mallActivity.fashionActivity.panel
{
   import control.HintTextControl;
   import control.MoneyControl;
   import control.load.ResetBitmap;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.MallMainViewControl;
   import func.mallActivity.fashionActivity.data.MallFashionActivityData;
   import func.mallActivity.tryFashion.MallTryFashionControl;
   import net.protocol.mallActivity.Send;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class MallFashionItem1
   {
      
      protected var m_content:MovieClip;
      
      protected var m_data:MallData;
      
      private var m_fashionData:MallFashionActivityData;
      
      private var m_trySuitType:String = "mall";
      
      private var m_txtItemTitle:F_label;
      
      private var m_btnBuy:F_button;
      
      private var m_btnTryUse:F_button;
      
      private var m_txtPrimeCost:F_label;
      
      private var m_txtPresentCost:F_label;
      
      private var m_mcHintHot:MovieClip;
      
      private var m_mcLimitBuy:MovieClip;
      
      private var m_mcHintNew:MovieClip;
      
      private var m_mcHintOnSale:MovieClip;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_mcType:MovieClip;
      
      private var m_showTryUse:Boolean = true;
      
      private var m_txtGive:F_label;
      
      private var m_grid:F_absGrid;
      
      public function MallFashionItem1(param1:MovieClip, param2:String = "mall")
      {
         super();
         m_content = param1;
         m_trySuitType = param2;
         initPanel();
      }
      
      public function set showTryUse(param1:Boolean) : void
      {
         m_showTryUse = param1;
      }
      
      protected function initPanel() : void
      {
         m_txtItemTitle = new F_label(m_content["fla_txtItemTitle"] as TextField);
         m_btnBuy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_btnTryUse = new F_button(m_content["fla_btnTryUse"] as SimpleButton);
         m_txtPrimeCost = new F_label(m_content["fla_txtPrimeCost"] as TextField);
         m_txtPresentCost = new F_label(m_content["fla_txtPresentCost"] as TextField);
         m_mcHintHot = m_content["fla_mcHintHot"] as MovieClip;
         m_mcLimitBuy = m_content["m_mcLimitBuy"] as MovieClip;
         m_mcHintNew = m_content["fla_mcHintNew"] as MovieClip;
         m_mcHintOnSale = m_content["fla_mcHintOnSale"] as MovieClip;
         m_mcType = m_content["fla_mcMoneyType"] as MovieClip;
         m_mcIcon = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         m_btnBuy.addEventListener("click",onClickBuy);
         m_btnTryUse.addEventListener("click",onClickTryUse);
         m_txtGive = new F_label(m_content["fla_txtGive"] as TextField);
         m_txtGive.text = "";
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
      }
      
      protected function onClickBuy(param1:MouseEvent) : void
      {
         if(this.m_data && m_fashionData)
         {
            ShopControl.getInstance().checkAndOpenBuyWindow(m_data);
         }
      }
      
      public function setData(param1:MallData = null, param2:MallFashionActivityData = null) : void
      {
         m_data = param1;
         m_fashionData = param2;
         update();
      }
      
      protected function update() : void
      {
         if(m_data == null || m_data.prop == null && m_fashionData == null)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_txtItemTitle.text = m_data.prop.name;
         m_txtPrimeCost.visible = true;
         m_txtGive.text = " " + m_fashionData.presentList[0][1];
         m_grid.addOrUpdateIconByPropId(m_fashionData.presentList[0][0]);
         if(m_data.integral > 0)
         {
            m_txtPrimeCost.text = m_data.integral.toString();
            m_txtPrimeCost.visible = true;
         }
         m_txtPresentCost.text = String(m_data.price);
         m_mcHintHot.visible = false;
         m_mcHintNew.visible = false;
         m_mcHintOnSale.visible = false;
         if(m_mcLimitBuy)
         {
            m_mcLimitBuy.visible = false;
         }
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
               if(m_mcLimitBuy)
               {
                  m_mcLimitBuy.visible = true;
               }
               break;
            case 1:
               m_mcHintHot.visible = true;
               break;
            case 2:
               m_mcHintNew.visible = true;
         }
         m_mcIcon.addOrUpdateIcon(m_data.prop);
      }
      
      private function checkIsCityBg() : Boolean
      {
         if(m_data.prop.ItemKind1 == 17)
         {
            return true;
         }
         return false;
      }
      
      protected function onClickTryUse(param1:MouseEvent) : void
      {
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc2_:MallData = null;
         var _loc3_:int = 0;
         if(!MallMainViewControl.getInstance().canTryFashion)
         {
            return;
         }
         if(m_data.prop.ItemKind1 == 1)
         {
            MallTryFashionControl.getInstance().suit = null;
            MallTryFashionControl.getInstance().pushTryRecordItem(m_data,m_trySuitType);
            MallTryFashionControl.getInstance().setTryFashionData(m_data,m_trySuitType);
         }
         else
         {
            _loc4_ = (m_data.prop as PropFitData).descString;
            MallTryFashionControl.getInstance().clearTryOnData();
            MallTryFashionControl.getInstance().suit = m_data;
            MallTryFashionControl.getInstance().pushTryRecordItem(m_data,m_trySuitType);
            for each(_loc5_ in _loc4_)
            {
               _loc3_ = int(_loc5_.split(",")[0]);
               _loc2_ = MallDataControl.getInstance().getMallDataById(_loc3_);
               MallTryFashionControl.getInstance().setTryFashionData(_loc2_,m_trySuitType);
            }
         }
      }
      
      private function confirmToDiscount() : void
      {
         var _loc1_:MallData = m_data;
         if(MoneyControl.getInstance().gold < _loc1_.price - 50)
         {
            HintTextControl.getInstance().showMsgById(903);
            return;
         }
         Send.requestSaleFashionBuy(m_fashionData.activityId);
      }
   }
}

