package func.kingdom.ghostInvasion
{
   public class GhostInvasionData
   {
      
      public var defeatList:Vector.<int> = new Vector.<int>();
      
      public var currentPlayerId:int = -1;
      
      public function GhostInvasionData()
      {
         super();
      }
      
      public function checkIsDefeated(param1:int = -1) : Boolean
      {
         if(param1 == -1)
         {
            param1 = currentPlayerId;
         }
         if(defeatList.indexOf(param1) == -1)
         {
            return false;
         }
         return true;
      }
   }
}

