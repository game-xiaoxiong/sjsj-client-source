package ui.room.Speed
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class SpeedRankItemData
   {
      
      public var playerId:int;
      
      public var playerName:String;
      
      public var playerSex:int;
      
      public var vip_status:int;
      
      private var m_soulList:Array;
      
      public function SpeedRankItemData()
      {
         super();
         m_soulList = [];
      }
      
      public function addOneSoul(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         m_soulList.push([param1,param3]);
      }
      
      public function getSoul(param1:int) : PropBaseData
      {
         var _loc2_:PropBaseData = null;
         if(this.m_soulList[param1] && this.m_soulList[param1][0])
         {
            _loc2_ = GameData.g_propList.getProp(this.m_soulList[param1][0]);
            if(_loc2_)
            {
               _loc2_.quality = this.m_soulList[param1][1];
            }
            return _loc2_;
         }
         return null;
      }
      
      public function getSoulInfoStr(param1:int) : String
      {
         if(this.m_soulList[param1] && this.m_soulList[param1][0])
         {
            return "{" + this.m_soulList[param1][0] + "," + this.m_soulList[param1][1] + "}";
         }
         return "";
      }
   }
}

