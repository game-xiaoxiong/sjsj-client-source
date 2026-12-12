package func.stormSoonCome
{
   import data.GameData;
   import func.dongzhuoExchange.protocal.DongzhuoSend;
   import newFunc.dailyQuestioning.DailyQuestioningSend;
   
   public class StormSoonComeControl
   {
      
      private static var m_instance:StormSoonComeControl;
      
      private var m_panel:StormSoonComePanel;
      
      public var m_state:int;
      
      private var m_exchangPanel:StormSoonCommitPanel;
      
      public var m_resArr:Array;
      
      private var m_exchangeArr:Array;
      
      public var m_boxArr:Array;
      
      public function StormSoonComeControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : StormSoonComeControl
      {
         if(!m_instance)
         {
            m_instance = new StormSoonComeControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new StormSoonComePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         ZhenZhangLiaoSend.requestAllData();
         DailyQuestioningSend.requestBeastBagData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openPanelFromChuo(param1:int) : void
      {
         if(!m_panel)
         {
            m_panel = new StormSoonComePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         m_panel.upCurrent(param1);
         DongzhuoSend.requestData();
      }
      
      public function openExchangePanel(param1:StormSoonExchangeData) : void
      {
         if(!m_exchangPanel)
         {
            m_exchangPanel = new StormSoonCommitPanel();
         }
         m_exchangPanel.setData(param1);
         if(!m_exchangPanel.isPopUp)
         {
            m_exchangPanel.show();
         }
         m_exchangPanel.refresh();
      }
      
      public function receiveExchangeData(param1:Array, param2:Array, param3:Array) : void
      {
         m_resArr = param1;
         m_exchangeArr = param2;
         m_boxArr = param3;
         this.updatePanel();
      }
      
      public function getResNum(param1:int) : int
      {
         var _loc2_:int = 0;
         if(!m_resArr)
         {
            return 0;
         }
         _loc2_ = 0;
         while(_loc2_ < m_resArr.length)
         {
            if(m_resArr[_loc2_][0] == param1)
            {
               return int(m_resArr[_loc2_][1]);
            }
            _loc2_++;
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      public function getExchangeNumber(param1:int) : int
      {
         var _loc2_:int = 0;
         if(m_exchangeArr == null)
         {
            return 0;
         }
         _loc2_ = 0;
         while(_loc2_ < m_exchangeArr.length)
         {
            if(param1 == m_exchangeArr[_loc2_][0])
            {
               return int(m_exchangeArr[_loc2_][1]);
            }
            _loc2_++;
         }
         return 0;
      }
   }
}

