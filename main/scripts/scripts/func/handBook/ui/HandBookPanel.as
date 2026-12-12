package func.handBook.ui
{
   import cfg.Global;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.SoulSectGuideControl;
   import func.handBook.ui.soulCollect.HandBookSoulCollect;
   import func.handBook.ui.soulHall.HandBookHallControl;
   import func.handBook.ui.soulHall.HandBookSoulHall;
   import func.handBook.ui.soulHall.PromptMsgHallSave;
   import func.handBook.ui.soulLog.HandBookSoulLog;
   import newFunc.ActivitySend;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_playerName;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class HandBookPanel extends F_window
   {
      
      public static const PAGE_NONE:int = -1;
      
      public static const PAGE_ALL:int = 0;
      
      public static const PAGE_HALL:int = 1;
      
      public static const PAGE_SOUL:int = 2;
      
      public static const PAGE_ADVENTURE:int = 3;
      
      public static const PAGE_LOG:int = 4;
      
      public static var refresh_type:int;
      
      public static const TYPE_MINE:int = 0;
      
      public static const TYPE_OTHER:int = 1;
      
      public static var panel_type:int;
      
      private var m_playerName:F_playerName;
      
      private var m_soulHall:HandBookSoulHall;
      
      private var m_soulCollection:HandBookSoulCollect;
      
      private var m_soulLog:HandBookSoulLog;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnHall:SimpleButton;
      
      private var m_btnSoul:SimpleButton;
      
      private var m_btnAdventure:SimpleButton;
      
      private var m_btnHero:SimpleButton;
      
      private var m_pageToSwitch:int = 2;
      
      public function HandBookPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         m_resourceList = ["HandBookPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(panel_type == 0)
         {
            if(!m_loadCompleted)
            {
               return;
            }
            this.addAllListener();
            this.refresh(1);
            return;
         }
         if(!m_loadCompleted)
         {
            return;
         }
         this.addAllListener();
         this.refresh(m_tabBar.selectIndex);
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         switch(panel_type)
         {
            case 0:
               this.removeAllListener();
               break;
            case 1:
               clearOtherType();
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_HandBookPanel_Mc") as MovieClip;
         m_playerName = new F_playerName(m_mainView["fla_textPlayerName"] as TextField);
         m_playerName.showFrame = true;
         m_playerName.update(GameData.me);
         m_soulHall = new HandBookSoulHall(m_mainView["fla_mcSoulHall"] as MovieClip);
         m_soulCollection = new HandBookSoulCollect(m_mainView["fla_mcSoulCollection"] as MovieClip);
         m_soulLog = new HandBookSoulLog(m_mainView["fla_mcSoulLog"] as MovieClip);
         m_tabBar = new F_tabBar();
         m_btnHall = m_mainView["fla_btnHall"] as SimpleButton;
         m_btnSoul = m_mainView["fla_btnSoulCollection"] as SimpleButton;
         m_btnAdventure = m_mainView["fla_btnAdventure"] as SimpleButton;
         m_btnHero = m_mainView["fla_btnSoulSchool"] as SimpleButton;
         m_tabBar.pushSimpleBtn(m_btnHall);
         m_tabBar.pushSimpleBtn(m_btnSoul);
         m_tabBar.pushSimpleBtn(m_btnAdventure);
         m_tabBar.pushSimpleBtn(m_btnHero);
         m_btnAdventure.visible = false;
         super.createChildren();
         this.addAllListener();
         this.switchTab(m_pageToSwitch);
      }
      
      private function addAllListener() : void
      {
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_soulCollection.addAllListener();
         this.addEventListener("exitFrame",onFrame);
         m_soulHall.changeDefaultMode();
      }
      
      private function removeAllListener() : void
      {
         m_tabBar.removeEventListener("itemClick",onItemClick);
         m_soulCollection.removeAllListener();
         this.removeEventListener("exitFrame",onFrame);
      }
      
      private function onFrame(param1:Event) : void
      {
         refreshPage();
      }
      
      public function refresh(param1:int) : void
      {
         switch(panel_type)
         {
            case 0:
               refreshMine(param1);
               break;
            case 1:
               refreshOther();
         }
      }
      
      private function refreshMine(param1:int) : void
      {
         if(param1 != refresh_type)
         {
            if(refresh_type > 0)
            {
               refresh_type = 0;
            }
            else
            {
               refresh_type = param1;
            }
         }
      }
      
      private function refreshOther() : void
      {
         removeAllListener();
         m_btnAdventure.visible = false;
         m_btnSoul.visible = false;
         m_playerName.showFrame = false;
         m_playerName.text = HandBookHallControl.getInstance().otherName;
         this.switchTab(1,false);
         refresh_type = 1;
         refreshPage();
      }
      
      private function refreshSoulSect() : void
      {
         this.switchTab(4,false);
         refresh_type = 4;
         refreshPage();
      }
      
      private function clearOtherType() : void
      {
         m_btnSoul.visible = true;
         m_playerName.showFrame = true;
         m_playerName.update(GameData.me);
      }
      
      private function refreshPage() : void
      {
         if(refresh_type < 0)
         {
            return;
         }
         if(refresh_type > 0 && refresh_type < 3 && refresh_type != m_tabBar.selectIndex)
         {
            return;
         }
         switch(refresh_type - -1)
         {
            case 0:
               return;
            case 1:
               refresh_type = m_tabBar.selectIndex;
               refreshPage();
               break;
            case 2:
               m_soulHall.refresh(panel_type);
               break;
            case 3:
               m_soulCollection.refresh();
               break;
            case 4:
         }
         refresh_type = -1;
      }
      
      public function switchTab(param1:int, param2:Boolean = true) : void
      {
         if(!m_loadCompleted)
         {
            m_pageToSwitch = param1;
            return;
         }
         if(param1 != m_tabBar.selectIndex)
         {
            this.m_tabBar.setSelectIndexWithoutDispatchEvent(param1);
         }
         this.m_soulHall.visible = param1 == 1;
         this.m_soulCollection.visible = param1 == 2;
         this.m_soulLog.visible = param1 == 4;
         if(param2)
         {
            refresh(param1);
         }
         if(param1 == 4 && SoulSectGuideControl.getInstance().goToGuide)
         {
            SoulSectGuideControl.getInstance().showGuide(41);
            Global.g_LocalEvents.addEventListener("Orbment_Guide_End",onGuideEnd);
            m_mainView.addEventListener("click",onClickPanel);
            ActivitySend.requestExchange(101,3);
            SoulSectGuideControl.getInstance().goToGuide = false;
         }
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
         m_mainView.removeEventListener("click",onClickPanel);
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.switchTab(param1.index);
      }
      
      override public function windowClose() : void
      {
         var _loc1_:IPromptMessage = null;
         if(HandBookHallControl.getInstance().checkSaveList())
         {
            switchTab(1);
            _loc1_ = new PromptMsgHallSave();
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         else
         {
            this.hide();
         }
      }
   }
}

