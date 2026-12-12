package ui.room.PKKing
{
   public class PKKingSoulData
   {
      
      private var m_pkTimeToday:int;
      
      private var m_fightWill:int;
      
      private var m_isSoulReward:Boolean;
      
      private var m_currentAddFight:int;
      
      private var m_needMovie:Boolean;
      
      public function PKKingSoulData()
      {
         super();
      }
      
      public function get needMovie() : Boolean
      {
         return m_needMovie;
      }
      
      public function set needMovie(param1:Boolean) : void
      {
         m_needMovie = param1;
      }
      
      public function get currentAddFight() : int
      {
         return m_currentAddFight;
      }
      
      public function set currentAddFight(param1:int) : void
      {
         m_currentAddFight = param1;
      }
      
      public function get isSoulReward() : Boolean
      {
         return m_isSoulReward;
      }
      
      public function set isSoulReward(param1:Boolean) : void
      {
         m_isSoulReward = param1;
      }
      
      public function get fightWill() : int
      {
         return m_fightWill;
      }
      
      public function set fightWill(param1:int) : void
      {
         if(param1 > 0)
         {
            PKKingControl.getInstance().onShowTips();
         }
         m_fightWill = param1;
      }
      
      public function get pkTimeToday() : int
      {
         return m_pkTimeToday;
      }
      
      public function set pkTimeToday(param1:int) : void
      {
         m_pkTimeToday = param1;
      }
   }
}

