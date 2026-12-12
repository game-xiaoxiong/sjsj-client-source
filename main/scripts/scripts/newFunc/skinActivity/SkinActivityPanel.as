package newFunc.skinActivity
{
   import data.GameData;
   import data.soul.SoulSkinData;
   import flash.display.MovieClip;
   import soundPlayer.BackGroundSound;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class SkinActivityPanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_page1Panel:SkinActivityPage1;
      
      private var m_page2Panel:SkinActivityPage2;
      
      private var m_page3Panel:SkinActivityPage3;
      
      private var m_page4Panel:SkinActivityPage4;
      
      private var m_page5Panel:SkinActivityPage5;
      
      private var m_tabBar:F_tabBar;
      
      public function SkinActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = -70;
         m_mainView.y = 20;
         m_page1Panel = new SkinActivityPage1(m_mainView["fla_mcPage1"] as MovieClip);
         m_page2Panel = new SkinActivityPage2(m_mainView["fla_mcPage2"] as MovieClip);
         m_page3Panel = new SkinActivityPage3(m_mainView["fla_mcPage3"] as MovieClip);
         m_page4Panel = new SkinActivityPage4(m_mainView["fla_mcPage4"] as MovieClip);
         m_page5Panel = new SkinActivityPage5(m_mainView["fla_mcPage5"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage5"]);
         m_tabBar.setButtonVisible(1,false);
         m_tabBar.setButtonVisible(3,false);
         m_tabBar.setButtonVisible(4,false);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 2;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SkinActivity";
         mainViewClass = "SkinActivityPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         BackGroundSound.getInstance().stopMusic(GameData.g_musicList[3]);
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
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_page1Panel.visible = true;
               m_page2Panel.visible = false;
               m_page3Panel.visible = false;
               m_page4Panel.visible = false;
               m_page5Panel.visible = false;
               break;
            case 1:
               m_page1Panel.visible = false;
               m_page2Panel.visible = true;
               m_page3Panel.visible = false;
               m_page4Panel.visible = false;
               m_page5Panel.visible = false;
               m_page2Panel.update();
               break;
            case 2:
               m_page1Panel.visible = false;
               m_page2Panel.visible = false;
               m_page3Panel.visible = true;
               m_page4Panel.visible = false;
               m_page5Panel.visible = false;
               m_page3Panel.update();
               break;
            case 3:
               m_page1Panel.visible = false;
               m_page2Panel.visible = false;
               m_page3Panel.visible = false;
               m_page4Panel.visible = true;
               m_page5Panel.visible = false;
               m_page4Panel.update();
               break;
            case 4:
               m_page1Panel.visible = false;
               m_page2Panel.visible = false;
               m_page3Panel.visible = false;
               m_page4Panel.visible = false;
               m_page5Panel.visible = true;
               m_page5Panel.update();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function onShow(param1:SkinActivityData) : void
      {
         m_page2Panel.resetSkillAnimation(param1);
      }
      
      public function onShow2(param1:SkinActivityData) : void
      {
         m_page3Panel.resetSkillAnimation(param1);
      }
      
      public function previewSoulSkin(param1:SoulSkinData) : void
      {
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 3)
         {
            case 0:
               m_page3Panel.previewSoulSkin(param1);
               break;
            case 1:
               m_page4Panel.previewSoulSkin(param1);
         }
      }
      
      public function previewSoulHalo(param1:int) : void
      {
         m_page5Panel.previewSoulHalo(param1);
      }
   }
}

