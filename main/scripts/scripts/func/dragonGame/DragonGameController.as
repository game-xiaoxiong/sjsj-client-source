package func.dragonGame
{
   public class DragonGameController
   {
      
      private static var m_instance:DragonGameController;
      
      private var m_gamePanel:DragonGameView;
      
      private var m_rewardPanel:DragonGameReward;
      
      public function DragonGameController()
      {
         super();
      }
      
      public static function getInstance() : DragonGameController
      {
         if(m_instance == null)
         {
            m_instance = new DragonGameController();
         }
         return m_instance;
      }
      
      public function openGamePanel(param1:Function = null) : void
      {
         if(m_gamePanel == null)
         {
            m_gamePanel = new DragonGameView();
         }
         if(!m_gamePanel.isPopUp)
         {
            m_gamePanel.setCallBack(param1);
            m_gamePanel.show();
         }
      }
      
      public function onGetReward(param1:int, param2:int, param3:int, param4:int) : void
      {
         DragonGameItemInfo.num = param1;
         DragonGameItemInfo.cardnum = param2;
         DragonGameItemInfo.eggnum = param3;
         DragonGameItemInfo.cardId = param4;
         if(m_rewardPanel == null)
         {
            m_rewardPanel = new DragonGameReward();
         }
         if(!m_rewardPanel.isPopUp)
         {
            m_rewardPanel.show();
         }
      }
   }
}

