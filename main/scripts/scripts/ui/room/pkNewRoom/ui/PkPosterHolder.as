package ui.room.pkNewRoom.ui
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import subFuncControl.pkReward2v2.PkReward2v2Control;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class PkPosterHolder extends CommonSubUI
   {
      
      public static const PAGE_1V1:int = 1;
      
      public static const PAGE_2V2:int = 2;
      
      public static const PAGE_DREAM:int = 3;
      
      private var m_pageDic:Dictionary;
      
      private var m_currentPage:CommonSubUI;
      
      public function PkPosterHolder(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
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
      
      private function getPage(param1:int) : CommonSubUI
      {
         var _loc2_:CommonSubUI = null;
         var _loc3_:MovieClip = null;
         if(m_pageDic[param1] == null)
         {
            switch(param1 - 1)
            {
               case 0:
                  _loc3_ = Global.g_ResourcesManager.getResForDisObj("PkNewRoom_Poster_Normal") as MovieClip;
                  _loc2_ = new CommonSubUI(_loc3_,m_parentPanel,0);
                  break;
               case 1:
                  _loc3_ = Global.g_ResourcesManager.getResForDisObj("PkNewRoom_Poster_Normal") as MovieClip;
                  _loc2_ = new CommonSubUI(_loc3_,m_parentPanel,0);
                  break;
               case 2:
                  _loc3_ = Global.g_ResourcesManager.getResForDisObj("PkNewRoom_Poster_DreamKill") as MovieClip;
                  _loc2_ = new CommonSubUI(_loc3_,m_parentPanel,0);
                  PkReward2v2Control.getInstance().pushOuterUI(1,_loc2_);
            }
            m_pageDic[param1] = _loc2_;
         }
         return m_pageDic[param1] as CommonSubUI;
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
         }
         m_currentPage = param1;
         if(param1)
         {
            m_content.addChild(param1.content);
         }
      }
   }
}

