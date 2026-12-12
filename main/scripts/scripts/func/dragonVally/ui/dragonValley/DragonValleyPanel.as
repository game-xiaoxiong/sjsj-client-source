package func.dragonVally.ui.dragonValley
{
   import cfg.Global;
   import control.catchAnything.CatchItemModule;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.utils.getQualifiedClassName;
   import func.dragonVally.DragonVallyModule;
   import func.dragonVally.ui.dragonValley.dragonMedal.TabPageDragonMedal;
   import ui.prompt.PromptControl;
   import uiComponent.window.F_refreshWindow;
   
   public class DragonValleyPanel extends F_refreshWindow
   {
      
      public static const PAGE_DRAGONKILL:int = 1;
      
      public static const PAGE_DRAGONTRAIN:int = 2;
      
      public static const PAGE_CITY:int = 3;
      
      private var className:String;
      
      private var m_isNeedUpdate:Boolean = false;
      
      private var m_mcDialog:DragonDialogUI;
      
      private var m_btn2:SimpleButton;
      
      public function DragonValleyPanel()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("DragonValley_MainView_Mc") as MovieClip;
         m_mcDialog = new DragonDialogUI(m_mainView["fla_mcDragonKill"]["fla_mcDialog"]);
         pushMovingObject(m_mainView["fla_mcBackGround"]);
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
         m_resourceList = ["DragonValley"];
         m_pageClass = [TabPageDragonKill,TabPageDragonTrain,TabPageDragonMedal,TabPageDragonValley];
         m_pageNames = ["DragonKill","DragonTrain","DragonMedal","DragonCity"];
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
         PromptControl.getInstance().debugText(className + " 主数据需要刷新...");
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
         m_mcDialog.hideDialog();
         CatchItemModule.getInstance().updateCatchItem(1);
         if(m_isNeedUpdate)
         {
            updateWhenMainDataChange();
         }
      }
      
      private function updateWhenMainDataChange() : void
      {
         refresh(1);
         refresh(3);
      }
      
      public function openDialog(param1:int) : void
      {
         m_mcDialog.openDialog(param1);
      }
      
      public function closeMainPanel() : void
      {
         this.hide();
      }
   }
}

