package func.awakeWeaponSystem.protocal
{
   import flash.utils.Dictionary;
   
   public class SoulAwakeInfo
   {
      
      private var m_awakeLevel:int;
      
      private var m_awakeBallHash:Dictionary;
      
      public function SoulAwakeInfo(param1:int, param2:Dictionary)
      {
         super();
         m_awakeBallHash = param2;
         m_awakeLevel = param1;
      }
      
      public function get awakeBallHash() : Dictionary
      {
         return m_awakeBallHash;
      }
      
      public function set awakeBallHash(param1:Dictionary) : void
      {
         m_awakeBallHash = param1;
      }
      
      public function get awakeLevel() : int
      {
         return m_awakeLevel;
      }
      
      public function set awakeLevel(param1:int) : void
      {
         m_awakeLevel = param1;
      }
   }
}

