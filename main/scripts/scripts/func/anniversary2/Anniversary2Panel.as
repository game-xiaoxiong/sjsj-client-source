package func.anniversary2
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.anniversary2.history.HistoryTask;
   import func.anniversary2.latern.KongmingLatern;
   import func.anniversary2.specialmall.SpecialMall;
   import func.sportsPrize.closingSpeech.ClosingSpeech;
   import uiComponent.window.F_refreshWindow;
   import wx.events.ItemClickEvent;
   
   public class Anniversary2Panel extends F_refreshWindow
   {
      
      private var m_mcBg:MovieClip;
      
      private var m_isOver:Boolean;
      
      public function Anniversary2Panel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["Aniversary2023","BlessingWall"];
         m_pageClass = [ClosingSpeech,KongmingLatern,HistoryTask,SpecialMall];
         m_pageNames = ["ClosingSpeech","Latern","SJHistory","SpecialMall"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Anniversary_MainView") as MovieClip;
         m_mcBg = m_mainView["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         super.createChildren();
         if(m_tabBar)
         {
            m_tabBar.setButtonEnable(1,true);
            m_tabBar.setButtonEnable(2,true);
            m_tabBar.setButtonEnable(3,false);
            m_tabBar.setButtonEnable(4,false);
            m_tabBar.addEventListener("itemClick",onTabBarClick);
         }
      }
      
      private function onTabBarClick(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         this.m_mcBg.gotoAndStop(_loc2_);
      }
      
      override public function show() : void
      {
         super.show();
         if(m_tabBar)
         {
            m_tabBar.setButtonEnable(1,!m_isOver);
            m_tabBar.setButtonEnable(2,true);
            m_tabBar.setButtonEnable(3,false);
            m_tabBar.setButtonEnable(4,false);
         }
      }
   }
}

