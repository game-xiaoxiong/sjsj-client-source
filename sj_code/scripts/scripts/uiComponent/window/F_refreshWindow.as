package uiComponent.window
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import uiComponent.button.F_tabBar;
   import uiComponent.myInterface.IWindowPage;
   import wx.events.ItemClickEvent;
   
   public class F_refreshWindow extends F_window
   {
      
      protected var m_curPage:int = 1;
      
      protected var m_tabBar:F_tabBar;
      
      protected var m_pageArr:Array = [];
      
      protected var m_refreshMarkArr:Array = [];
      
      protected var m_pageClass:Array;
      
      protected var m_pageNames:Array;
      
      public function F_refreshWindow(param1:MovieClip = null)
      {
         super(param1);
      }
      
      public function getPage(param1:int) : WindowPage
      {
         if(this.m_pageArr == null)
         {
            return null;
         }
         return this.m_pageArr[param1] as WindowPage;
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         this.m_tabBar = new F_tabBar();
         this.m_pageArr = [];
         if(Boolean(this.m_pageNames) && Boolean(this.m_pageClass))
         {
            _loc1_ = int(this.m_pageNames.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = this.m_pageNames[_loc2_];
               this.m_tabBar.pushSimpleBtn(m_mainView["fla_btn" + _loc3_] as SimpleButton);
               _loc4_ = this.m_pageClass[_loc2_];
               this.m_pageArr[_loc2_ + 1] = new _loc4_(m_mainView["fla_mc" + _loc3_] as MovieClip,_loc2_ + 1);
               (this.m_pageArr[_loc2_ + 1] as WindowPage).hide = this.hide;
               this.m_refreshMarkArr[_loc2_ + 1] = 1;
               _loc2_++;
            }
         }
         super.createChildren();
         this.addInit();
         this.switchTab(this.m_curPage);
      }
      
      override public function show() : void
      {
         super.show();
         if(m_loadCompleted)
         {
            this.addInit();
            this.checkToRefresh();
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_loadCompleted)
         {
            this.removeInit();
         }
      }
      
      protected function addInit() : void
      {
         var _loc1_:IWindowPage = null;
         this.m_tabBar.addEventListener(ItemClickEvent.ITEM_CLICK,this.onItemClick);
         for each(_loc1_ in this.m_pageArr)
         {
            _loc1_.addInit();
         }
      }
      
      protected function removeInit() : void
      {
         var _loc1_:IWindowPage = null;
         this.m_tabBar.removeEventListener(ItemClickEvent.ITEM_CLICK,this.onItemClick);
         for each(_loc1_ in this.m_pageArr)
         {
            _loc1_.removeInit();
         }
      }
      
      protected function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_curPage = param1.index;
         this.switchTab(this.m_curPage);
      }
      
      protected function switchTab(param1:int) : void
      {
         var _loc2_:IWindowPage = null;
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(param1);
         for each(_loc2_ in this.m_pageArr)
         {
            if(_loc2_.index == param1)
            {
               _loc2_.visible = true;
               _loc2_.switchToPage();
            }
            else
            {
               _loc2_.visible = false;
            }
         }
         this.checkToRefresh();
      }
      
      public function openToPage(param1:int) : void
      {
         if(this.m_curPage == param1)
         {
            return;
         }
         this.m_curPage = param1;
         if(m_loadCompleted)
         {
            this.switchTab(this.m_curPage);
         }
      }
      
      public function get curPage() : int
      {
         return this.m_curPage;
      }
      
      public function refresh(param1:int, param2:int = 1) : void
      {
         this.m_refreshMarkArr[param1] = param2;
         if(this.m_loadCompleted && this.isPopUp && param1 == this.m_curPage)
         {
            this.addEventListener(Event.ENTER_FRAME,this.onFrame);
         }
      }
      
      protected function checkToRefresh() : void
      {
         var _loc1_:int = int(this.m_refreshMarkArr[this.m_curPage]);
         if(_loc1_ > 0)
         {
            this.addEventListener(Event.ENTER_FRAME,this.onFrame);
         }
      }
      
      protected function onFrame(param1:Event) : void
      {
         this.removeEventListener(Event.ENTER_FRAME,this.onFrame);
         this.refreshPage(this.m_curPage);
      }
      
      public function updateAllPage() : void
      {
         var _loc1_:int = int(this.m_pageNames.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.m_refreshMarkArr[_loc2_ + 1] = 1;
            _loc2_++;
         }
         this.checkToRefresh();
      }
      
      protected function refreshPage(param1:int, param2:int = 0) : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         var _loc3_:IWindowPage = this.m_pageArr[param1];
         if(!_loc3_)
         {
            return;
         }
         if(param2 > 0)
         {
            _loc3_.refresh(param2);
         }
         else
         {
            _loc3_.refresh(this.m_refreshMarkArr[param1]);
         }
         this.m_refreshMarkArr[param1] = 0;
      }
      
      override public function playAllMovieClips() : void
      {
         var _loc1_:IWindowPage = null;
         super.playAllMovieClips();
         for each(_loc1_ in this.m_pageArr)
         {
            _loc1_.playAllMovieClips();
         }
      }
      
      override public function stopAllMovieClips2() : void
      {
         var _loc1_:IWindowPage = null;
         super.stopAllMovieClips2();
         for each(_loc1_ in this.m_pageArr)
         {
            _loc1_.stopAllMovieClips();
         }
      }
   }
}

