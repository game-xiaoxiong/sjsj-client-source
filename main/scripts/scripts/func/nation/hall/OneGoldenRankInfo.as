package func.nation.hall
{
   import data.PlayerData;
   
   public class OneGoldenRankInfo
   {
      
      public var rank:int;
      
      public var nation:int;
      
      public var contribute:int;
      
      public var playerData:PlayerData;
      
      public function OneGoldenRankInfo()
      {
         super();
         playerData = new PlayerData();
      }
   }
}

