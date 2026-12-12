package func.catchAGhost.ui
{
   import cookie.CacheData;
   import flash.display.MovieClip;
   import func.catchAGhost.CatchAGhostControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class BombDangerPanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_page1Panel:BombDangerPage1;
      
      private var m_page2Panel:BombDangerPage2;
      
      private var m_page3Panel:BombDangerPage3;
      
      private var m_page4Panel:BombDangerPage4;
      
      private var m_tabBar:F_tabBar;
      
      private var m_isRemove:int = 0;
      
      public function BombDangerPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 460;
         m_mainView.y = 60;
         m_page1Panel = new BombDangerPage1(m_mainView["fla_mcPage1"] as MovieClip);
         m_page2Panel = new BombDangerPage2(m_mainView["fla_mcPage2"] as MovieClip);
         m_page3Panel = new BombDangerPage3(m_mainView["fla_mcPage3"] as MovieClip);
         m_page4Panel = new BombDangerPage4(m_mainView["fla_mcPage4"],this,0);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "CatchGhost";
         mainViewClass = "CatchGhost_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         if(CacheData.getInstance().getCache("NEWSTORY_SIMAZHAO_FirstPage") != 2)
         {
            NewStoryModule.getInstance().startStory(300711);
            CacheData.getInstance().setCache("NEWSTORY_SIMAZHAO_FirstPage",2);
         }
         m_page1Panel.update();
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         var _loc1_:int = CatchAGhostControl.getInstance().m_resolveBomb;
         m_isRemove = _loc1_;
         if(!_loc1_)
         {
            m_tabBar.setButtonGrey(2,true);
         }
         else
         {
            m_tabBar.setButtonGrey(2,false);
            m_page1Panel.closeBomb();
         }
         var _loc2_:int = CatchAGhostControl.getInstance().m_resolveBomb2;
         if(!_loc2_)
         {
            m_tabBar.setButtonGrey(3,true);
         }
         else
         {
            m_tabBar.setButtonGrey(3,false);
         }
         switch(m_currentPage - 1)
         {
            case 0:
               m_page1Panel.visible = true;
               m_page2Panel.visible = false;
               m_page3Panel.visible = false;
               m_page4Panel.visible = false;
               break;
            case 1:
               m_page1Panel.visible = false;
               m_page3Panel.visible = false;
               m_page4Panel.visible = false;
               if(_loc1_)
               {
                  m_page2Panel.visible = true;
                  m_page2Panel.update();
                  break;
               }
               m_page2Panel.visible = false;
               m_page1Panel.visible = true;
               m_tabBar.selectIndex = 1;
               PromptControl.getInstance().autoDestroyText("请先完成第一章（智者核芯)拆除炸弹");
               return;
            case 2:
               m_page1Panel.visible = false;
               m_page2Panel.visible = false;
               m_page4Panel.visible = false;
               if(_loc2_)
               {
                  m_page3Panel.visible = true;
                  m_page3Panel.update();
                  break;
               }
               m_page3Panel.visible = false;
               if(_loc1_)
               {
                  m_page2Panel.visible = true;
                  m_tabBar.selectIndex = 2;
               }
               else
               {
                  m_page1Panel.visible = true;
                  m_tabBar.selectIndex = 1;
               }
               PromptControl.getInstance().autoDestroyText("请先完成第二章（集束爆裂)获得机关钥匙");
               return;
            case 3:
               m_page1Panel.visible = false;
               m_page2Panel.visible = false;
               m_page3Panel.visible = false;
               m_page4Panel.visible = true;
               m_page4Panel.abs_update();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function openMixpanel() : void
      {
         m_page1Panel.openItemClick2();
      }
      
      public function updateMixpanel() : void
      {
         m_page1Panel.openItemClick3();
      }
      
      public function updatePage2() : void
      {
         m_page2Panel.update();
         m_page2Panel.updateStoryEnd();
      }
      
      public function updatePage3() : void
      {
         m_page3Panel.update();
      }
      
      public function updateSimazhaoButton() : void
      {
         m_page3Panel.getReward();
      }
   }
}

