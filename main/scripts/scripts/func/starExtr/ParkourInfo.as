package func.starExtr
{
   import utils.StringUtil;
   
   public class ParkourInfo
   {
      
      public var passId:int;
      
      public var sceneId:int;
      
      public var rewardList:Array;
      
      public var passType:int;
      
      public var passTime:int;
      
      public var passScore:int;
      
      private var m_parkourList:Array;
      
      public function ParkourInfo(param1:Object)
      {
         super();
         passId = param1["PassId"];
         passType = param1["ParkourType"];
         passTime = int(param1["ParkourTime"]) * 1000;
         passScore = param1["ParkourScore"];
         rewardList = StringUtil.extractStringToArrayInArray(param1["MaxRewardList"]);
         m_parkourList = StringUtil.extractStringToIntArray(param1["ParkourList"]);
      }
      
      public function getOnce() : int
      {
         var _loc1_:int = m_parkourList.length * Math.random();
         return m_parkourList[_loc1_];
      }
   }
}

