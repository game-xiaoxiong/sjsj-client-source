package newFunc.auction
{
   import control.MoneyControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.backpack.BackpackControl;
   import ui.commonComponent.CommonWindow;
   import ui.properties.TypeSetting;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class PriceAlertPanel extends CommonWindow
   {
      
      private var m_txtMsg:F_label;
      
      private var m_btnOK:F_button;
      
      private var m_btnCancle:F_button;
      
      private var m_txtName:F_label;
      
      private var m_txtPrice:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_pd:PropBaseData;
      
      private var m_xmlData:AuctionGoodsXmlData;
      
      private var m_id:String;
      
      public var m_price:int;
      
      private var m_goodsId:int;
      
      public function PriceAlertPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.y = 220;
         m_mainView.x = 455;
         m_btnOK = new F_button(m_mainView["fla_btnOK"] as SimpleButton);
         m_btnOK.addEventListener("click",clickOK);
         m_btnCancle = new F_button(m_mainView["fla_btnCancle"] as SimpleButton);
         m_btnCancle.addEventListener("click",clickCancle);
         m_txtMsg = new F_label(m_mainView["fla_txtMsg"] as TextField);
         m_grid = new F_absGrid(1,m_mainView["fla_mcPrice"]["fla_mcGrid"]);
         m_txtName = new F_label(m_mainView["fla_mcPrice"]["fla_txtName"]);
         m_txtPrice = new F_label(m_mainView["fla_mcPrice"]["fla_txtPrice"]);
         if(this.m_id != "")
         {
            this.refreshData();
         }
      }
      
      private function clickOK(param1:MouseEvent) : void
      {
         if(this.m_price > MoneyControl.getInstance().tael)
         {
            BackpackControl.getInstance().showAlert(83);
            return;
         }
         AuctionSend.sendPrice(this.m_id,this.m_price);
         this.hide();
      }
      
      private function clickCancle(param1:MouseEvent) : void
      {
         hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Auction_Res";
         mainViewClass = "SJ_Auction_Price_Alert_Mc";
      }
      
      public function update(param1:String, param2:int, param3:int) : void
      {
         this.m_id = param1;
         this.m_price = param3;
         this.m_goodsId = param2;
         refreshData();
      }
      
      public function refreshData() : void
      {
         var _loc1_:PropBaseData = null;
         if(m_mainView)
         {
            m_xmlData = AuctionControl.getInstance().auctionGoodsDic.getValue(this.m_goodsId);
            _loc1_ = GameData.g_propList.getProp(m_xmlData.itemId);
            if(_loc1_.ItemKind2 == 188)
            {
               if(m_xmlData.quality > 6)
               {
                  if(m_xmlData.quality == 20)
                  {
                     _loc1_.quality = 6;
                     _loc1_.beastAbility = m_xmlData.quality;
                  }
               }
            }
            else if(_loc1_.ItemKind2 == 211)
            {
               _loc1_.quality = m_xmlData.quality;
            }
            _loc1_.curHeapNum = m_xmlData.itemCount;
            m_grid.addOrUpdateIcon(_loc1_);
            this.m_txtName.htmlText = TypeSetting.nameQuality(m_xmlData.name,_loc1_.quality);
            if(MoneyControl.getInstance().tael < this.m_price)
            {
               this.m_txtPrice.htmlText = "<font color=\'#FF0000\'>" + this.m_price.toString() + "</font>";
            }
            else
            {
               this.m_txtPrice.htmlText = "<font color=\'#FFFFFF\'>" + this.m_price.toString() + "</font>";
            }
            this.m_txtMsg.text = "你确定参与以下物品竞价吗？";
         }
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         this.m_id = "";
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

