package func.chaosDemo.logScroll
{
   import data.AbsIconData;
   
   public class logData extends AbsIconData
   {
      
      public var Id:int;
      
      public var playerInfoList:Array;
      
      public var totalDmg:int;
      
      public function logData()
      {
         super();
      }
      
      public function clone() : logData
      {
         var _loc1_:logData = new logData();
         _loc1_.Id = this.Id;
         _loc1_.playerInfoList = this.playerInfoList;
         _loc1_.totalDmg = this.totalDmg;
         return _loc1_;
      }
   }
}

