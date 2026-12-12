package func.dragonVally.ui.dragonCamp
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.utils.getQualifiedClassName;
   import func.dragonVally.DragonVallyModule;
   import ui.prompt.PromptControl;
   import uiComponent.window.F_refreshWindow;
   
   public class DragonCampPanel extends F_refreshWindow
   {
      
      private var className:String;
      
      private var m_isNeedUpdate:Boolean;
      
      public function DragonCampPanel()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("DragonTrain_MainView_Mc") as MovieClip;
         super.createChildren();
         updateWhenShow();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["DragonTrain"];
         m_pageClass = [TabPageDragonCrack,TabPageTrainGame];
         m_pageNames = ["Yoca","Train"];
         className = getQualifiedClassName(this);
      }
      
      override public function show() : void
      {
         super.show();
         DragonVallyModule.getInstance().requestDragonData();
         if(m_loadCompleted)
         {
            updateWhenShow();
         }
      }
      
      public function readyToUpdateWhenMainData() : void
      {
         PromptControl.getInstance().debugText(className + " 主数据需要刷新");
         if(m_loadCompleted && Boolean(isPopUp))
         {
            updateWhenMainDataChange();
         }
         else
         {
            m_isNeedUpdate = true;
         }
      }
      
      protected function updateWhenShow() : void
      {
         if(m_isNeedUpdate)
         {
            updateWhenMainDataChange();
         }
      }
      
      private function updateWhenMainDataChange() : void
      {
         PromptControl.getInstance().debugText(className + " 主数据开始刷新...");
         refresh(1);
         refresh(2);
      }
      
      public function closeMainPanel() : void
      {
         this.hide();
      }
      
      public function afterCrackSuccess(param1:Boolean, param2:Array, param3:int, param4:int) : void
      {
         if(getPage(1))
         {
            (this.getPage(1) as TabPageDragonCrack).afterCrackSuccess(param1,param2,param3,param4);
         }
      }
   }
}

