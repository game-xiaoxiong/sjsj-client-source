package func.awakeWeaponSystem.configData
{
   public class JumpPointElement
   {
      
      private var m_jumpType:int;
      
      private var m_jumpArg1:int;
      
      public function JumpPointElement(param1:int, param2:int)
      {
         super();
         m_jumpArg1 = param2;
         m_jumpType = param1;
      }
      
      public function get jumpArg1() : int
      {
         return m_jumpArg1;
      }
      
      public function get jumpType() : int
      {
         return m_jumpType;
      }
   }
}

