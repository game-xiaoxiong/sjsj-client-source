package utils
{
   import com.unicom.UnicomRateCount;
   import data.GameData;
   import data.ServerList;
   import flash.events.ErrorEvent;
   
   public class SystemUtils
   {
      
      public function SystemUtils()
      {
         super();
      }
      
      public static function onUncaughtError(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc2_:String = Object(param1).error.getStackTrace();
         if(!_loc2_)
         {
            if(Object(param1).error is Error)
            {
               _loc2_ = "Error:" + Error(Object(param1).error).message;
            }
            else if(Object(param1).error is ErrorEvent)
            {
               _loc2_ = "ErrorEvent:" + ErrorEvent(Object(param1).error).text;
            }
            else
            {
               _loc2_ = "Thrown Object:" + Object(param1).error.toString();
            }
         }
         if(Boolean(_loc2_) && _loc2_ != "")
         {
            _loc3_ = _loc2_.split("\n\tat");
         }
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:Date = DateManage.getInstance().getTime();
         var _loc6_:String = DateManage.getInstance().getDateStr(_loc5_);
         _loc6_ += " " + _loc5_.getHours() + ":" + _loc5_.getMinutes() + ":" + _loc5_.getSeconds();
         var _loc7_:String = _loc3_[0];
         var _loc8_:String = "";
         var _loc9_:String = "";
         var _loc10_:String = "";
         if(Boolean(_loc3_[1]))
         {
            _loc8_ = _loc3_[1];
         }
         if(Boolean(_loc3_[2]))
         {
            _loc9_ = _loc3_[2];
         }
         if(Boolean(_loc3_[3]))
         {
            _loc10_ = _loc3_[3];
         }
         var _loc11_:Array = new Array({
            "lineId":ServerList.lineId,
            "uid":GameData.me.id,
            "userName":GameData.me.name,
            "date":_loc6_,
            "error1":_loc7_,
            "error2":_loc8_,
            "error3":_loc9_,
            "error4":_loc10_
         });
         if(_loc8_ != "" || _loc9_ != "" || _loc10_ != "")
         {
            ReportErrorLogUtils.send(_loc11_,"errorMessageLog");
            UnicomRateCount.GetInstance("sjsj").SendNetErrorLog(UnicomRateCount.UNCAUGHT_EVENT,0,_loc2_,ServerList.gameIp,ServerList.gamePort);
         }
      }
      
      public static function sendClientError(param1:String) : void
      {
      }
   }
}

