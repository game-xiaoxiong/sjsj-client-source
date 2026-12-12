package func.chengong
{
   import cfg.Global;
   import flash.display.MovieClip;
   import uiComponent.window.F_refreshWindow;
   
   public class ChenGongPanel extends F_refreshWindow
   {
      
      private var m_time:int;
      
      public function ChenGongPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["ChenGongChangeUI"];
         m_pageClass = [ChenGongMemory,ChenGongLightning];
         m_pageNames = ["ChenGongMemory","ChenGongLightning"];
         this.x = 15;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_ChenGongChange_MainView") as MovieClip;
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      public function goToSec() : void
      {
         this.m_tabBar.setButtonEnable(2,true);
         this.m_tabBar.selectIndex = 2;
      }
      
      public function onCloseBattleChoose() : void
      {
         var _loc1_:ChenGongLightning = this.getPage(2) as ChenGongLightning;
         if(_loc1_)
         {
            _loc1_.onCloseBattleChoose();
         }
      }
      
      override protected function addInit() : void
      {
         super.addInit();
         if(m_tabBar)
         {
            this.m_tabBar.setButtonEnable(1,true);
            this.m_tabBar.selectIndex = 2;
         }
      }
      
      public function refreshPage2Btn(param1:int) : void
      {
         m_time += param1;
         if(m_time < 1500)
         {
            return;
         }
         m_time = 0;
         var _loc2_:ChenGongLightning = this.getPage(2) as ChenGongLightning;
         if(_loc2_)
         {
            _loc2_.updateEnterPassBtn();
         }
      }
   }
}

