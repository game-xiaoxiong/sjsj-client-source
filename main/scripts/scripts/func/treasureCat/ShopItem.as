package func.treasureCat
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ShopItem extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_txtName:F_label;
      
      private var m_txtPrice:F_label;
      
      private var m_txtLimit:F_label;
      
      private var m_mcType:MovieClip;
      
      private var m_data:Object;
      
      private var m_arr:Array;
      
      private var m_id:int;
      
      private var m_name:String;
      
      private var m_price:int;
      
      private var m_mallId:int;
      
      private var m_hadBuyNum:int;
      
      private var m_limit:int;
      
      private var m_addCount:int = 0;
      
      public function ShopItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_rewardGrid"]);
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtPrice = new F_label(m_content["fla_txtPrice"]);
         m_txtLimit = new F_label(m_content["fla_txtLimit"]);
         m_mcType = m_content["fla_mcCostType"];
         m_mcType.gotoAndStop(1);
         m_btnAdd = m_content["fla_btnAdd"] as SimpleButton;
         this.m_btnAdd.addEventListener("click",clickAdd);
      }
      
      private function clickAdd(param1:MouseEvent) : void
      {
         TreasureCatSend.requestAdd(m_id,1);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         var _loc3_:MallData = null;
         m_data = param1;
         m_hadBuyNum = param2;
         if(param1)
         {
            m_id = int(param1["Id"]);
            m_name = param1["ItemName"];
            m_mallId = int(param1["MallId"]);
            m_limit = int(param1["Limit"]);
            _loc3_ = MallDataControl.getInstance().getMallDataByIndex(m_mallId);
            if(_loc3_ != null)
            {
               m_grid.addOrUpdateIconByPropId(_loc3_.prop.id);
               m_grid.setForceIconText(_loc3_.curHeapNum);
               m_price = _loc3_.price;
               m_txtPrice.text = _loc3_.price;
            }
            m_txtName.text = m_name;
            m_txtLimit.text = "限购:" + m_hadBuyNum + "/" + m_limit;
            m_btnAdd.mouseEnabled = m_hadBuyNum < m_limit;
            if(m_hadBuyNum < m_limit)
            {
               m_btnAdd.filters = [];
            }
            else
            {
               m_btnAdd.filters = F_button.FILTER_GREY_COLOR;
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

