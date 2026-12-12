package ui.commonComponent
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import uiComponent.button.F_tabBar;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class CommonAnnounceTabPageSelfLoad extends CommonSubUI
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_subPageBtnDic:Dictionary;
      
      private var m_mcVec:Vector.<MovieClip>;
      
      private var m_mcSubPageHolder:MovieClip;
      
      private var m_currentIndex:int = 1;
      
      private var m_pageDic:Dictionary = new Dictionary();
      
      private var m_currentShowPage:int = -1;
      
      private var m_loadedPageArr:Array = [];
      
      public function CommonAnnounceTabPageSelfLoad(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function get mcVec() : Vector.<MovieClip>
      {
         return m_mcVec;
      }
      
      public function get currentIndex() : int
      {
         return m_currentIndex;
      }
      
      private function getSubPageVec(param1:int) : Vector.<SimpleButton>
      {
         if(!m_subPageBtnDic[param1])
         {
            m_subPageBtnDic[param1] = new Vector.<SimpleButton>();
         }
         return m_subPageBtnDic[param1];
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_mcVec = new Vector.<MovieClip>();
         m_subPageBtnDic = new Dictionary();
         var _loc1_:int = 1;
         m_mcSubPageHolder = m_content["fla_mcSubPageHolder"];
         while(m_content["fla_btn" + _loc1_])
         {
            m_tabBar.pushSimpleBtn(m_content["fla_btn" + _loc1_]);
            _loc1_++;
         }
         m_tabBar.addClickListener(onClickTab);
      }
      
      public function setTabVisible(param1:*, param2:*) : void
      {
         m_tabBar.setButtonVisible(param1,param2);
      }
      
      public function getSubPage(param1:int) : CommonSubUI
      {
         var _loc2_:CommonSubUI = null;
         if(m_pageDic[param1] == null)
         {
            if(param1 > 10)
            {
               param1 /= 10;
            }
            _loc2_ = abs_createSubPage(param1);
            if(_loc2_ == null)
            {
               throw Error("没有这种子页类型  " + param1);
            }
            _loc2_.visible = false;
            m_pageDic[param1] = _loc2_;
         }
         return m_pageDic[param1];
      }
      
      protected function abs_createSubPage(param1:int) : CommonSubUI
      {
         return null;
      }
      
      public function setTabPageIndex(param1:int) : void
      {
         m_tabBar.selectIndex = param1;
         showSubPage(param1);
      }
      
      private function onClickTab(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         m_currentIndex = _loc2_;
         showSubPage(m_currentIndex);
         dispatchEvent(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      public function updateSubPage(param1:int = -1) : void
      {
         var _loc2_:int = 0;
         if(param1 == -1)
         {
            _loc2_ = 0;
            while(_loc2_ < m_loadedPageArr.length)
            {
               m_loadedPageArr[_loc2_].readyToUpdate();
               _loc2_++;
            }
         }
         else
         {
            (getSubPage(param1) as CommonSubUI).readyToUpdate();
         }
      }
      
      public function showSubPage(param1:int) : void
      {
         var _loc2_:CommonSubUI = null;
         if(m_currentShowPage != param1)
         {
            if(m_currentShowPage != -1 && getSubPage(m_currentShowPage).content && m_content.contains(getSubPage(m_currentShowPage).content))
            {
               _loc2_ = getSubPage(m_currentShowPage);
               _loc2_.visible = false;
               _loc2_.abs_removeInit();
               m_mcSubPageHolder.removeChild(_loc2_.content);
            }
         }
         getSubPage(param1).addEventListener("complete",onPageComplete);
         getSubPage(param1).startLoad();
         m_currentShowPage = param1;
      }
      
      private function onPageComplete(param1:Event) : void
      {
         var _loc2_:CommonSubUI = param1.currentTarget as CommonSubUI;
         m_loadedPageArr.push(_loc2_);
         m_mcSubPageHolder.addChild(_loc2_.content);
         _loc2_.readyToUpdate();
         _loc2_.abs_addInit();
         _loc2_.visible = true;
      }
   }
}

