package newFunc.auction
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import ui.properties.TypeSetting;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   import wx.core.UIComponent;
   
   public class AuctionRecordGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_mcStatus:MovieClip;
      
      private var m_mcType:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_txtPrice:F_label;
      
      private var m_data:AuctionDetailData;
      
      private var m_xmlData:AuctionGoodsXmlData;
      
      public function AuctionRecordGrid(param1:int, param2:MovieClip)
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
         m_mcType = m_content["fla_mcType"];
         m_mcType.gotoAndStop(1);
         m_grid = new F_absGrid(1,m_content["fla_mcGrid"]);
      }
      
      public function setData(param1:AuctionDetailData) : void
      {
         var _loc2_:PropBaseData = null;
         m_data = param1;
         if(param1)
         {
            m_xmlData = AuctionControl.getInstance().auctionGoodsDic.getValue(param1.goodsId);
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
            this.m_txtCount.text = "数量：" + m_xmlData.itemCount;
            this.m_txtPrice.text = param1.buyPrice.toString();
            this.m_txtName.htmlText = TypeSetting.nameQuality(m_xmlData.name,_loc2_.quality);
            this.m_mcStatus.gotoAndStop(param1.status);
            if(param1.buyTime > 0)
            {
               this.m_txtTime.text = DateManage.getInstance().getDateFull(new Date(param1.buyTime * 1000));
            }
            else
            {
               this.m_txtTime.text = "";
            }
            if(m_data.type == 1 || m_data.type == 2)
            {
               m_mcType.visible = true;
               m_mcType.gotoAndStop(m_data.type);
            }
            else
            {
               m_mcType.visible = false;
            }
            if(param1.status == 4)
            {
               m_mcType.visible = false;
            }
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

