package data.pata
{
   public class PaTaData
   {
      
      public static const totalFloor:int = 40;
      
      public static var npcId:int;
      
      public static var startFloor:int = 1;
      
      public static var _curFloor:int = 0;
      
      public static var rewardItemID:int;
      
      public static var rewardItemCount:int;
      
      public static var totalTime:int;
      
      public static var passAll:Boolean = false;
      
      public static var exceedPowerFloor:int = -1;
      
      public static var _finishFloor:int = 0;
      
      public static var dataList:Array = [];
      
      public static var heroList:Array = [];
      
      public function PaTaData()
      {
         super();
      }
      
      public static function set finishFloor(param1:int) : void
      {
         _finishFloor = param1;
      }
      
      public static function get finishFloor() : int
      {
         return _finishFloor;
      }
      
      public static function set curFloor(param1:int) : void
      {
         _curFloor = param1;
      }
      
      public static function get curFloor() : int
      {
         return _curFloor;
      }
   }
}

