package func.weddingSnow.ui.snowIsland
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import func.weddingSnow.WeddingSnowControl;
   import func.weddingSnow.data.WeddingExchangeConfigData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class WeddingExchangeSub1 extends CommonSubUI
   {
      
      private var m_txtOwn:TextField;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_weddingExchangeItem:WeddingExchangeItem;
      
      private var m_grid:F_absGrid;
      
      public function WeddingExchangeSub1(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         var _loc1_:int = 1;
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         while(m_content["fla_mcItem" + _loc1_])
         {
            m_pageControl.pushPageItem(new WeddingExchangeItem(m_content["fla_mcItem" + _loc1_],m_parentPanel,_loc1_));
            _loc1_++;
         }
         m_weddingExchangeItem = new WeddingExchangeItem(m_content["fla_mcItem0"],m_parentPanel,0);
         m_txtOwn = m_content["fla_txtOwn"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid.addOrUpdateIconByPropId(18116);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_pageControl.dataLength = WeddingExchangeConfigData.getInstance().getDicLength() - 1;
         m_pageControl.abs_update();
         m_weddingExchangeItem.abs_update();
         m_txtOwn.text = WeddingSnowControl.getInstance().getItemCnt(18116).toString();
      }
   }
}

