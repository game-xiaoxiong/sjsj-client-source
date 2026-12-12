package ui.pk
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.MessageControl;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimitActionWhenPK;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import event.LocalEvent;
   import flash.events.Event;
   import module.ModuleManager;
   import net.protocol.pk.Send;
   import ui.PopUpControl;
   import ui.pk.window.PKLoadingView;
   import ui.pk.window.ResultView;
   import ui.profile.RoleInfoManager;
   
   public final class PKControl
   {
      
      private static var g_instance:PKControl;
      
      private var m_limitBuff:BuffLimitActionWhenPK;
      
      private var m_loadingView:PKLoadingView;
      
      private var m_resultView:ResultView;
      
      private var m_leftId:int;
      
      private var m_rightId:int;
      
      private var m_res:int = -1;
      
      public function PKControl()
      {
         super();
         if(g_instance)
         {
            throw Error("error!!");
         }
         init();
      }
      
      public static function getInstance() : PKControl
      {
         if(!g_instance)
         {
            g_instance = new PKControl();
         }
         return g_instance;
      }
      
      public function init() : void
      {
         m_limitBuff = new BuffLimitActionWhenPK(GameData.me);
         m_loadingView = new PKLoadingView();
         Global.g_LocalEvents.addEventListener("PK_VIBRATE",onVibrateEvent);
         Global.g_LocalEvents.addEventListener("PK_SHOWRESULTVIEW",onShowResultView);
      }
      
      public function start() : void
      {
         if(staticCFG.GameArea == 3 && (staticCFG.currentFightArea == 2 || staticCFG.currentFightArea == 1))
         {
            initStateInPK();
         }
         else if(staticCFG.GameArea == 1)
         {
            initStateInCity();
         }
      }
      
      public function openLoadingView() : void
      {
         if(!m_loadingView.isPopUp)
         {
            PopUpControl.addPopUp(m_loadingView);
         }
      }
      
      public function showResultView(param1:int = -1) : void
      {
         m_res = param1;
         if(staticCFG.GameArea == 1)
         {
            onShowResultView(null);
         }
      }
      
      private function onShowResultView(param1:LocalEvent) : void
      {
         if(m_res == -1 || m_res == 0)
         {
            return;
         }
         if(!m_loadingView.m_player1 || !m_loadingView.m_player2)
         {
            return;
         }
         if(!m_resultView)
         {
            m_resultView = new ResultView();
         }
         switch(m_res - 1)
         {
            case 0:
               if(m_leftId == GameData.me.id)
               {
                  m_res = 1;
               }
               else
               {
                  m_res = 2;
               }
               break;
            case 1:
               if(m_leftId == GameData.me.id)
               {
                  m_res = 2;
                  break;
               }
               m_res = 1;
               break;
            case 2:
               m_res = 0;
         }
         if(!m_resultView.isPopUp)
         {
            m_resultView.start(m_loadingView.m_player1,m_loadingView.m_player2,m_res);
            PopUpControl.addPopUp(m_resultView,null,true);
         }
         m_res = -1;
      }
      
      public function closeResultView() : void
      {
         if(m_resultView.isPopUp)
         {
            PopUpControl.removePopUp(m_resultView);
         }
      }
      
      public function closeLoadingView() : void
      {
         if(m_loadingView.isPopUp)
         {
            PopUpControl.removePopUp(m_loadingView);
            ModuleManager.getInstance().openPanel("PKModule");
         }
      }
      
      public function onMeLoadResOK() : void
      {
         Send.sendLoadResOK();
      }
      
      public function onOtherLoadResOK() : void
      {
         m_loadingView.onOtherLoadOK();
      }
      
      private function initStateInPK() : void
      {
         Global.g_LocalEvents.addEventListener("switchInstanceAnimationEnd",this.onSwitchMapEnd);
      }
      
      private function onSwitchMapEnd(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("switchInstanceAnimationEnd",this.onSwitchMapEnd);
         if(staticCFG.GameArea == 3 && (staticCFG.currentFightArea == 2 || staticCFG.currentFightArea == 1))
         {
            Global.g_LocalEvents.addEventListener("PK_SHOWPROFILE",showPKProfile);
            setUIEnable(false);
            m_loadingView.start(m_leftId,m_rightId);
            preparePK();
         }
      }
      
      public function startPK() : void
      {
         if(staticCFG.currentFightArea == 2)
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,m_limitBuff.id);
         }
      }
      
      public function preparePK() : void
      {
         if(staticCFG.currentFightArea == 2)
         {
            BuffControl.getInstance().addClientBuff(m_limitBuff,GameData.me.id);
         }
      }
      
      private function setUIEnable(param1:Boolean) : void
      {
      }
      
      private function showPKProfile(param1:Event) : void
      {
         RoleInfoManager.showPKProfile();
      }
      
      private function initStateInCity() : void
      {
      }
      
      public function playerLeavePKArea(param1:int, param2:int) : void
      {
      }
      
      public function updateProfile(param1:IroleData) : void
      {
      }
      
      private function onVibrateEvent(param1:LocalEvent) : void
      {
         VibrateControl.getInstance().addVibrateByCFGID(-1,Global.g_SceneManager,12,0);
      }
      
      public function resetRoleId(param1:int, param2:int) : void
      {
         m_leftId = param1;
         m_rightId = param2;
         openLoadingView();
      }
      
      public function resetPanelDir() : void
      {
         var _loc1_:PlayerData = null;
         _loc1_ = GameData.g_playerList.getPlayer(m_leftId);
         _loc1_.panelDir = 1;
         _loc1_ = GameData.g_playerList.getPlayer(m_rightId);
         _loc1_.panelDir = -1;
         MessageControl.getInstance().sendMeMoveCMD();
      }
      
      public function isTimeOut(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PlayerData = GameData.g_playerList.getPlayer(m_leftId);
         if(_loc3_.isDead)
         {
            return;
         }
         _loc3_ = GameData.g_playerList.getPlayer(m_rightId);
         if(_loc3_.isDead)
         {
            return;
         }
         if(m_leftId == GameData.me.id)
         {
            _loc2_ = m_rightId;
         }
         else
         {
            _loc2_ = m_leftId;
         }
         preparePK();
         switch(param1 - 1)
         {
            case 0:
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_TIMEOUT_RES",GameData.me.id));
               break;
            case 1:
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_TIMEOUT_RES",_loc2_));
               break;
            case 2:
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("PK_TIMEOUT_RES",-1));
         }
      }
      
      public function clear() : void
      {
         setUIEnable(true);
         closeLoadingView();
         RoleInfoManager.HidePKProfile();
         startPK();
         ModuleManager.getInstance().closePanel("PKModule");
      }
   }
}

