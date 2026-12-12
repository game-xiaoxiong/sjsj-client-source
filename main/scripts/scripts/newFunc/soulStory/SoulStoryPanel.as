package newFunc.soulStory
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class SoulStoryPanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_avatar:MovieClip;
      
      private var m_oneSoulPanel:OneSoulPanel;
      
      private var m_storyItemPanel:StoryItemPanel;
      
      private var m_tabBar:F_tabBar;
      
      private var m_bitmapAvatar:ResetBitmap;
      
      private var m_headPic:ResetBitmap;
      
      public function SoulStoryPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_oneSoulPanel = new OneSoulPanel(m_mainView["fla_mcOneSoul"] as MovieClip);
         m_storyItemPanel = new StoryItemPanel(m_mainView["fla_mcStoryItem"] as MovieClip);
         m_bitmapAvatar = new ResetBitmap();
         m_avatar = m_mainView["fla_mcHolder"] as MovieClip;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage5"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulStory";
         mainViewClass = "SoulStoryPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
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
         var _loc2_:* = null;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         var _loc1_:SoulStoryData = SoulStoryControl.getInstance().m_soulStory;
         if(m_headPic)
         {
            this.m_headPic.parent.removeChild(this.m_headPic);
         }
         if(_loc1_.headPic.length > 1)
         {
            m_headPic = new ResetBitmap(_loc1_.headPic);
         }
         if(m_headPic)
         {
            m_headPic.x = _loc1_.point[0];
            m_headPic.y = _loc1_.point[1];
            m_avatar.addChild(m_headPic);
         }
         if(m_currentPage == 1)
         {
            m_storyItemPanel.visible = false;
            m_oneSoulPanel.visible = true;
            m_oneSoulPanel.update(_loc1_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("敬请期待");
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
   }
}

