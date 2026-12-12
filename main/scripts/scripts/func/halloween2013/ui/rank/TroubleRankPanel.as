package func.halloween2013.ui.rank
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.kingdom.KingdomModule;
   import func.kingdom.donateRank.KingdomDonateControl;
   import uiComponent.movieClip.F_page;
   import uiComponent.window.F_window;
   
   public class TroubleRankPanel extends F_window
   {
      
      private const ITEM_NUM:int = 5;
      
      private var m_page:F_page;
      
      private var m_donateVec:Vector.<TroubleRankItem>;
      
      public function TroubleRankPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["HalloweenRank"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("HalloweenRank_Panel_Mc") as MovieClip;
         this.x = (1000 - m_mainView.width) / 2;
         this.y = (560 - m_mainView.height) / 2;
         m_donateVec = new Vector.<TroubleRankItem>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_donateVec.push(new TroubleRankItem(m_mainView["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_page = new F_page(m_mainView["fla_mcPage"] as MovieClip);
         m_page.maxPage = 1;
         m_page.addEventListener("change",onPageChange);
         super.createChildren();
         updateWhenFirstShow();
         this.update();
      }
      
      private function updateWhenFirstShow() : void
      {
         KingdomModule.getInstance().requestAllData();
      }
      
      private function onPageChange(param1:Event) : void
      {
         this.refreshPage();
      }
      
      override public function show() : void
      {
         super.show();
         updateWhenShow();
         this.update();
      }
      
      private function updateWhenShow() : void
      {
         KingdomModule.getInstance().requestAllData();
      }
      
      public function update() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         var _loc1_:int = (KingdomDonateControl.getInstance().getDonateListLength() + 5 - 1) / 5;
         m_page.maxPage = _loc1_;
         this.refreshPage();
      }
      
      private function refreshPage() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            this.m_donateVec[_loc1_].update((m_page.currentPage - 1) * 5 + _loc1_);
            _loc1_++;
         }
      }
   }
}

