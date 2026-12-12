package func.anniversary.blessingWall
{
   import data.GameData;
   import func.blessingWall.OneBlessingData;
   
   public class AnniversaryBlessingData
   {
      
      public static const LABEL_COUNT:int = 5;
      
      public static const VOTE_PAGE:int = 12;
      
      public static const WALL_DESC_COUNT:int = 24;
      
      public static const BLESSING_REWARD_COUNT:int = 14;
      
      public var voteDataArr:Array = [];
      
      public var voteTime:Array = [];
      
      public var blessingReward:Array = [];
      
      public var blessingTimeStamp:int;
      
      public var blessingCount:int;
      
      private var m_toBeShowArr:Array = [new OneBlessingData(24 * Math.random() + 1,"刘备"),new OneBlessingData(24 * Math.random() + 1,"曹操"),new OneBlessingData(24 * Math.random() + 1,"孙权"),new OneBlessingData(24 * Math.random() + 1,"张角"),new OneBlessingData(24 * Math.random() + 1,"袁绍")];
      
      private var m_currentAdd:int;
      
      private var m_currentShow:int;
      
      public function AnniversaryBlessingData()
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
   }
}

