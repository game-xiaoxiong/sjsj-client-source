package func.fakeWolong
{
   import func.mission.DataMissionControl;
   import func.mission.MissionData;
   import func.mission.MissionLine;
   
   public class FakeWolongCfg
   {
      
      public static const PRE_TASK:int = 520;
      
      public static const TASK_ARR:Array = [521,522,523,524,525];
      
      public static const REWARD_ARR:Array = [[12029,5],[12030,1],[30097,10]];
      
      public static const PASS_REWARD:Array = [12029,12030,12031,30097];
      
      public function FakeWolongCfg()
      {
         super();
      }
      
      public static function checkPretaskOver() : Boolean
      {
         var _loc2_:MissionLine = null;
         var _loc1_:MissionData = DataMissionControl.getInstance().getMissionData(520);
         if(!_loc1_)
         {
            return true;
         }
         if(_loc1_.state != 0)
         {
            return false;
         }
         _loc2_ = DataMissionControl.getInstance().getMissionLine(_loc1_.lineId);
         if(!_loc2_ || _loc2_.isFinished)
         {
            return true;
         }
         return false;
      }
   }
}

