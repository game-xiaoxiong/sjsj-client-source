package func.OldPlayerBack.data
{
   public class OldPlayerBackData
   {
      
      private var m_isOldPlayer:Boolean;
      
      private var m_isGetBackReward:Boolean;
      
      private var m_signDayNum:int;
      
      private var m_isSignIn:Boolean;
      
      private var m_xunyuStatus:int;
      
      public function OldPlayerBackData()
      {
         super();
      }
      
      public function get xunyuStatus() : int
      {
         return m_xunyuStatus;
      }
      
      public function set xunyuStatus(param1:int) : void
      {
         m_xunyuStatus = param1;
      }
      
      public function get canGetXunyu() : Boolean
      {
         return m_xunyuStatus == 1;
      }
      
      public function set isSignIn(param1:Boolean) : void
      {
         m_isSignIn = param1;
      }
      
      public function get isSignIn() : Boolean
      {
         return m_isSignIn;
      }
      
      public function get signDayNum() : int
      {
         return m_signDayNum;
      }
      
      public function set signDayNum(param1:int) : void
      {
         m_signDayNum = param1;
      }
      
      public function get isGetBackReward() : Boolean
      {
         return m_isGetBackReward;
      }
      
      public function set isGetBackReward(param1:Boolean) : void
      {
         m_isGetBackReward = param1;
      }
      
      public function get isOldPlayer() : Boolean
      {
         return m_isOldPlayer;
      }
      
      public function set isOldPlayer(param1:Boolean) : void
      {
         m_isOldPlayer = param1;
      }
   }
}

