package newFunc.auction
{
   import animation.ITween;
   import cfg.Global;
   import control.MoneyControl;
   import control.TweenControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class AuctionGoodsGrid extends UIComponent implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_txtStatus:F_label;
      
      private var m_mcStatus:MovieClip;
      
      private var m_txtPrice:F_label;
      
      private var m_txtOnePrice:F_label;
      
      private var m_btnOnePrice:SimpleButton;
      
      private var m_btnPriced:SimpleButton;
      
      private var m_btnPrice:SimpleButton;
      
      private var m_data:AuctionData;
      
      private var m_index:int;
      
      private var m_xmlData:AuctionGoodsXmlData;
      
      private var m_price:int;
      
      private var m_frameTime:int = 0;
      
      public function AuctionGoodsGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         this.m_content.visible = false;
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtCount = new F_label(m_content["fla_txtCount"]);
         m_txtStatus = new F_label(m_content["fla_txtStatus"]);
         m_txtPrice = new F_label(m_content["fla_txtPrice"]);
         m_txtOnePrice = new F_label(m_content["fla_txtOnePrice"]);
         m_mcStatus = m_content["fla_mcStatus"];
         m_mcStatus.gotoAndStop(1);
         m_btnOnePrice = m_content["fla_btnOnePrice"] as SimpleButton;
         m_btnPriced = m_content["fla_btnpriced"] as SimpleButton;
         m_btnPrice = m_content["fla_btnPrice"] as SimpleButton;
         m_btnPriced.visible = false;
         this.m_btnOnePrice.addEventListener("click",onOnePrice);
         this.m_btnPrice.addEventListener("click",onPrice);
         m_grid = new F_absGrid(1,m_content["fla_mcGrid"]);
         Global.g_LocalEvents.addEventListener("AUCTION_PANEL_CLOSE",onAuctionPanelClose);
         Global.g_LocalEvents.addEventListener("AUCTION_GOODS_UPDATE",onGoodsUpdate);
      }
      
      private function onAuctionPanelClose(param1:LocalEvent) : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      private function onOnePrice(param1:MouseEvent) : void
      {
         AuctionControl.getInstance().isOnePrice = 1;
         sendPrice(this.m_xmlData.oncePrice);
      }
      
      private function onPrice(param1:MouseEvent) : void
      {
         AuctionControl.getInstance().isOnePrice = 0;
         sendPrice(m_price);
      }
      
      private function sendPrice(param1:int) : void
      {
         if(this.m_data.status == 1)
         {
            AuctionControl.getInstance().openPriceAlert(this.m_data.id,this.m_data.goodsId,param1);
         }
         else
         {
            switch(this.m_data.status - 2)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("货物已被竞拍");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("货物已流拍到世界拍卖");
            }
         }
      }
      
      private function onGoodsUpdate(param1:LocalEvent) : void
      {
         if(this.m_data && param1.Parameter as String == this.m_data.id)
         {
            this.updateGoodsData();
         }
      }
      
      private function updateGoodsData() : void
      {
         this.m_txtCount.text = m_data.price.toString();
         if(this.m_data.price > 0)
         {
            m_price = this.m_data.price + m_xmlData.addPrice;
         }
         else
         {
            m_price = this.m_xmlData.initPrice;
         }
         if(m_price > m_xmlData.oncePrice)
         {
            m_price = m_xmlData.oncePrice;
         }
         if(MoneyControl.getInstance().tael < m_price)
         {
            this.m_txtPrice.htmlText = "<font color=\'#FF0000\'>" + m_price.toString() + "</font>";
         }
         else
         {
            this.m_txtPrice.htmlText = "<font color=\'#FFFFFF\'>" + m_price.toString() + "</font>";
         }
         this.m_btnPrice.visible = this.m_data.pricePlayerId != GameData.me.id;
         this.m_btnPriced.visible = this.m_data.pricePlayerId == GameData.me.id;
         this.m_mcStatus.gotoAndStop(m_data.status + 1);
         switch(m_data.status)
         {
            case 0:
            case 1:
               this.showTimerTxt();
               TweenControl.getInstance().addTween(this);
               break;
            case 2:
               this.m_txtStatus.text = "已拍完";
               break;
            case 3:
               this.m_txtStatus.text = "流拍";
         }
         if(this.m_data.status > 1)
         {
            this.m_btnOnePrice.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_btnPrice.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_btnOnePrice.filters = null;
            this.m_btnPrice.filters = null;
         }
      }
      
      public function setData(param1:int, param2:Array) : void
      {
         var _loc3_:PropBaseData = null;
         TweenControl.getInstance().removeTween(this);
         m_data = param2[param1 * 2 + this.m_index - 1];
         if(m_data)
         {
            this.m_content.visible = true;
            m_xmlData = AuctionControl.getInstance().auctionGoodsDic.getValue(m_data.goodsId);
            _loc3_ = GameData.g_propList.getProp(m_xmlData.itemId);
            if(_loc3_.ItemKind2 == 188)
            {
               if(m_xmlData.quality > 6)
               {
                  if(m_xmlData.quality == 20)
                  {
                     _loc3_.quality = 6;
                     _loc3_.beastAbility = m_xmlData.quality;
                  }
               }
            }
            else if(_loc3_.ItemKind2 == 211)
            {
               _loc3_.quality = m_xmlData.quality;
            }
            _loc3_.curHeapNum = m_xmlData.itemCount;
            m_grid.addOrUpdateIcon(_loc3_);
            if(MoneyControl.getInstance().tael < m_xmlData.oncePrice)
            {
               this.m_txtOnePrice.htmlText = "<font color=\'#FF0000\'>" + m_xmlData.oncePrice.toString() + "</font>";
            }
            else
            {
               this.m_txtOnePrice.htmlText = "<font color=\'#FFFFFF\'>" + m_xmlData.oncePrice.toString() + "</font>";
            }
            this.m_txtName.htmlText = TypeSetting.nameQuality(m_xmlData.name,_loc3_.quality);
            this.updateGoodsData();
         }
         else
         {
            this.m_content.visible = false;
         }
      }
      
      public function refresh(param1:int) : void
      {
         this.m_frameTime += param1;
         if(this.m_frameTime >= 1000)
         {
            showTimerTxt();
            this.m_frameTime = 0;
         }
      }
      
      private function showTimerTxt() : void
      {
         var _loc1_:String = "";
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = 0;
         switch(m_data.status)
         {
            case 0:
               _loc2_ = this.m_data.startTime - _loc3_;
               if(_loc2_ < 0)
               {
                  this.m_txtStatus.text = "";
               }
               else
               {
                  _loc1_ = DateManage.getInstance().getChangeTimeFormatMS(_loc2_);
                  this.m_txtStatus.text = _loc1_ + "开始拍卖";
               }
               break;
            case 1:
               _loc2_ = this.m_data.endTime - _loc3_;
               _loc1_ = DateManage.getInstance().getChangeTimeFormatMS(_loc2_);
               this.m_txtStatus.text = _loc1_ + "结束拍卖";
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

