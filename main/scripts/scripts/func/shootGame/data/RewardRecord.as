package func.shootGame.data
{
   import data.PlayerData;
   
   public class RewardRecord
   {
      
      private var m_name:String;
      
      private var m_rewardId:int;
      
      private var m_goldVal:int;
      
      private var m_playerData:PlayerData;
      
      public function RewardRecord()
      {
         super();
      }
      
      public function get playerData() : PlayerData
      {
         if(m_playerData == null)
         {
            m_playerData = new PlayerData();
         }
         return m_playerData;
      }
      
      public function set playerData(param1:PlayerData) : void
      {
         m_playerData = param1;
      }
      
      public function get goldVal() : int
      {
         return m_goldVal;
      }
      
      public function set goldVal(param1:int) : void
      {
         m_goldVal = param1;
      }
      
      public function get rewardId() : int
      {
         return m_rewardId;
      }
      
      public function set rewardId(param1:int) : void
      {
         m_rewardId = param1;
      }
      
      public function get name() : String
      {
         return m_name;
      }
      
      public function set name(param1:String) : void
      {
         m_name = param1;
      }
   }
}

