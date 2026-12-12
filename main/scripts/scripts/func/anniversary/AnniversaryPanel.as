package func.anniversary
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import func.anniversary.GPPresent.AnniversaryGPPresentPanel;
   import func.anniversary.blessingWall.AnniversaryBlessingWallPanel;
   import func.anniversary.handBookTask.AnniversaryHandBookTaskPanel;
   import func.anniversary.puzzle.AnniversaryPuzzlePanel;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class AnniversaryPanel extends F_window
   {
      
      public static const PAGE_BLESSING_HALL:int = 1;
      
      public static const PAGE_HAND_BOOK:int = 2;
      
      public static const PAGE_PUZZLE:int = 3;
      
      public static const PAGE_GP_PRESENT:int = 4;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int = 1;
      
      private var m_blessingWall:AnniversaryBlessingWallPanel;
      
      private var m_handBookTask:AnniversaryHandBookTaskPanel;
      
      private var m_puzzle:AnniversaryPuzzlePanel;
      
      private var m_gpPresent:AnniversaryGPPresentPanel;
      
      public function AnniversaryPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["AnniversaryPanel"];
      }
      
      override public function show() : void
      {
         this.x = 70;
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_AniversaryPanel_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         this.m_blessingWall = new AnniversaryBlessingWallPanel(m_mainView["fla_mcBlessingWall"] as MovieClip);
         this.m_handBookTask = new AnniversaryHandBookTaskPanel(m_mainView["fla_mcHandBookTask"] as MovieClip);
         this.m_puzzle = new AnniversaryPuzzlePanel(m_mainView["fla_mcPuzzle"] as MovieClip);
         this.m_gpPresent = new AnniversaryGPPresentPanel(m_mainView["fla_mcGPPresent"] as MovieClip);
         this.m_tabBar = new F_tabBar();
         this.m_tabBar.pushSimpleBtn(m_mainView["fla_btnWall"] as SimpleButton);
         this.m_tabBar.pushSimpleBtn(m_mainView["fla_btnHandBook"] as SimpleButton);
         this.m_tabBar.pushSimpleBtn(m_mainView["fla_btnTaskReward"] as SimpleButton);
         this.m_tabBar.pushSimpleBtn(m_mainView["fla_btnGPPresent"] as SimpleButton);
         this.pushMovingObject(m_mainView["fla_mcGPPresent"]["fla_btnOpenGP"] as SimpleButton);
         m_tabBar.addEventListener("itemClick",onItemClick);
      }
      
      public function setPage(param1:int) : void
      {
         if(m_currentPage != param1)
         {
            m_currentPage = param1;
            this.refresh();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.refresh();
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               this.m_gpPresent.visible = false;
               this.m_blessingWall.visible = true;
               this.m_handBookTask.visible = false;
               this.m_puzzle.visible = false;
               this.m_blessingWall.refresh(param1);
               break;
            case 1:
               this.m_gpPresent.visible = false;
               this.m_blessingWall.visible = false;
               this.m_handBookTask.visible = true;
               this.m_puzzle.visible = false;
               this.m_handBookTask.refresh(param1);
               break;
            case 2:
               this.m_gpPresent.visible = false;
               this.m_blessingWall.visible = false;
               this.m_handBookTask.visible = false;
               this.m_puzzle.visible = true;
               this.m_puzzle.refresh(param1);
               break;
            case 3:
               this.m_gpPresent.visible = true;
               this.m_blessingWall.visible = false;
               this.m_handBookTask.visible = false;
               this.m_puzzle.visible = false;
               this.m_gpPresent.refresh(param1);
         }
      }
      
      override public function windowClose() : void
      {
         AnniversaryModule.getInstance().closePanel();
      }
   }
}

