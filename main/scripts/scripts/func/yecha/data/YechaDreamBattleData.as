package func.yecha.data
{
   import flash.utils.Dictionary;
   
   public class YechaDreamBattleData
   {
      
      public const DREAMBATTLE_GROUP_NORMAL:int = 131;
      
      public const DREAMBATTLE_GROUP_HARD:int = 133;
      
      public const DREAMBATTLE_ROOM_NORMAL:int = 131902;
      
      public const DREAMBATTLE_ROOM_HARD:int = 133802;
      
      private var m_dicTittle:Dictionary;
      
      private var m_iCurTittle:int;
      
      public function YechaDreamBattleData()
      {
         super();
      }
      
      public function set curTittile(param1:int) : void
      {
         m_iCurTittle = param1;
      }
      
      public function get curTittile() : int
      {
         return m_iCurTittle;
      }
      
      public function set tittleArray(param1:Dictionary) : void
      {
         m_dicTittle = param1;
      }
      
      public function get tittleArray() : Dictionary
      {
         return m_dicTittle;
      }
   }
}

