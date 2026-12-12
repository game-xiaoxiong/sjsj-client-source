package newFunc.auction
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class MyAuctionRecordGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_mcStatus:MovieClip;
      
      private var m_mcRecordStatus:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_txtPrice:F_label;
      
      private var m_btnNewPrice:SimpleButton;
      
      private var m_data:AuctionDetailData;
      
      private var m_xmlData:AuctionGoodsXmlData;
      
      public function MyAuctionRecordGrid(param1:int, param2:MovieClip)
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
         m_txtTime = new F_label(m_content["fla_txtTime"]);
         m_txtCount = new F_label(m_content["fla_txtCount"]);
         m_txtPrice = new F_label(m_content["fla_txtPrice"]);
         m_mcStatus = m_content["fla_mcStatus"];
         m_mcStatus.gotoAndStop(1);
         m_mcRecordStatus = m_content["fla_mcRecordStatus"];
         m_mcRecordStatus.gotoAndStop(1);
         m_grid = new F_absGrid(1,m_content["fla_mcGrid"]);
         m_btnNewPrice = m_content["fla_btnNewPrice"];
         this.m_btnNewPrice.addEventListener("click",onClickNewPrice);
      }
      
      private function onClickNewPrice(param1:MouseEvent) : void
      {
         var _loc2_:int = this.m_data.curPrice + this.m_xmlData.addPrice;
         AuctionControl.getInstance().isOnePrice = 0;
         AuctionControl.getInstance().openPriceAlert(this.m_data.id,this.m_data.goodsId,_loc2_);
      }
      
      public function setData(param1:AuctionDetailData) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:int = 0;
         m_data = param1;
         if(param1)
         {
            m_xmlData = AuctionControl.getInstance().auctionGoodsDic.getValue(param1.goodsId);
            this.m_txtName.text = m_xmlData.name;
            _loc2_ = GameData.g_propList.getProp(m_xmlData.itemId);
            if(_loc2_.ItemKind2 == 188)
            {
               if(m_xmlData.quality > 6)
               {
                  if(m_xmlData.quality == 20)
                  {
                     _loc2_.quality = 6;
                     _loc2_.beastAbility = m_xmlData.quality;
                  }
               }
            }
            else if(_loc2_.ItemKind2 == 211)
            {
               _loc2_.quality = m_xmlData.quality;
            }
            _loc2_.curHeapNum = m_xmlData.itemCount;
            m_grid.addOrUpdateIcon(_loc2_);
            this.m_txtCount.text = param1.curPrice.toString();
            this.m_txtPrice.text = param1.myPrice.toString();
            this.m_btnNewPrice.visible = param1.status == 1;
            this.m_mcStatus.gotoAndStop(param1.status);
            this.m_mcStatus.visible = param1.status != 1;
            if(param1.buyTime > 0)
            {
               this.m_txtTime.text = DateManage.getInstance().getDateFull(new Date(param1.buyTime * 1000));
            }
            else
            {
               this.m_txtTime.text = "";
            }
            this.m_content.visible = true;
            _loc3_ = 1;
            if(param1.myPrice < param1.curPrice)
            {
               _loc3_ = 1;
            }
            else if(param1.status == 1 && param1.myPrice >= param1.curPrice)
            {
               _loc3_ = 2;
            }
            else if(param1.status == 2)
            {
               _loc3_ = 3;
            }
            else
            {
               _loc3_ = 4;
            }
            m_mcRecordStatus.gotoAndStop(_loc3_);
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

