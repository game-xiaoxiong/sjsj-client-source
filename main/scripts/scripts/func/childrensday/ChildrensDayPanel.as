package func.childrensday
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import func.childrensday.fashion.FashionAdvertisementPanel;
   import func.childrensday.makeZongzi.MakeZongziPanel;
   import func.childrensday.river.RiverPanel;
   import func.childrensday.taotie.TaotiePanel;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class ChildrensDayPanel extends F_window
   {
      
      private var m_makeZongzi:MakeZongziPanel;
      
      private var m_taotie:TaotiePanel;
      
      private var m_river:RiverPanel;
      
      private var m_fashion:FashionAdvertisementPanel;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int = -1;
      
      public function ChildrensDayPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["ChildrensDayPanel"];
      }
      
      override public function show() : void
      {
         this.x = 160;
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ChildrensDayPanel_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         m_makeZongzi = new MakeZongziPanel(m_mainView["fla_mcMakeZongzi"] as MovieClip);
         m_taotie = new TaotiePanel(m_mainView["fla_mcTaotie"] as MovieClip);
         m_river = new RiverPanel(m_mainView["fla_mcRiver"] as MovieClip);
         m_fashion = new FashionAdvertisementPanel(m_mainView["fla_mcFashion"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnMakeZongzi"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnRiver"] as SimpleButton);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnFashion"] as SimpleButton);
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
      
      public function reset() : void
      {
         this.m_makeZongzi.reset();
         m_currentPage = 1;
         this.m_river.visible = false;
      }
      
      public function receiveMakeZongziComplete(param1:int) : void
      {
         this.m_makeZongzi.receiveMakeZongziComplete(param1);
      }
      
      public function refresh() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               this.m_makeZongzi.visible = true;
               this.m_taotie.visible = false;
               this.m_river.visible = false;
               this.m_fashion.visible = false;
               this.m_makeZongzi.refresh();
               break;
            case 1:
               this.m_taotie.visible = false;
               this.m_makeZongzi.visible = false;
               this.m_river.visible = true;
               this.m_fashion.visible = false;
               this.m_river.refresh();
               break;
            case 2:
               this.m_taotie.visible = false;
               this.m_makeZongzi.visible = false;
               this.m_river.visible = false;
               this.m_fashion.visible = true;
               this.m_fashion.refresh();
         }
      }
      
      public function startMakeMovie() : void
      {
         this.m_makeZongzi.startMakeMovie();
      }
      
      override public function hide() : void
      {
         this.reset();
         super.hide();
      }
   }
}

