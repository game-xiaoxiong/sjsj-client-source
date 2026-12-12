package func.childrensday
{
   import cfg.Global;
   import func.childrensday.river.OneRewardInfo;
   
   public class ChildrensDayData
   {
      
      public static const RIVER_DELAY_TIME:int = 60;
      
      public static const TAOTIE_PASS_ID:int = 111202;
      
      public static const MATERIAL_ID_START:int = 30025;
      
      public static const MATERIAL_ID_COUNT:int = 7;
      
      private static var g_costArr:Array;
      
      private static var g_rewardInfoObj:Object;
      
      public static var zongziArr:Array = [12092,12093,12094,12095];
      
      public static var describeArr:Array = ["(1)赛龙舟","(2)激流冲浪","(3)大战饕餮","(4)三军对垒"];
      
      public static var materialArr:Array = [0,0,0,0,0,0,0];
      
      public static var riverArr:Array = [];
      
      public static var rewardInfoArr:Array = [];
      
      public function ChildrensDayData()
      {
         super();
      }
      
      public static function get costArr() : Array
      {
         var _loc5_:Object = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc7_:Array = null;
         var _loc4_:Array = null;
         if(!g_costArr)
         {
            g_costArr = [];
            _loc5_ = Global.g_ResourcesManager.getResXMLObject("propMaking");
            for each(var _loc2_:Object in _loc5_)
            {
               if(!(_loc2_ is String))
               {
                  _loc8_ = int(_loc2_.PropID);
                  _loc6_ = 0;
                  while(_loc6_ < zongziArr.length)
                  {
                     if(zongziArr[_loc6_] == _loc8_)
                     {
                        break;
                     }
                     _loc6_++;
                  }
                  _loc3_ = [];
                  _loc7_ = String(_loc2_.Cost).split(";");
                  for each(var _loc1_:String in _loc7_)
                  {
                     _loc4_ = _loc1_.split(",");
                     _loc3_[int(_loc4_[0]) - 30025] = int(_loc4_[1]);
                  }
                  g_costArr[_loc6_] = _loc3_;
               }
            }
         }
         return g_costArr;
      }
      
      public static function getRewardInfoById(param1:int) : OneRewardInfo
      {
         if(!rewardInfoArr[param1])
         {
            if(!g_rewardInfoObj)
            {
               g_rewardInfoObj = Global.g_ResourcesManager.getResXMLObject("propThrowDumplingReward");
            }
            if(g_rewardInfoObj[param1])
            {
               rewardInfoArr[param1] = new OneRewardInfo(g_rewardInfoObj[param1]);
            }
         }
         return rewardInfoArr[param1];
      }
   }
}

