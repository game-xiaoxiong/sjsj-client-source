package func.yuanxiao
{
   import net.protocol.fishGame.FishGameSend;
   import ui.prompt.PromptControl;
   
   public class YuanXiaoControl
   {
      
      private static var m_instance:YuanXiaoControl;
      
      private var m_gamePanel:YuanXiaoPanle;
      
      private var m_startPending:Boolean = false;
      
      private var m_gameStarted:Boolean = false;
      
      public function YuanXiaoControl()
      {
         super();
      }
      
      public static function getInstance() : YuanXiaoControl
      {
         if(m_instance == null)
         {
            FishGameSend.requestFishGameData();
            m_instance = new YuanXiaoControl();
         }
         return m_instance;
      }
      
      public function openGamePanel() : void
      {
         if(m_gamePanel == null)
         {
            m_gamePanel = new YuanXiaoPanle();
         }
         if(!m_gamePanel.isPopUp)
         {
            m_gamePanel.show();
         }
      }
      
      public function onClosePanel() : void
      {
         if(m_gamePanel == null)
         {
            return;
         }
         if(m_gamePanel.isPopUp)
         {
            m_gamePanel.hide();
         }
      }
      
      public function onOpenNextPass() : void
      {
         if(m_gamePanel == null)
         {
            return;
         }
         if(m_gamePanel.isPopUp)
         {
            m_gamePanel.onStartNextGame();
         }
      }
      
      public function onStartPlayGame() : void
      {
         if(!m_gamePanel || !m_gamePanel.isPopUp || m_startPending || m_gameStarted)
         {
            return;
         }
         m_startPending = true;
         FishGameSend.requestStartGame();
      }
      
      public function resetStartState() : void
      {
         m_startPending = false;
         m_gameStarted = false;
      }
      
      public function onStartGameResult(param1:int) : void
      {
         if(!m_startPending)
         {
            return;
         }
         m_startPending = false;
         if(!m_gamePanel || !m_gamePanel.isPopUp)
         {
            return;
         }
         if(param1 == 0)
         {
            m_gameStarted = true;
            m_gamePanel.onRealStartGame();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText(param1 == -2 ? "次数已达上限" : "开始游戏失败，请重新开始");
            onEndGame();
         }
      }
      
      public function onShowScore() : void
      {
         if(m_gamePanel == null)
         {
            return;
         }
         if(m_gamePanel.isPopUp)
         {
            m_gamePanel.onShowScore();
         }
      }
      
      public function onUpdateYuanXiaoNum() : void
      {
         if(m_gamePanel == null)
         {
            return;
         }
         if(m_gamePanel.isPopUp)
         {
            m_gamePanel.updateScore();
         }
      }
      
      public function onStartNextPass() : void
      {
         if(m_gamePanel == null)
         {
            return;
         }
         if(m_gamePanel.isPopUp)
         {
            m_gamePanel.onStartNextGame();
         }
      }
      
      public function onStartOtherGame() : void
      {
         if(m_gamePanel == null)
         {
            return;
         }
         if(!YuanXiaoData.getInstance().iLeaveTime)
         {
            return;
         }
         YuanXiaoData.getInstance().onReStartGame();
         m_gamePanel.initGame();
      }
      
      public function onEndGame() : void
      {
         resetStartState();
         if(m_gamePanel == null)
         {
            return;
         }
         if(m_gamePanel.isPopUp)
         {
            m_gamePanel.onEndGame();
         }
      }
      
      public function onaddTime() : void
      {
         if(m_gamePanel == null)
         {
            return;
         }
         if(m_gamePanel.isPopUp)
         {
            m_gamePanel.addTime();
         }
      }
   }
}

