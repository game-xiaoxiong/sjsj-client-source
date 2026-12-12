package func.MieMieYear.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import func.MieMieYear.MieMieYearControl;
   import func.weddingSnow.ui.snowIsland.WeddingExchangeItem;
   import func.yecha.data.YechaExchangeConfigData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class MieMieYearSubExchange extends CommonSubUI
   {
      
      private var m_txtOwn:TextField;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_weddingExchangeItem:WeddingExchangeItem;
      
      private var m_grid:F_absGrid;
      
      private var m_indexCount:int = 0;
      
      public function MieMieYearSubExchange(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:WeddingExchangeItem = null;
         super.abs_initChildrenName();
         var _loc2_:int = 1;
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         while(m_content["fla_mcItem" + _loc2_])
         {
            _loc1_ = new WeddingExchangeItem(m_content["fla_mcItem" + _loc2_],m_parentPanel,_loc2_);
            _loc1_.funcData = MieMieYearControl.getInstance().dataExchange;
            m_pageControl.pushPageItem(_loc1_);
            _loc2_++;
         }
         m_weddingExchangeItem = new WeddingExchangeItem(m_content["fla_mcItem0"],m_parentPanel,0);
         m_weddingExchangeItem.funcData = MieMieYearControl.getInstance().dataExchange;
         m_txtOwn = m_content["fla_txtOwn"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid.addOrUpdateIconByPropId(22056);
      }
      
      override public function abs_addInit() : void
      {
         super.abs_addInit();
      }
      
      override public function abs_removeInit() : void
      {
         super.abs_removeInit();
      }
      
      private function changePoster() : void
      {
         m_indexCount = m_indexCount + 1;
         if(m_indexCount >= 3)
         {
            m_indexCount = 0;
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "MieMieYearSub_4";
         m_className = "MieMieYearSub_4_Mc";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_pageControl.dataLength = YechaExchangeConfigData.getInstance().getDicLength();
         m_pageControl.abs_update();
         m_weddingExchangeItem.abs_update();
         m_txtOwn.text = MieMieYearControl.getInstance().getItemNum(22056).toString();
      }
   }
}

