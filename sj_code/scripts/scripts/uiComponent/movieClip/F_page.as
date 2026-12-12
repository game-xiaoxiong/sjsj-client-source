package uiComponent.movieClip
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class F_page extends EventDispatcher
   {
      
      private var m_currentPage:int = 0;
      
      private var m_maxPage:int = 0;
      
      private var m_content:MovieClip;
      
      private var m_pageUp:SimpleButton;
      
      private var m_pageDown:SimpleButton;
      
      private var m_page:F_label;
      
      private var m_rollAround:Boolean;
      
      public function F_page(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         this.m_pageDown = this.m_content["fla_btnPageDown"];
         this.m_pageUp = this.m_content["fla_btnPageUp"];
         if(Boolean(this.m_content["fla_textPage"]))
         {
            this.m_page = new F_label(this.m_content["fla_textPage"] as TextField);
         }
         if(Boolean(this.m_pageDown))
         {
            this.m_pageDown.addEventListener(MouseEvent.CLICK,this.onPageDown);
         }
         if(Boolean(this.m_pageUp))
         {
            this.m_pageUp.addEventListener(MouseEvent.CLICK,this.onPageUp);
         }
         this.m_maxPage = 1;
         this.changePage(1);
      }
      
      public function set rollAround(param1:Boolean) : void
      {
         this.m_rollAround = param1;
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         var _loc2_:int = this.m_currentPage - 1;
         if(_loc2_ <= 0)
         {
            if(!this.m_rollAround)
            {
               _loc2_ = 1;
            }
            else
            {
               _loc2_ = this.m_maxPage;
            }
         }
         this.changePage(_loc2_);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         var _loc2_:int = this.m_currentPage + 1;
         if(_loc2_ > this.m_maxPage)
         {
            if(!this.m_rollAround)
            {
               _loc2_ = this.m_maxPage;
            }
            else
            {
               _loc2_ = 1;
            }
         }
         this.changePage(_loc2_);
      }
      
      public function changePage(param1:int) : void
      {
         if(this.m_currentPage != param1)
         {
            this.m_currentPage = param1;
            this.dispatchEvent(new Event(Event.CHANGE));
         }
         if(Boolean(this.m_page))
         {
            this.m_page.text = this.m_currentPage + "/" + this.m_maxPage;
         }
      }
      
      public function changePageWithoutDispatchEvent(param1:int) : void
      {
         if(this.m_currentPage != param1)
         {
            this.m_currentPage = param1;
         }
         if(Boolean(this.m_page))
         {
            this.m_page.text = this.m_currentPage + "/" + this.m_maxPage;
         }
      }
      
      public function set maxPage(param1:int) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         this.m_maxPage = param1;
         var _loc2_:int = this.m_currentPage;
         if(_loc2_ > this.m_maxPage)
         {
            _loc2_ = this.m_maxPage;
         }
         this.changePage(_loc2_);
      }
      
      public function get maxPage() : int
      {
         return this.m_maxPage;
      }
      
      public function get currentPage() : int
      {
         return this.m_currentPage;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

