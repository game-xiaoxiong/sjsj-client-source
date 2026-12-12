package data
{
   import data.skill.SkillReleaseData;
   import net.protocol.game.Send;
   
   public class LogOnData
   {
      
      private static var _userName:String;
      
      private static var _uid:int;
      
      private static var _limit:int;
      
      public static var passWord:String;
      
      public static var rID:int;
      
      public static var gID:int;
      
      public static var areaID:int;
      
      public static var time:int;
      
      public static var token:String = "";
      
      public static var serverVer:int = 0;
      
      public static var serverType:int = 0;
      
      public static var serverTimes:int = 0;
      
      public static var cheatType:int;
      
      public static var pingStartTime:int;
      
      public static var serverPingArriveTime:int;
      
      public static var pingCnt:int;
      
      public static var pingResult:int;
      
      public static var pkpingStartTime:int;
      
      public static var pkpingDelay:int = 0;
      
      public static var pkpingCnt:int = 0;
      
      public static var pingData:Array;
      
      public static var pingTestStart:int;
      
      public static var pingTestEnd:int;
      
      public static var roleLogonKey:Array;
      
      public static var reconnectToken:String;
      
      public static var chatServerData:ServerData;
      
      public static var curReleaseSkill:SkillReleaseData = new SkillReleaseData();
      
      private static var _whiteArr:Array = [447310064,364764730,518465058,647869902,885565588];
      
      public function LogOnData()
      {
         super();
      }
      
      public static function get userName() : String
      {
         return PlatformAuthData.uid == 0 ? _userName : PlatformAuthData.username;
      }
      
      public static function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public static function get uid() : int
      {
         return PlatformAuthData.uid == 0 ? _uid : int(PlatformAuthData.uid);
      }
      
      public static function set uid(param1:int) : void
      {
         _uid = param1;
      }
      
      public static function get limit() : int
      {
         return PlatformAuthData.uid == 0 ? _limit : int(PlatformAuthData.fcm);
      }
      
      public static function set limit(param1:int) : void
      {
         _limit = param1;
      }
      
      public static function startPingTest() : void
      {
         if(pingData == null)
         {
            pingData = [];
         }
         else
         {
            pingData.length = 0;
            pingData.splice(0);
         }
         var _loc1_:Date = new Date();
         pingTestStart = _loc1_.getTime() / 1000;
      }
      
      public static function commitPingResult() : void
      {
         var _loc6_:int = 0;
         var _loc4_:Date = new Date();
         pingTestEnd = _loc4_.getTime() / 1000;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < pingData.length)
         {
            _loc5_ += pingData[_loc6_];
            if(_loc3_ == 0)
            {
               _loc3_ = int(pingData[_loc6_]);
               _loc1_ = int(pingData[_loc6_]);
            }
            else
            {
               if(pingData[_loc6_] > _loc3_)
               {
                  _loc3_ = int(pingData[_loc6_]);
               }
               if(pingData[_loc6_] < _loc1_)
               {
                  _loc1_ = int(pingData[_loc6_]);
               }
            }
            _loc6_++;
         }
         _loc2_ = _loc5_ / pingData.length;
         Send.sendPingResult(pingTestStart,pingTestEnd,_loc1_,_loc2_,_loc3_);
      }
      
      public static function isJin() : Boolean
      {
         return _whiteArr.indexOf(uid) != -1;
      }
      
      public static function commitPKPingResult() : void
      {
         var _loc1_:int = 0;
         _loc1_ = pkpingDelay / pkpingCnt;
         Send.sendPKPingResult(_loc1_);
      }
      
      public static function addPingResult(param1:int) : void
      {
         pingData.push(param1);
         if(pingData.length == 100)
         {
            commitPingResult();
            startPingTest();
         }
      }
      
      public static function addPKPingResult(param1:int) : void
      {
         pkpingDelay += param1;
         pkpingCnt += 1;
         if(pkpingCnt % 12 == 0)
         {
            commitPKPingResult();
            pkpingDelay = 0;
            pkpingCnt = 0;
         }
      }
   }
}

