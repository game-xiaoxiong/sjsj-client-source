package ui.room.prepareFight
{
   import control.pass.PassControl;
   import control.room.RoomControl;
   import data.GameData;
   import func.delayMsg.DelayMsgControl;
   
   public class PrepareFightControl
   {
      
      private static var g_instance:PrepareFightControl;
      
      private var m_totalInfo:Array;
      
      private var m_passInfo:Array;
      
      private var m_lastInfo:Array;
      
      private var m_backUpLevel:int;
      
      private var m_evaluatePanel:PrepareFightEvaluatePanel;
      
      public function PrepareFightControl()
      {
         super();
      }
      
      public static function getInstance() : PrepareFightControl
      {
         if(!g_instance)
         {
            g_instance = new PrepareFightControl();
         }
         return g_instance;
      }
      
      public function get scoreInfo() : Array
      {
         if(m_totalInfo)
         {
            return m_totalInfo;
         }
         return [];
      }
      
      public function get passInfo() : Array
      {
         if(m_passInfo)
         {
            return m_passInfo;
         }
         return [];
      }
      
      public function get lastInfo() : Array
      {
         if(m_lastInfo)
         {
            return m_lastInfo;
         }
         return [];
      }
      
      public function receiveInfo(param1:int, param2:Array) : void
      {
         if(param1 == 1)
         {
            m_lastInfo = m_totalInfo;
            if(!m_lastInfo)
            {
               m_lastInfo = param2;
            }
            m_lastInfo[1] = m_backUpLevel;
            m_totalInfo = param2;
            RoomControl.getInstance().refresh();
         }
         else if(param1 == 2)
         {
            m_passInfo = param2;
            if(!PassControl.getInstance().isSuccess)
            {
               DelayMsgControl.getInstance().pushOutSceneCallback(openEvaluatePanel);
            }
         }
      }
      
      public function backUpLevel() : void
      {
         m_backUpLevel = GameData.me.level;
      }
      
      public function openEvaluatePanel() : void
      {
         if(!m_evaluatePanel)
         {
            m_evaluatePanel = new PrepareFightEvaluatePanel();
         }
         if(!m_evaluatePanel.isPopUp)
         {
            m_evaluatePanel.show();
         }
      }
   }
}

