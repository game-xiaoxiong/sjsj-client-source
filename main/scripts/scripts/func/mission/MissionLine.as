package func.mission
{
   import utils.StringUtil;
   
   public class MissionLine
   {
      
      public var lineId:int;
      
      public var lineValid:int;
      
      public var taskCond:Array;
      
      public var missionList:Array;
      
      public var isFinished:Boolean;
      
      public function MissionLine(param1:Object)
      {
         var _loc2_:MissionData = null;
         super();
         lineId = param1["LineId"];
         lineValid = param1["LineValid"];
         taskCond = StringUtil.extractStringToIntArray(param1["TakeCond"]);
         missionList = StringUtil.extractStringToIntArray(param1["MissionList"]);
         for each(var _loc3_:int in missionList)
         {
            _loc2_ = DataMissionControl.getInstance().getMissionData(_loc3_);
            if(_loc2_)
            {
               _loc2_.lineId = lineId;
            }
         }
      }
   }
}

