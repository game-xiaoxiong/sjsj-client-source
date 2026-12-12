package func.soulSkin
{
   import cfg.Global;
   import data.soul.SoulSkinData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.Timer;
   import uiComponent.button.F_tabBar;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class SoulSkinPanel extends F_window
   {
      
      private var m_pageSkin:SoulSkinPageInfo;
      
      private var m_viewTab:F_tabBar;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_timer:Timer;
      
      private var m_currentPage:int;
      
      public function SoulSkinPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["SoulSkinPanel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_mcSkinPanel") as MovieClip;
         this.initName();
         super.createChildren();
         if(this.isPopUp)
         {
            this.openInit();
         }
      }
      
      private function initName() : void
      {
         m_pageSkin = new SoulSkinPageInfo(m_mainView["fla_mcSkin"] as MovieClip);
         m_viewTab = new F_tabBar();
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSoulSkin"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSoulFoot"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSoulSpecialAct"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSoulWater"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSoulHalo"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnAllSkin"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSoulWeapon"] as SimpleButton);
         m_viewTab.pushSimpleBtn(m_mainView["fla_btnSoulMask"] as SimpleButton);
         if(m_currentPage == 0)
         {
            m_viewTab.selectIndex = 1;
         }
         else
         {
            m_viewTab.selectIndex = m_currentPage;
         }
         m_viewTab.setButtonEnable(7,false);
         m_viewTab.setButtonEnable(8,false);
         m_viewTab.setButtonVisible(7,false);
         m_viewTab.setButtonVisible(8,false);
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         if(m_currentPage == 0)
         {
            m_viewTab.selectIndex = 1;
         }
         else
         {
            m_viewTab.selectIndex = m_currentPage;
         }
         this.openInit();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeAllListener();
      }
      
      override public function windowClose() : void
      {
         SoulSkinControl.getInstance().closeSkinPanel();
      }
      
      private function openInit() : void
      {
         this.addAllListener();
         this.refresh();
      }
      
      private function addAllListener() : void
      {
         m_viewTab.addEventListener("itemClick",onTabSwitch);
         m_pageSkin.addAllEventListener();
      }
      
      private function removeAllListener() : void
      {
         m_viewTab.removeEventListener("itemClick",onTabSwitch);
         m_pageSkin.removeAllEventListener();
      }
      
      private function onClickHelp(param1:MouseEvent) : void
      {
      }
      
      private function onTabSwitch(param1:ItemClickEvent) : void
      {
         trace(param1.index);
         SoulSkinControl.getInstance().setPageIndex(param1.index);
         refresh();
      }
      
      public function previewSoulSkin(param1:SoulSkinData) : void
      {
         m_pageSkin.previewSoulSkin(param1);
      }
      
      public function previewSoulHalo(param1:int) : void
      {
         m_pageSkin.previewSoulHalo(param1);
      }
      
      public function previewSoulWater(param1:int, param2:int) : void
      {
         m_pageSkin.previewSoulWater(param1,param2);
      }
      
      public function refresh(param1:int = 0) : void
      {
         m_currentPage = param1;
         if(!m_loadCompleted)
         {
            return;
         }
         m_pageSkin.refresh();
      }
   }
}

