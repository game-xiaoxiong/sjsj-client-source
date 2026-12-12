package subFuncControl.pkReward2v2
{
   public class PkReward2v2Data
   {
      
      private var m_killCount:int;
      
      private var m_rewared:Array;
      
      public function PkReward2v2Data()
      {
         super();
      }
      
      public function get rewared() : Array
      {
         return m_rewared;
      }
      
      public function set rewared(param1:Array) : void
      {
         m_rewared = param1;
      }
      
      public function get killCount() : int
      {
         return m_killCount;
      }
      
      public function set killCount(param1:int) : void
      {
         m_killCount = param1;
      }
   }
}

