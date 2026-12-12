package ui.log
{
   import cfg.*;
   import control.ui.*;
   import ui.PopUpControl;
   
   public class LogManager
   {
      
      public static const LOG_TYPE_TRACE:int = 0;
      
      public static const LOG_TYPE_GAME:int = 1;
      
      public static const LOG_TYPE_ALL:int = 100;
      
      private static const MAX_LIMIT:int = 20;
      
      private static var s_logType:int = 100;
      
      private static var s_logTimeShow:Boolean = true;
      
      private static var s_date:Date;
      
      private static var s_logPanel:LogPanel;
      
      private static var s_traceArr:Array = [];
      
      private static var s_gameArr:Array = [];
      
      private static var s_allArr:Array = [];
      
      public function LogManager()
      {
         super();
      }
      
      public static function get logType() : int
      {
         return s_logType;
      }
      
      public static function set logType(param1:int) : void
      {
         s_logType = param1;
      }
      
      public static function get logTimeShow() : Boolean
      {
         return s_logTimeShow;
      }
      
      public static function set logTimeShow(param1:Boolean) : void
      {
         s_logTimeShow = param1;
      }
      
      public static function TraceMonsterXY(... rest) : void
      {
         if(staticCFG.debugMode != 1)
         {
            return;
         }
      }
      
      public static function logTrace(... rest) : void
      {
         if(staticCFG.debugMode == 1)
         {
         }
      }
      
      public static function logGameTip(param1:int, param2:String = null) : void
      {
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:int = param1;
         var _loc6_:String = param2;
         _loc3_ = Global.g_ResourcesManager.getResXML("errorCFG");
         _loc4_ = _loc3_.item.(@id == _loc5_).@text;
         if(_loc6_)
         {
            logGame(_loc5_,_loc4_,_loc6_);
         }
         else
         {
            logGame(_loc5_,_loc4_);
         }
      }
      
      private static function logGame(... rest) : void
      {
         if(s_logTimeShow)
         {
            s_gameArr.push(String(rest).slice() + getSysTime() + " <br>");
         }
         else
         {
            s_gameArr.push(String(rest).slice() + " <br>");
         }
         arrIndexLimit(s_gameArr,20);
         if(s_logPanel && (s_logType == 1 || s_logType == 100))
         {
            s_logPanel.traceStr(s_gameArr.toString());
         }
         var _loc2_:String = rest[rest.length - 1] + getSysTime();
         ChatControl.getInstance().addChatStrMsg(_loc2_);
      }
      
      public static function showLog() : void
      {
         var _loc1_:Array = null;
         if(staticCFG.debugMode == 0)
         {
            return;
         }
         if(!s_logPanel)
         {
            s_logPanel = new LogPanel();
            s_logPanel.setActualSize(335,420);
            s_logPanel.move(1000 - s_logPanel.width,560 - s_logPanel.height - 60);
            s_logPanel.title = "日志";
         }
         if(s_logPanel.isPopUp == false)
         {
            PopUpControl.addPopUp(s_logPanel);
         }
         else
         {
            PopUpControl.removePopUp(s_logPanel);
         }
         switch(s_logType)
         {
            case 0:
               _loc1_ = s_traceArr;
               break;
            case 1:
               _loc1_ = s_gameArr;
               break;
            case 100:
               s_allArr = s_traceArr.concat(s_gameArr);
               _loc1_ = s_allArr;
         }
         if(s_logPanel)
         {
            s_logPanel.traceStr(_loc1_.toString());
         }
      }
      
      private static function getSysTime() : String
      {
         var _loc1_:String = " ";
         s_date = new Date();
         _loc1_ += s_date.getFullYear() + "-";
         _loc1_ += s_date.getMonth() + 1 + "-";
         _loc1_ += s_date.getDate() + " ";
         _loc1_ += s_date.getHours() + ":";
         _loc1_ += s_date.getMinutes() + ":";
         return _loc1_ + s_date.getSeconds();
      }
      
      private static function arrIndexLimit(param1:Array, param2:int) : void
      {
         if(param1.length > param2)
         {
            param1.splice(0,param1.length - param2);
         }
      }
      
      public static function arrClear() : void
      {
         if(s_allArr)
         {
            s_allArr.splice(0);
         }
         if(s_gameArr)
         {
            s_gameArr.splice(0);
         }
         if(s_traceArr)
         {
            s_traceArr.splice(0);
         }
      }
   }
}

