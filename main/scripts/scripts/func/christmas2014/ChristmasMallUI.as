package func.christmas2014
{
   import control.mall.DiscountMallData;
   import control.mall.MallDataControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class ChristmasMallUI extends CommonSubUI
   {
      
      private var m_mcSold:MovieClip;
      
      private var m_mcSock:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnFree:SimpleButton;
      
      private var m_groupId:int = 1;
      
      private var m_dataItem:DiscountMallData;
      
      public function ChristmasMallUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcSold = m_content["fla_mcSold"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_btnBuy = m_content["fla_btnBuy"];
         m_btnFree = m_content["fla_btnFree"];
         m_btnBuy.addEventListener("click",onBuyClick);
         m_btnFree.addEventListener("click",onBuyClick1);
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyItemWindowByIndex(m_dataItem.mallData.index);
      }
      
      private function onBuyClick1(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyItemWindowByIndex(m_dataItem.mallData.index);
      }
      
      override public function readyToUpdate(... rest) : void
      {
         m_groupId = rest[0];
         super.readyToUpdate(rest);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:DiscountMallData = null;
         super.abs_update();
         var _loc4_:int = m_groupId;
         var _loc1_:Vector.<DiscountMallData> = MallDataControl.getInstance().getSeasonDiscountArr(_loc4_);
         var _loc3_:Vector.<DiscountMallData> = _loc1_;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length - _loc5_ - 1)
            {
               if(_loc3_[_loc6_].mallData.index > _loc3_[_loc6_ + 1].mallData.index)
               {
                  _loc2_ = _loc3_[_loc6_];
                  _loc3_[_loc6_] = _loc3_[_loc6_ + 1];
                  _loc3_[_loc6_ + 1] = _loc2_;
               }
               _loc6_++;
            }
            _loc5_++;
         }
         if(m_cfgIndex - 1 >= _loc1_.length)
         {
            m_content.visible = false;
            m_dataItem = null;
            return;
         }
         m_content.visible = true;
         var _loc7_:DiscountMallData;
         m_dataItem = _loc7_ = _loc1_[m_cfgIndex - 1];
         m_mcSold.visible = MallDataControl.getInstance().getSpecialBuyCnt(m_dataItem.mallData.index) >= m_dataItem.buyLimit;
         m_btnBuy.visible = !m_mcSold.visible;
         m_btnFree.visible = _loc7_.mallData.price <= 0;
         if(MallDataControl.getInstance().getSpecialBuyCnt(m_dataItem.mallData.index) >= m_dataItem.buyLimit)
         {
            m_btnFree.visible = false;
         }
         m_grid.addOrUpdateIcon(_loc7_.mallData.prop);
      }
   }
}

