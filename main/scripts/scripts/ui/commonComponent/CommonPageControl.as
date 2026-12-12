package ui.commonComponent
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import wx.core.UIComponent;
   
   public class CommonPageControl extends CommonSubUI
   {
      
      private var m_pageItemVec:Vector.<CommonSubUI>;
      
      private var m_curPage:int;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPage:TextField;
      
      private var m_dataLength:int;
      
      private var m_args:*;
      
      public function CommonPageControl(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function set dataLength(param1:int) : void
      {
         m_dataLength = param1;
      }
      
      public function get curPage() : int
      {
         return m_curPage;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnPrePage = m_content["fla_btnPrePage"];
         m_btnNextPage = m_content["fla_btnNextPage"];
         m_txtPage = m_content["fla_textPageNum"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_pageItemVec = new Vector.<CommonSubUI>();
      }
      
      public function pushPageItem(param1:CommonSubUI) : void
      {
         m_pageItemVec.push(param1);
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         updateItemsByPage(--m_curPage);
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         updateItemsByPage(++m_curPage);
      }
      
      private function updateItemsByPage(param1:int) : void
      {
         var _loc4_:int = 0;
         dispatchEvent(new Event("change"));
         var _loc5_:int = int(m_pageItemVec.length);
         var _loc3_:int = Math.ceil(m_dataLength / _loc5_);
         if(_loc3_ == 0)
         {
            _loc3_ = 1;
         }
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(param1 > _loc3_)
         {
            param1 = _loc3_;
         }
         m_curPage = param1;
         m_txtPage.text = param1 + "/" + _loc3_;
         var _loc2_:int = (param1 - 1) * _loc5_;
         _loc4_ = _loc2_;
         while(_loc4_ < _loc2_ + _loc5_)
         {
            m_pageItemVec[_loc4_ - _loc2_].cfgIndex = _loc4_ + 1;
            m_pageItemVec[_loc4_ - _loc2_].readyToUpdate(m_args);
            _loc4_++;
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         updateItemsByPage(m_curPage);
      }
      
      override public function readyToUpdate(... rest) : void
      {
         m_args = rest;
         super.readyToUpdate(rest);
         updateItemsByPage(m_curPage);
      }
   }
}

