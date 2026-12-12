package func.mallActivity
{
   import control.HintTextControl;
   import control.MoneyControl;
   import control.load.ResetBitmap;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.fashionActivity.data.MallFashionActivityData;
   import func.mallActivity.tryFashion.MallTryFashionControl;
   import net.protocol.mallActivity.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class MallDiscountPropItem
   {
      
      protected var m_content:MovieClip;
      
      protected var m_data:MallData;
      
      private var m_fashionData:MallFashionActivityData;
      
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
      
      private var m_trySuitType:String = "mall";
      
      private var m_txtGive:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_gridMcVec:Vector.<MovieClip>;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      public function MallDiscountPropItem(param1:MovieClip, param2:String = "mall")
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
         var _loc3_:F_absGrid = null;
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         m_txtItemTitle = new F_label(m_content["fla_txtItemTitle"] as TextField);
         m_btnBuy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_txtPrimeCost = new F_label(m_content["fla_txtPrimeCost"] as TextField);
         m_txtPresentCost = new F_label(m_content["fla_txtPresentCost"] as TextField);
         m_mcHintHot = m_content["fla_mcHintHot"] as MovieClip;
         m_mcLimitBuy = m_content["m_mcLimitBuy"] as MovieClip;
         m_mcHintNew = m_content["fla_mcHintNew"] as MovieClip;
         m_mcHintOnSale = m_content["fla_mcHintOnSale"] as MovieClip;
         m_mcType = m_content["fla_mcMoneyType"] as MovieClip;
         m_btnBuy.addEventListener("click",onClickBuy);
         m_gridVec = new Vector.<F_absGrid>();
         m_gridMcVec = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ < 5)
         {
            _loc1_ = m_content["fla_mcItem" + _loc2_];
            _loc3_ = new F_absGrid(_loc2_,_loc1_["fla_mcIcon"]);
            m_gridVec.push(_loc3_);
            m_gridMcVec.push(_loc1_);
            _loc2_++;
         }
         if(m_content.hasOwnProperty("fla_txtGive"))
         {
            m_txtGive = new F_label(m_content["fla_txtGive"] as TextField);
            m_txtGive.text = "";
         }
         if(m_content.hasOwnProperty("fla_grid"))
         {
            m_grid = new F_absGrid(0,m_content["fla_grid"]);
         }
      }
      
      public function setData(param1:MallData = null, param2:MallFashionActivityData = null) : void
      {
         m_data = param1;
         m_fashionData = param2;
         update();
      }
      
      private function checkIsCityBg() : Boolean
      {
         if(m_data.prop.ItemKind1 == 17)
         {
            return true;
         }
         return false;
      }
      
      protected function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:PropBaseData = null;
         if(m_data == null || m_data.prop == null)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_txtItemTitle.text = m_data.prop.name;
         var _loc1_:Array = (m_data.prop as PropFitData).descString;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            if(_loc1_[_loc3_])
            {
               _loc2_ = _loc1_[_loc3_].split(",");
               _loc4_ = GameData.g_propList.getProp(_loc2_[0]);
               _loc4_.curHeapNum = _loc2_[1];
               m_gridMcVec[_loc3_].visible = true;
               m_gridVec[_loc3_].visible = true;
               m_gridVec[_loc3_].addOrUpdateIcon(_loc4_);
            }
            else
            {
               m_gridVec[_loc3_].visible = false;
               m_gridMcVec[_loc3_].visible = false;
            }
            _loc3_++;
         }
         m_txtPrimeCost.text = m_data.oldPrice.toString();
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
      
      protected function onClickBuy(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.m_data)
         {
            if(m_fashionData)
            {
               buyFashion();
            }
            else
            {
               ShopControl.getInstance().checkAndOpenBuyWindow(this.m_data);
            }
         }
      }
      
      private function buyFashion() : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:MallData = m_fashionData.mallData;
         var _loc1_:Array = [[_loc2_.prop.itemId,1]];
         _loc1_ = _loc1_.concat(m_fashionData.presentList);
         if(CommonUtils.checkBagEnoughWithId(_loc1_))
         {
            _loc4_ = "是否要使用" + _loc2_.price + "元宝购买" + _loc2_.prop.name + "？";
            _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",4,confirmToDiscount);
            _loc3_.yesLabel = "购买";
            _loc3_.tipContent = "购买赠送活动道具";
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
      }
      
      private function onDiscount() : void
      {
         var _loc5_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc6_:PropFitData = null;
         _loc5_ = "";
         var _loc2_:MallData = m_data;
         var _loc3_:int = int(_loc2_.price);
         for each(var _loc1_:Array in m_fashionData.consumeList)
         {
            _loc6_ = GameData.g_propList.getProp(_loc1_[0]) as PropFitData;
            _loc5_ += "、" + _loc1_[1] + "个" + _loc6_.name;
         }
         _loc5_ = "是否要使用" + _loc3_ + "元宝" + _loc5_ + "购买" + _loc2_.prop.name + "？";
         _loc4_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4,confirmToDiscount);
         _loc4_.yesLabel = "购买";
         PromptWindowControl.getInstance().prompt(_loc4_);
      }
      
      private function confirmToDiscount() : void
      {
         var _loc1_:MallData = m_data;
         if(MoneyControl.getInstance().gold < _loc1_.price)
         {
            HintTextControl.getInstance().showMsgById(903);
            return;
         }
         Send.requestSaleFashionBuy(m_fashionData.activityId);
      }
   }
}

