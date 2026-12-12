package func.barracks.data
{
   import data.PlayerData;
   import flash.utils.Dictionary;
   
   public class BarracksPlayerData
   {
      
      public var playerData:PlayerData;
      
      public var hashData:Dictionary;
      
      public function BarracksPlayerData()
      {
         super();
         playerData = new PlayerData();
         hashData = new Dictionary();
         hashData[1] = 0;
         hashData[2] = 0;
         hashData[3] = 0;
         hashData[4] = 0;
         hashData[10] = 0;
         hashData[11] = 0;
         hashData[6] = 0;
         hashData[5] = 0;
      }
   }
}

