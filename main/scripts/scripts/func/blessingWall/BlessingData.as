package func.blessingWall
{
   import data.GameData;
   import utils.DateManage;
   
   public class BlessingData
   {
      
      public static const LABEL_COUNT:int = 5;
      
      public static const WALL_DESC_COUNT:int = 14;
      
      public static const WALL_REWARD_COUNT:int = 30;
      
      public var blessingTimeStamp:int;
      
      public var blessingCount:int;
      
      public var blessingReward:Array = [];
      
      private var m_toBeShowArr:Array = [new OneBlessingData(3,"刘备"),new OneBlessingData(1,"曹操"),new OneBlessingData(5,"孙权"),new OneBlessingData(6,"张角"),new OneBlessingData(12,"袁绍")];
      
      private var m_currentAdd:int;
      
      private var m_currentShow:int;
      
      public function BlessingData()
      {
         super();
      }
      
      public function addWord(param1:OneBlessingData) : void
      {
         m_toBeShowArr[m_currentAdd] = param1;
         if(param1.name == GameData.me.name)
         {
            m_currentShow = m_currentAdd - 1;
         }
         m_currentAdd = (m_currentAdd + 1) % 100;
      }
      
      public function getOneWord() : OneBlessingData
      {
         if(m_toBeShowArr.length <= 0)
         {
            return null;
         }
         m_currentShow = (m_currentShow + 1) % m_toBeShowArr.length;
         if(!m_toBeShowArr[m_currentShow])
         {
            m_currentShow = 0;
         }
         return m_toBeShowArr[m_currentShow];
      }
      
      public function getSendBlessNum() : int
      {
         if(!DateManage.getInstance().checkPassedTime(blessingTimeStamp,0))
         {
            return 0;
         }
         return 1;
      }
   }
}

