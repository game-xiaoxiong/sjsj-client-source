package ui.commonComponent
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import uiComponent.button.F_tabBar;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class CommonAnnounceTabPage extends CommonSubUI
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_subPageBtnDic:Dictionary;
      
      private var m_mcVec:Vector.<MovieClip>;
      
      private var m_currentIndex:int = 1;
      
      public function CommonAnnounceTabPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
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
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_mcVec = new Vector.<MovieClip>();
         m_subPageBtnDic = new Dictionary();
         var _loc1_:int = 1;
         while(m_content["fla_mc" + _loc1_])
         {
            m_mcVec.push(m_content["fla_mc" + _loc1_]);
            _loc2_ = 1;
            while(m_mcVec[_loc1_ - 1]["fla_btn" + _loc2_])
            {
               getSubPageVec(_loc1_).push(m_mcVec[_loc1_ - 1]["fla_btn" + _loc2_]);
               getSubPageVec(_loc1_)[_loc2_ - 1].addEventListener("click",onMouseClick);
               _loc2_++;
            }
            m_tabBar.pushSimpleBtn(m_content["fla_btn" + _loc1_]);
            _loc1_++;
         }
         m_tabBar.addClickListener(onClickTab);
      }
      
      public function getSubPage(param1:int) : MovieClip
      {
         return m_content["fla_mc" + param1];
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:int = getSubPageVec(m_currentIndex).indexOf(_loc2_);
         dispatchEvent(new TabPageClickEvent("CLICK",m_currentIndex * 10 + _loc3_ + 1));
      }
      
      public function setTabPageIndex(param1:int) : void
      {
         m_tabBar.selectIndex = param1;
      }
      
      private function onClickTab(param1:ItemClickEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.index);
         m_currentIndex = _loc2_;
         _loc3_ = 0;
         while(_loc3_ < m_mcVec.length)
         {
            m_mcVec[_loc3_].visible = false;
            _loc3_++;
         }
         m_mcVec[_loc2_ - 1].visible = true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
   }
}

