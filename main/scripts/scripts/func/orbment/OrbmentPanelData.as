package func.orbment
{
   public class OrbmentPanelData
   {
      
      public var slotId:int;
      
      private var m_currentShowType:int = 1;
      
      private var m_currentSynthPage:int;
      
      private var m_synthMaxPage:int;
      
      private var m_synthSelected:int;
      
      private var m_nowSynthId:int;
      
      private var m_synthKind:int;
      
      private var m_inlayKind:int;
      
      private var m_inlayMaxPage:int;
      
      private var m_inlaySelected:int;
      
      private var m_currentInlayPage:int;
      
      private var m_isSetItem:Boolean;
      
      public function OrbmentPanelData()
      {
         super();
         this.checkSynthMaxPage();
      }
      
      public function set currentShowType(param1:int) : void
      {
         this.m_currentShowType = param1;
         this.m_synthSelected = 0;
         this.m_inlaySelected = 0;
      }
      
      public function get currentShowType() : int
      {
         return this.m_currentShowType;
      }
      
      public function changeSynthPage(param1:int) : void
      {
         var _loc2_:int = 0;
         this.m_currentSynthPage += param1;
         if(this.m_currentSynthPage < 1)
         {
            this.m_currentSynthPage = 1;
         }
         if(this.m_currentSynthPage > this.m_synthMaxPage)
         {
            this.m_currentSynthPage = this.m_synthMaxPage;
         }
         if(_loc2_ != this.m_currentSynthPage)
         {
            this.m_synthSelected = 0;
         }
      }
      
      public function checkSynthMaxPage() : void
      {
         this.m_synthMaxPage = (OrbmentConfig.getInstance().getOrbmentSynthLength(this.m_synthKind) + 9) / 10;
         if(this.m_synthMaxPage == 0)
         {
            this.m_synthMaxPage = 1;
         }
         if(this.m_currentSynthPage < 1)
         {
            this.m_currentSynthPage = 1;
         }
         if(this.m_currentSynthPage > this.m_synthMaxPage)
         {
            this.m_currentSynthPage = this.m_synthMaxPage;
         }
      }
      
      public function get currentSynthPage() : int
      {
         return this.m_currentSynthPage;
      }
      
      public function get synthMaxPage() : int
      {
         return this.m_synthMaxPage;
      }
      
      public function get synthSelected() : int
      {
         return this.m_synthSelected;
      }
      
      public function set synthSelected(param1:int) : void
      {
         this.m_synthSelected = param1;
      }
      
      public function get nowSynthId() : int
      {
         return this.m_nowSynthId;
      }
      
      public function set nowSynthId(param1:int) : void
      {
         this.m_nowSynthId = param1;
      }
      
      public function get isSetItem() : Boolean
      {
         return this.m_isSetItem;
      }
      
      public function set isSetItem(param1:Boolean) : void
      {
         this.m_isSetItem = param1;
      }
      
      public function set synthKind(param1:int) : void
      {
         m_synthKind = param1;
         this.m_currentSynthPage = 1;
         this.checkSynthMaxPage();
         this.m_synthSelected = 0;
      }
      
      public function get synthKind() : int
      {
         return m_synthKind;
      }
      
      public function checkInlayMaxPage() : void
      {
         var _loc1_:int = OrbmentModule.getInstance().getStoneCountByType(this.m_inlayKind);
         this.m_inlayMaxPage = (_loc1_ + 9 - 1) / 9;
         if(this.m_inlayMaxPage == 0)
         {
            this.m_inlayMaxPage = 1;
         }
         this.changeInlayPage(this.m_currentInlayPage);
      }
      
      public function changeInlayPage(param1:int) : void
      {
         if(param1 > this.m_inlayMaxPage)
         {
            param1 = this.m_inlayMaxPage;
         }
         if(param1 < 1)
         {
            param1 = 1;
         }
         m_currentInlayPage = param1;
      }
      
      public function get currentInlayPage() : int
      {
         return this.m_currentInlayPage;
      }
      
      public function get inlayMaxPage() : int
      {
         return this.m_inlayMaxPage;
      }
      
      public function set inlayKind(param1:int) : void
      {
         this.m_inlayKind = param1;
         this.checkInlayMaxPage();
      }
      
      public function get inlayKind() : int
      {
         return this.m_inlayKind;
      }
      
      public function set inlaySelected(param1:int) : void
      {
         this.m_inlaySelected = param1;
      }
      
      public function get inlaySelected() : int
      {
         return this.m_inlaySelected;
      }
   }
}

