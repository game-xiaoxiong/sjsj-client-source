package ui.commonComponent
{
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import wx.core.UIComponent;
   
   public class CommonSwitchPage extends CommonSubUI
   {
      
      private var m_pageDic:Dictionary;
      
      private var m_currentPage:CommonSubUI;
      
      public function CommonSwitchPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_pageDic = new Dictionary();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      public function updatePage(param1:int) : void
      {
         getPage(param1).readyToUpdate();
      }
      
      protected function getPage(param1:int) : CommonSubUI
      {
         var _loc2_:CommonSubUI = null;
         var _loc3_:* = null;
         if(m_pageDic[param1] == null)
         {
            _loc2_ = abs_getCurSubUI(param1);
            m_pageDic[param1] = _loc2_;
         }
         return m_pageDic[param1] as CommonSubUI;
      }
      
      protected function abs_getCurSubUI(param1:int) : CommonSubUI
      {
         return null;
      }
      
      public function resetPageById(param1:int) : void
      {
         resetPage(getPage(param1));
      }
      
      private function resetPage(param1:CommonSubUI) : void
      {
         if(m_currentPage && m_currentPage != param1)
         {
            m_content.removeChild(m_currentPage.content);
            m_currentPage.abs_removeInit();
         }
         m_currentPage = param1;
         if(param1)
         {
            m_content.addChild(param1.content);
            param1.abs_addInit();
         }
      }
   }
}

