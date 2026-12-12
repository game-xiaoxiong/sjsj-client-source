package func.soulSkin
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class SoulSkinMall
   {
      
      private var m_content:MovieClip;
      
      private var m_viewTab:F_tabBar;
      
      private var m_groupView:SoulSkinGroupView;
      
      private var m_mcTage:MovieClip;
      
      private var m_mcShow:MovieClip;
      
      private var isShowGroup:Boolean = false;
      
      public function SoulSkinMall(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      protected function initPanel() : void
      {
         m_viewTab = new F_tabBar();
         m_viewTab.pushSimpleBtn(m_content["fla_btnSkin"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_content["fla_btnFoot"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_content["fla_btnSpecialAct"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_content["fla_btnWater"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_content["fla_btnHalo"] as SimpleButton);
         m_viewTab.selectIndex = 1;
         m_viewTab.addEventListener("itemClick",onTabSwitch);
         m_mcTage = m_content["fla_mcTage"];
         m_mcTage.mouseEnabled = true;
         m_mcTage.buttonMode = true;
         m_mcTage.addEventListener("click",onTage);
         m_mcShow = m_content["fla_mcTage"]["fla_mcShow"];
         m_mcShow.gotoAndStop(1);
         m_groupView = new SoulSkinGroupView(m_content["fla_mcGroup"] as MovieClip);
         m_groupView.setVisible(false);
      }
      
      private function onTabSwitch(param1:ItemClickEvent) : void
      {
         m_groupView.setVisible(false);
         SoulSkinControl.getInstance().setGroupIndex(0);
         SoulSkinControl.getInstance().changeMallIndex(param1.index);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOULSKIN_CHANGED"));
         m_groupView.resetPanel();
      }
      
      private function onTage(param1:MouseEvent) : void
      {
         if(!isShowGroup)
         {
            m_groupView.setVisible(true);
            isShowGroup = true;
         }
         else
         {
            m_groupView.setVisible(false);
            isShowGroup = false;
         }
      }
      
      public function refresh() : void
      {
         m_groupView.refresh();
         m_mcShow.gotoAndStop(SoulSkinControl.getInstance().getGroupIndex() + 1);
         switch(SoulSkinControl.getInstance().getMallIndex() - 1)
         {
            case 0:
            case 2:
               m_mcTage.visible = true;
               break;
            case 1:
            case 3:
            case 4:
            case 5:
            case 6:
               m_mcTage.visible = false;
         }
      }
   }
}

