package func.barracks
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.barracks.data.BarracksDataControl;
   import func.barracks.protocal.GodCampSend;
   import func.barracks.ui.BarracksAskToCreate;
   import func.barracks.ui.BarracksAskToJion;
   import func.barracks.ui.BarracksBasePanel;
   import func.barracks.ui.BarracksCommanderView;
   import func.barracks.ui.BarracksMemberView;
   import func.barracks.ui.BarracksReward;
   import func.gradualOpen.GradualOpenModule;
   import func.mission.MissionModule;
   import net.protocol.newTask.Send;
   import ui.prompt.PromptControl;
   import uiComponent.window.F_window;
   
   public class BarracksModule
   {
      
      private static var m_instance:BarracksModule;
      
      public static const TYPE_COMMANDER:int = 0;
      
      public static const TYPE_COMMANDER_VICE:int = 1;
      
      public static const TYPE_CAPTIAN:int = 2;
      
      public static const TYPE_MEMBER:int = 3;
      
      private var m_control:BarracksDataControl;
      
      private var m_cmdPanel:BarracksBasePanel;
      
      private var m_memPanel:BarracksBasePanel;
      
      private var m_createPanel:BarracksAskToCreate;
      
      private var m_jionPanel:BarracksAskToJion;
      
      private var m_levelUp:F_window;
      
      private var m_reward:BarracksReward;
      
      private var m_tobeOpen:Boolean;
      
      private var m_type:int;
      
      public function BarracksModule()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_control = BarracksDataControl.getInstance();
      }
      
      public static function getInstance() : BarracksModule
      {
         if(!m_instance)
         {
            m_instance = new BarracksModule();
         }
         return m_instance;
      }
      
      public function openRewardPanel() : void
      {
         if(!m_reward)
         {
            m_reward = new BarracksReward();
         }
         if(!m_reward.isPopUp)
         {
            m_reward.show();
         }
      }
      
      public function openLevelUp() : void
      {
         var _loc1_:MovieClip = null;
         if(!m_levelUp)
         {
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_LevelUp") as MovieClip;
            m_levelUp = new F_window(_loc1_);
         }
         m_levelUp.show();
      }
      
      public function openCreatePanel() : void
      {
         if(!m_createPanel)
         {
            m_createPanel = new BarracksAskToCreate();
         }
         if(!m_createPanel.isPopUp)
         {
            m_createPanel.show();
            GradualOpenModule.getInstance().setPreOpenVisible(false,m_createPanel);
            MissionModule.getInstance().openOrCloseTaskList(false,m_createPanel);
         }
      }
      
      public function openJoinPanel() : void
      {
         if(!m_jionPanel)
         {
            m_jionPanel = new BarracksAskToJion();
         }
         if(!m_jionPanel.isPopUp)
         {
            GradualOpenModule.getInstance().setPreOpenVisible(false,m_jionPanel);
            MissionModule.getInstance().openOrCloseTaskList(false,m_jionPanel);
            m_jionPanel.show();
         }
      }
      
      public function openPanel(param1:int, param2:int = 0) : void
      {
         switch(param1)
         {
            case 0:
               if(!m_cmdPanel)
               {
                  m_cmdPanel = new BarracksCommanderView();
               }
               if(!m_cmdPanel.isPopUp)
               {
                  m_cmdPanel.show();
                  GradualOpenModule.getInstance().setPreOpenVisible(false,m_cmdPanel);
                  MissionModule.getInstance().openOrCloseTaskList(false,m_cmdPanel);
                  if(param2 == 0 || m_control.no_limit)
                  {
                     m_control.resetCount();
                     GodCampSend.requestBarracksRemote();
                  }
               }
               break;
            case 3:
               if(!m_memPanel)
               {
                  m_memPanel = new BarracksMemberView();
               }
               if(!m_memPanel.isPopUp)
               {
                  m_memPanel.show();
                  GradualOpenModule.getInstance().setPreOpenVisible(false,m_memPanel);
                  MissionModule.getInstance().openOrCloseTaskList(false,m_memPanel);
                  if(param2 == 0 || m_control.no_limit)
                  {
                     m_control.resetCount();
                     GodCampSend.requestBarracksRemote();
                  }
               }
         }
      }
      
      public function openOrClosePanel(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               if(m_cmdPanel && m_cmdPanel.isPopUp)
               {
                  m_cmdPanel.hide();
               }
               else
               {
                  openPanel(param1);
               }
               break;
            case 3:
               if(m_memPanel && m_memPanel.isPopUp)
               {
                  m_memPanel.hide();
                  break;
               }
               openPanel(param1);
         }
      }
      
      public function updatePanel() : void
      {
         if(m_memPanel && m_memPanel.isPopUp)
         {
            m_memPanel.updatePanel();
         }
         if(m_cmdPanel && m_cmdPanel.isPopUp)
         {
            m_cmdPanel.updatePanel();
         }
      }
      
      public function closePanel() : void
      {
         if(m_memPanel && m_memPanel.isPopUp)
         {
            m_memPanel.hide();
         }
         if(m_cmdPanel && m_cmdPanel.isPopUp)
         {
            m_cmdPanel.hide();
         }
         if(m_jionPanel && m_jionPanel.isPopUp)
         {
            m_jionPanel.hide();
         }
         if(m_createPanel && m_createPanel.isPopUp)
         {
            m_createPanel.hide();
         }
      }
      
      public function tryOpen(param1:int = 0) : void
      {
         if(m_control.close_barracks)
         {
            PromptControl.getInstance().debugText("军营紧急关闭");
            return;
         }
         updatePanel();
         if(!m_tobeOpen)
         {
            return;
         }
         m_tobeOpen = false;
         switch(m_control.status - 1)
         {
            case 0:
               openJoinPanel();
               break;
            case 1:
               openPanel(3,m_type);
               break;
            case 2:
               openRewardPanel();
               break;
            case 3:
               openCreatePanel();
               break;
            case 4:
               openPanel(0,m_type);
         }
      }
      
      public function prepareToOpen(param1:int = 0) : void
      {
         if(MissionModule.getInstance().checkOpenPanelMission(1004))
         {
            Send.sendPanelMissionCompleted(1004);
         }
         m_type = param1;
         m_tobeOpen = true;
         GodCampSend.requestBarracksLocal();
      }
      
      public function receiveNotify(param1:int, param2:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               closePanel();
               PromptControl.getInstance().autoDestroyText("你被所在神军营请退了，请加入其他神军营吧！");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("有一名小玩家退出了你的神军营");
               updateBarracksInfo();
               break;
            case 2:
               if(m_control.status == 5)
               {
                  PromptControl.getInstance().autoDestroyText("一名小武将加入了你的神军营，去跟他打个招呼吧");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("对方接受了你的申请，快去神军营看看吧");
               }
               updateBarracksInfo();
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("有一名小武将从你的神军营毕业了，快去看看吧");
               updateBarracksInfo();
         }
      }
      
      public function updateBarracksInfo() : void
      {
         if(m_memPanel && m_memPanel.isPopUp || m_cmdPanel && m_cmdPanel.isPopUp)
         {
            GodCampSend.requestBarracksRemote();
         }
         else
         {
            BarracksDataControl.getInstance().no_limit = true;
         }
      }
      
      public function requestBarracksRemoteFromOther() : void
      {
         if(BarracksDataControl.getInstance().no_limit)
         {
            GodCampSend.requestBarracksRemote();
            BarracksDataControl.getInstance().no_limit = false;
         }
      }
   }
}

