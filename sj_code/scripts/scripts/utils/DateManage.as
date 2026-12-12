package utils
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.utils.getTimer;
   
   public class DateManage extends EventDispatcher implements ITween
   {
      
      private static var m_instance:DateManage;
      
      private var m_nowTime:Date;
      
      private var m_counter:int;
      
      private var m_debugTime:Date;
      
      private var m_addTime:int = 0;
      
      private var m_innerTime:Date;
      
      private var m_reportTime:Date;
      
      private var m_innerCheckedTime:Date;
      
      private var m_isHoliday:int = -1;
      
      private var m_todayFirstTime:int;
      
      public function DateManage()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : DateManage
      {
         if(!m_instance)
         {
            m_instance = new DateManage();
         }
         return m_instance;
      }
      
      public static function getDayAfterDay(param1:Date, param2:int) : Date
      {
         var _loc3_:Date = new Date();
         _loc3_.setTime(param1.time + 86400000 * param2);
         return _loc3_;
      }
      
      public static function getFutureDay(param1:int) : Date
      {
         var _loc2_:Date = DateManage.getInstance().getCheckedTime();
         var _loc3_:int = (7 + param1 - _loc2_.dayUTC) % 7;
         return getDayAfterDay(_loc2_,_loc3_);
      }
      
      public static function getFormat(param1:Date, param2:int = 0) : int
      {
         var _loc3_:int = 0;
         switch(param2)
         {
            case 0:
               _loc3_ = param1.fullYearUTC * 10000 + (param1.monthUTC + 1) * 100 + param1.dateUTC;
               break;
            case 1:
               _loc3_ = param1.fullYearUTC * 100 + (param1.monthUTC + 1);
         }
         return _loc3_;
      }
      
      public function get todayFirstTime() : int
      {
         return this.m_todayFirstTime;
      }
      
      private function init() : void
      {
         this.m_nowTime = new Date();
         this.m_innerTime = new Date();
         this.m_reportTime = new Date();
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            this.m_innerTime.setTime(this.m_nowTime.time + this.m_addTime * 1000);
         }
         this.m_innerCheckedTime = new Date();
         this.m_counter = 0;
         this.getTimeFromServer();
         TweenControl.getInstance().addTween(this);
      }
      
      public function getDistanceTime(param1:Date) : Number
      {
         return (param1.time - this.getTime().time) / 1000;
      }
      
      public function getTime() : Date
      {
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            if(Boolean(this.m_debugTime))
            {
               return this.m_debugTime;
            }
            return this.m_innerTime;
         }
         return this.m_nowTime;
      }
      
      public function getReportTime() : Date
      {
         return this.m_reportTime;
      }
      
      public function getDateByStr(param1:String) : Date
      {
         var _loc2_:Date = new Date(param1);
         var _loc3_:Number = _loc2_.time;
         _loc3_ = _loc3_ - _loc2_.timezoneOffset * 60 * 1000 - 480 * 60 * 1000;
         return new Date(_loc3_);
      }
      
      public function getTimeByStr(param1:String) : Number
      {
         var _loc2_:Date = new Date(param1);
         var _loc3_:Number = _loc2_.time;
         return _loc3_ - _loc2_.timezoneOffset * 60 * 1000 - 480 * 60 * 1000;
      }
      
      public function checkPassDayByStr(param1:String, param2:int) : Boolean
      {
         var _loc3_:Date = this.getDateByStr(param1);
         return this.checkPassedTime(_loc3_.time / 1000,param2);
      }
      
      public function checkPassTimeByStr(param1:String) : Boolean
      {
         var _loc2_:Date = this.getDateByStr(param1);
         return _loc2_.time < this.getTime().time;
      }
      
      public function getCheckedTime() : Date
      {
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            this.m_innerCheckedTime.setTime(this.m_nowTime.time + 8 * 3600 * 1000 + this.m_addTime * 1000);
            if(Boolean(this.m_debugTime))
            {
               this.m_innerCheckedTime.setTime(this.m_debugTime.time + 8 * 3600 * 1000 + this.m_addTime * 1000);
               return this.m_innerCheckedTime;
            }
         }
         else
         {
            this.m_innerCheckedTime.setTime(this.m_nowTime.time + 8 * 3600 * 1000);
         }
         return this.m_innerCheckedTime;
      }
      
      public function getCheckedNowTime() : Date
      {
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            this.m_innerCheckedTime.setTime(this.m_nowTime.time + this.m_addTime * 1000);
            if(Boolean(this.m_debugTime))
            {
               this.m_innerCheckedTime.setTime(this.m_debugTime.time + this.m_addTime * 1000);
               return this.m_innerCheckedTime;
            }
         }
         else
         {
            this.m_innerCheckedTime.setTime(this.m_nowTime.time);
         }
         return this.m_innerCheckedTime;
      }
      
      public function setClientDebugTime(param1:Date) : void
      {
         this.m_debugTime = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.TIME_CHANGE_DEBUG));
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function getTodayTimeStamp(param1:Number, param2:Number, param3:Number) : Number
      {
         return (Number(this.m_todayFirstTime) + param1 * 60 * 60 + param2 * 60 + param3) * 1000;
      }
      
      public function resetTime(param1:Number, param2:int) : void
      {
         var _loc3_:Boolean = false;
         if(!this.m_nowTime || Math.abs(this.m_nowTime.time / 1000 - param1) > 10)
         {
            _loc3_ = true;
         }
         this.m_todayFirstTime = param2;
         var _loc4_:Date = new Date(param1 * 1000);
         this.m_nowTime.fullYear = _loc4_.getFullYear();
         this.m_nowTime.date = _loc4_.date;
         this.m_nowTime.month = _loc4_.month;
         this.m_nowTime.hours = _loc4_.hours;
         this.m_nowTime.minutes = _loc4_.minutes;
         this.m_nowTime.seconds = _loc4_.seconds;
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            this.m_innerTime.setTime(this.m_nowTime.time + this.m_addTime * 1000);
         }
         if(_loc3_)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.TIME_CHANGE));
         }
      }
      
      public function refresh(param1:int) : void
      {
         this.m_counter += param1;
         this.m_reportTime.setTime(this.m_reportTime.time + param1);
         if(this.m_counter < 1000)
         {
            return;
         }
         this.m_counter -= 1000;
         this.m_nowTime.seconds += 1;
         if(this.m_nowTime.seconds >= 60)
         {
            this.m_nowTime.seconds -= 60;
            this.m_nowTime.minutes += 1;
         }
         if(this.m_nowTime.minutes >= 60)
         {
            this.m_nowTime.minutes -= 60;
            this.m_nowTime.hours += 1;
         }
         if(this.m_nowTime.hours >= 24)
         {
            this.m_nowTime.hours -= 24;
            this.m_nowTime.date += 1;
         }
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            this.m_innerTime.setTime(this.m_nowTime.time + this.m_addTime * 1000);
         }
      }
      
      private function getTimeFromServer() : void
      {
         var _loc1_:URLLoader = new URLLoader();
         var _loc2_:int = getTimer();
         var _loc3_:URLRequest = new URLRequest("http://sjsj-client.wanwan4399.com/www_sjsj/time2.php?" + _loc2_.toString());
         _loc3_.method = URLRequestMethod.POST;
         _loc1_.dataFormat = URLLoaderDataFormat.TEXT;
         _loc1_.addEventListener(Event.COMPLETE,this.onTimeFinish,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.IO_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.DISK_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.NETWORK_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(IOErrorEvent.VERIFY_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onTimeIOError,false,0,true);
         _loc1_.load(_loc3_);
      }
      
      private function onTimeIOError(param1:Event = null) : void
      {
      }
      
      private function onTimeFinish(param1:Event) : void
      {
         var _loc2_:URLLoader = param1.target as URLLoader;
         var _loc3_:String = _loc2_.data as String;
         var _loc4_:Array = _loc3_.split(" ");
         var _loc5_:String = _loc4_[1];
         var _loc6_:String = _loc4_[2];
         var _loc7_:Array = _loc6_.split(":");
         var _loc8_:Array = _loc5_.split("-");
         var _loc9_:String = _loc8_[0] + "/" + _loc8_[1] + "/" + _loc8_[2] + " " + _loc4_[2];
         var _loc10_:Date = this.getDateByStr(_loc9_);
         this.m_nowTime.setTime(_loc10_.time);
         this.m_reportTime.setTime(_loc10_.time);
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            this.m_innerTime.setTime(this.m_nowTime.time + this.m_addTime * 1000);
         }
      }
      
      public function checkPassedTime(param1:int, param2:int) : Boolean
      {
         var _loc3_:int = (param1 + 28800) / (24 * 3600);
         var _loc4_:int = this.getCheckedTime().time / (24 * 3600 * 1000);
         return Math.abs(_loc4_ - _loc3_) > param2 ? true : false;
      }
      
      public function getPassedTimeAsDay(param1:int) : int
      {
         var _loc2_:int = param1 / (24 * 3600);
         var _loc3_:int = this.getCheckedTime().time / (24 * 3600 * 1000);
         if(_loc2_ > _loc3_)
         {
            return 0;
         }
         return _loc3_ - _loc2_;
      }
      
      public function checkPassedOneWeek(param1:int, param2:int = 0) : Boolean
      {
         var _loc3_:Date = new Date();
         _loc3_.setTime(param1 * 1000 + 8 * 3600 * 1000);
         var _loc4_:Date = this.getCheckedTime();
         if(_loc4_.time < _loc3_.time)
         {
            return false;
         }
         if(_loc4_.time - _loc3_.time > 1000 * 3600 * 24 * 7)
         {
            return true;
         }
         if(_loc4_.time - _loc3_.time > 1000 * 3600 * 24 * 6 && _loc3_.dayUTC == _loc4_.dayUTC)
         {
            return true;
         }
         if(!this.checkBefore(int(_loc3_.dayUTC),int(_loc4_.dayUTC),param2))
         {
            return false;
         }
         return true;
      }
      
      private function checkBefore(param1:int, param2:int, param3:int) : Boolean
      {
         param1 = (param1 + 7 - param3) % 7;
         param2 = (param2 + 7 - param3) % 7;
         if(param1 <= param2)
         {
            return false;
         }
         return true;
      }
      
      public function changeAddTime(param1:int) : void
      {
         this.m_addTime += param1;
         if(!(Boolean(LoadingConf.g_releaseVer) && !LoadingConf.g_insideVer))
         {
            this.m_innerTime.setTime(this.m_nowTime.time + this.m_addTime * 1000);
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.TIME_CHANGE));
      }
      
      public function get isHoliday() : Boolean
      {
         var _loc1_:int = 0;
         if(this.m_isHoliday == 0)
         {
            return false;
         }
         if(this.m_isHoliday == 1)
         {
            return true;
         }
         _loc1_ = this.getCheckedTime().dayUTC;
         if(_loc1_ == 0 || _loc1_ == 6)
         {
            return true;
         }
         return false;
      }
      
      public function setHoliday(param1:Boolean) : void
      {
         if(param1)
         {
            this.m_isHoliday = 1;
         }
         else
         {
            this.m_isHoliday = 0;
         }
      }
      
      public function checkIsInCD(param1:int, param2:int) : Boolean
      {
         if(param1 > this.m_nowTime.time / 1000)
         {
            return false;
         }
         if(param1 + param2 < this.m_nowTime.time / 1000)
         {
            return false;
         }
         return true;
      }
      
      public function getChangeTimeFormat(param1:int) : String
      {
         var _loc5_:String = null;
         var _loc2_:int = int(param1 / 3600);
         param1 -= _loc2_ * 3600;
         var _loc3_:int = int(param1 / 60);
         param1 -= _loc3_ * 60;
         var _loc4_:int = int(param1);
         return this.getTimeFormot(_loc2_) + ":" + this.getTimeFormot(_loc3_) + ":" + this.getTimeFormot(_loc4_);
      }
      
      public function getChangeTimeFormatMS(param1:int) : String
      {
         var _loc5_:String = null;
         var _loc2_:int = int(param1 / 3600);
         param1 -= _loc2_ * 3600;
         var _loc3_:int = int(param1 / 60);
         param1 -= _loc3_ * 60;
         var _loc4_:int = int(param1);
         return this.getTimeFormot(_loc3_) + ":" + this.getTimeFormot(_loc4_);
      }
      
      private function getTimeFormot(param1:int) : String
      {
         if(param1 > 9)
         {
            return "" + param1;
         }
         return "0" + param1;
      }
      
      public function getDistanceMinTimeStr(param1:Date, param2:Date) : String
      {
         var _loc3_:Number = Math.abs(param2.time - param1.time);
         var _loc4_:int = _loc3_ / 1000 / 60 / 60 / 24;
         var _loc5_:int = _loc3_ / 1000 / 60 / 60 % 24;
         var _loc6_:int = _loc3_ / 1000 / 60 % 60;
         return _loc4_ + "天" + _loc5_ + "时" + _loc6_ + "分";
      }
      
      public function getDistanceMinTimeStr1(param1:Number) : String
      {
         var _loc6_:String = null;
         var _loc2_:int = param1 / 1000 / 60 / 60 / 24;
         var _loc3_:int = param1 / 1000 / 60 / 60 % 24;
         var _loc4_:int = param1 / 1000 / 60 % 60;
         var _loc5_:int = param1 / 1000 % 60;
         return _loc2_ + "天" + _loc3_ + "时" + _loc4_ + "分";
      }
      
      public function getTimeEnd(param1:int) : String
      {
         var _loc2_:int = param1 % 60;
         var _loc3_:int = param1 / 60 % 60;
         var _loc4_:String = "";
         var _loc5_:String = "00";
         var _loc6_:String = "";
         if(_loc3_ > 0)
         {
            if(_loc3_.toString().length == 1)
            {
               _loc5_ = "0" + _loc3_.toString();
            }
            else
            {
               _loc5_ = _loc3_.toString();
            }
         }
         if(_loc2_ > 0)
         {
            if(_loc2_.toString().length == 1)
            {
               _loc4_ = "0" + _loc2_.toString();
            }
            else
            {
               _loc4_ = _loc2_.toString();
            }
         }
         else
         {
            _loc4_ = "00";
         }
         _loc6_ = _loc5_ + ":" + _loc4_;
         if(param1 <= 0)
         {
            _loc6_ = "0";
         }
         return _loc6_;
      }
      
      public function getTimeByDate(param1:int, param2:int, param3:int) : Number
      {
         var _loc4_:Date = new Date();
         _loc4_.setFullYear(param1,param2 - 1,param3);
         _loc4_.setHours(0,0,0,0);
         return _loc4_.getTime();
      }
      
      public function getDateStr(param1:Date) : String
      {
         return param1.fullYear.toString() + "年" + (param1.month + 1).toString() + "月" + param1.date.toString() + "日";
      }
      
      public function getDateFull(param1:Date) : String
      {
         return param1.fullYear.toString() + "-" + (param1.month + 1).toString() + "-" + param1.date.toString() + " " + param1.hours + ":" + param1.minutes + ":" + param1.seconds;
      }
      
      public function getDistanceDay(param1:Number, param2:Number) : int
      {
         var _loc3_:Number = param2 - param1;
         return int(Math.ceil(_loc3_ / 1000 / 60 / 60 / 24));
      }
      
      public function getPassedDayByTime(param1:Number, param2:Boolean = true) : int
      {
         if(param2)
         {
            param1 += 8 * 3600 * 1000;
         }
         var _loc3_:int = param1 / (24 * 3600 * 1000);
         var _loc4_:int = this.getCheckedTime().time / (24 * 3600 * 1000);
         return _loc4_ - _loc3_;
      }
      
      public function getPassedDayByTime_justStamp(param1:Number) : int
      {
         var _loc2_:int = param1 / (24 * 3600 * 1000);
         var _loc3_:int = this.getTime().time / (24 * 3600 * 1000);
         return _loc3_ - _loc2_;
      }
      
      public function getPassedMinSecByTime(param1:Number) : Number
      {
         param1 += 8 * 3600 * 1000;
         var _loc2_:int = param1;
         var _loc3_:int = this.getCheckedTime().time;
         return _loc3_ - _loc2_;
      }
      
      public function checkIsSameDay(param1:Number, param2:Number = 0) : Boolean
      {
         if(param2 == 0)
         {
            param2 = DateManage.getInstance().getTime().time / 1000;
         }
         if(int(param1 / 86400) == int(param2 / 86400))
         {
            return true;
         }
         return false;
      }
      
      public function checkDateDay(param1:Number, param2:Number) : int
      {
         return int(param1 / 86400) - int(param2 / 86400);
      }
      
      public function getHourTimest(param1:int) : int
      {
         var _loc2_:Date = DateManage.getInstance().getCheckedNowTime();
         _loc2_.hours = param1;
         _loc2_.minutes = 0;
         _loc2_.seconds = 0;
         return int(_loc2_.time / 1000);
      }
   }
}

