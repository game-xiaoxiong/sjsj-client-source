package ui.shortcut
{
   import cfg.Global;
   import control.KeyControl;
   import control.TweenControl;
   import control.compete.CompeteModule;
   import control.room.PKInviteControl;
   import control.room.RoomControl;
   import data.DataChatMsg;
   import data.GameData;
   import module.AbsModule;
   import net.protocol.chat.Send;
   import ui.movetostop.MoveToStopControll;
   import utils.StringUtil;
   
   public final class ShortcutControl extends AbsModule
   {
      
      private static var g_instance:ShortcutControl;
      
      private static const CONTENT_ARR:Array = ["觉得{0}酷毙了","觉得{0}太狂妄了","觉得{0}炫爆了","觉得{0}拽得不行"];
      
      private var m_audienceView:AudienceView;
      
      private var m_view:ViewShortcut;
      
      private var m_moveToStop:ShortCutMoveToStop;
      
      public function ShortcutControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
      }
      
      public static function getInstance() : ShortcutControl
      {
         if(!g_instance)
         {
            g_instance = new ShortcutControl();
         }
         return g_instance;
      }
      
      override public function init() : void
      {
         super.init();
         loadSwf("InstanceView");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_view = new ViewShortcut();
         m_view.x = 166;
         m_view.y = 443;
         m_audienceView = new AudienceView(null,null,0);
         m_audienceView.setter("x",851);
         m_audienceView.setter("y",165);
         m_audienceView.startLoad();
         m_moveToStop = new ShortCutMoveToStop(null,null,0);
         m_moveToStop.setter("x",0);
         m_moveToStop.setter("y",370);
         m_moveToStop.startLoad();
      }
      
      public function showAudience() : void
      {
         if(PKInviteControl.getInstance().isAudienceOpen == false)
         {
            return;
         }
         if(!m_isComplete)
         {
            return;
         }
         if(!RoomControl.getInstance().isShowAudience())
         {
            return;
         }
         if(!m_audienceView.content.parent)
         {
            Global.g_SceneManager.addChildToScene(m_audienceView.content,7);
            KeyControl.addKeyUpListener(audienceKeyControl);
            m_audienceView.setFirstBiliStatus();
         }
         m_audienceView.readyToUpdate();
      }
      
      public function updateAudienceList() : void
      {
         if(m_audienceView)
         {
            m_audienceView.readyToUpdate();
         }
      }
      
      private function audienceKeyControl(param1:int) : void
      {
         switch(param1 - 69)
         {
            case 0:
               m_audienceView.turnBili();
               break;
            case 12:
               m_audienceView.deverseList();
         }
      }
      
      public function hideAudience() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(m_audienceView.content.parent)
         {
            Global.g_SceneManager.removeChildFromScene(m_audienceView.content,7);
            KeyControl.removeKeyUpListener(audienceKeyControl);
            m_audienceView.whenHide();
         }
      }
      
      public function showShortCut() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!m_view.parent)
         {
            TweenControl.getInstance().addTween(m_view);
            if(!(RoomControl.getInstance().isShowAudience() && GameData.me.siteType == 1))
            {
               if(!MoveToStopControll.instance.isMoveToStopPass)
               {
                  Global.g_SceneManager.addChildToScene(this.m_view,7);
               }
            }
         }
         this.m_view.updateComboSkill();
         m_view.updateGridText();
         m_view.showBeastSkillGrid();
      }
      
      public function hideShortCut() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         m_view.autoSend();
         if(m_view.parent)
         {
            TweenControl.getInstance().removeTween(m_view);
            Global.g_SceneManager.removeChildFromScene(this.m_view,7);
            m_view.removeAMPFromScene();
            m_view.removeANPFromScene();
            m_view.showTempSkillGrid();
            m_view.showSpaceSkillGrid();
         }
      }
      
      public function getShortcutView() : ViewShortcut
      {
         return this.m_view;
      }
      
      public function setVersusBottonVisible() : void
      {
      }
      
      public function setShortcutButtonVisible() : void
      {
         if(this.m_view == null)
         {
            trace("[LOADING] setShortcutButtonVisible 触发流程存在问题。");
            return;
         }
      }
      
      public function setShortcutVisibleWhenLevelUp() : void
      {
      }
      
      public function setFriendButtonVisible() : void
      {
      }
      
      public function setSettingButtonVisble() : void
      {
      }
      
      public function setBtnVisible() : void
      {
      }
      
      public function setShowPlayerBtnEnabled() : void
      {
      }
      
      public function showGrids() : void
      {
      }
      
      public function hideGrids() : void
      {
      }
      
      public function updateExp() : void
      {
         if(m_view)
         {
            m_view.updateExp();
            m_view.onAMPChange();
            m_view.onANPChange();
         }
      }
      
      public function setAllMainBtnVisble(param1:Boolean) : void
      {
      }
      
      public function setViewVisible(param1:Boolean) : void
      {
      }
      
      public function hidePlayer() : void
      {
      }
      
      public function quickSend(param1:int, param2:int = 1) : void
      {
         var _loc4_:* = null;
         var _loc3_:DataChatMsg = new DataChatMsg();
         _loc3_.channelId = 1;
         _loc3_.msgStr = StringUtil.format(CONTENT_ARR[param1],CompeteModule.getInstance().getPlayerName(param2));
         Send.sendChannelChat(_loc3_);
      }
      
      public function showMoveToStop() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(m_moveToStop.content && !m_moveToStop.content.parent && MoveToStopControll.instance.isMoveToStopPass)
         {
            Global.g_SceneManager.addChildToScene(this.m_moveToStop.content,7);
            TweenControl.getInstance().addTween(this.m_moveToStop);
            this.m_moveToStop.isFirst(true);
         }
      }
      
      public function hideMoveToStop() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(m_moveToStop.content && m_moveToStop.content.parent)
         {
            Global.g_SceneManager.removeChildFromScene(this.m_moveToStop.content,7);
            TweenControl.getInstance().removeTween(this.m_moveToStop);
            this.m_moveToStop.isFirst(false);
         }
      }
   }
}

