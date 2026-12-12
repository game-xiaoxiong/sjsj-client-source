package func.MieMieYear.ui
{
   import flash.display.DisplayObjectContainer;
   import func.MieMieYear.ui.subPage.MieMieYearSubExchange;
   import func.MieMieYear.ui.subPage.MieMieYearSubQiandao;
   import func.MieMieYear.ui.subPage.MieMieYearSubReward;
   import func.MieMieYear.ui.subPage.MieMieYearSubWusheng;
   import ui.commonComponent.CommonAnnounceTabPageSelfLoad;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class MieMieYearSubPageContainer extends CommonAnnounceTabPageSelfLoad
   {
      
      public static const SUBPAGE_WUSHENG:int = 1;
      
      public static const SUBPAGE_QIANDAO:int = 2;
      
      public static const SUBPAGE_YANGYANG:int = 3;
      
      public static const SUBPAGE_EXCHANGE:int = 4;
      
      public static const SUBPAGE_SPORTREWARD:int = 5;
      
      public function MieMieYearSubPageContainer(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         super.setTabVisible(1,false);
         super.setTabVisible(2,false);
         super.setTabVisible(3,false);
         super.setTabVisible(4,false);
         super.setTabVisible(5,false);
      }
      
      override protected function abs_createSubPage(param1:int) : CommonSubUI
      {
         switch(param1 - 1)
         {
            case 0:
               return new MieMieYearSubWusheng(null,m_parentPanel,param1);
            case 1:
               return new MieMieYearSubQiandao(null,m_parentPanel,param1);
            case 3:
               return new MieMieYearSubExchange(null,m_parentPanel,param1);
            case 4:
               return new MieMieYearSubReward(null,m_parentPanel,param1);
            default:
               return null;
         }
      }
   }
}

