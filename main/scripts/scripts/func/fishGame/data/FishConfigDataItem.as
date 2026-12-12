package func.fishGame.data
{
   public class FishConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_score:int;
      
      private var m_upSpeed:int;
      
      private var m_swimSpeed:int;
      
      private var m_soulId:int;
      
      private var m_notRepeat:Boolean;
      
      public function FishConfigDataItem(param1:Object)
      {
         super();
         m_id = int(param1["FishGameItemID"]);
         m_score = int(param1["Score"]);
         m_upSpeed = int(param1["UpSpeed"]);
         m_soulId = int(param1["SoulID"]);
         m_swimSpeed = int(param1["SwimSpeed"]);
         m_notRepeat = int(param1["NotRepeat"]) == 1;
      }
      
      public function get notRepeat() : Boolean
      {
         return m_notRepeat;
      }
      
      public function get swimSpeed() : int
      {
         return m_swimSpeed;
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function get upSpeed() : int
      {
         return m_upSpeed * 2;
      }
      
      public function get score() : int
      {
         return m_score;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

