package utils
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.events.NetStatusEvent;
   import flash.net.SharedObject;
   import flash.net.SharedObjectFlushStatus;
   import flash.utils.ByteArray;
   
   public class SharedUtilRoot
   {
      
      public static const WHEEL_LEVEL:String = "WHEEL_LEVEL";
      
      public static const FASHION_INFO:String = "FASHION_INFO";
      
      public static const DEBUG_USERINFO:String = "DEBUG_USERINFO";
      
      public static const EMOJI_OPEN:String = "EMOJI_OPEN";
      
      public static const TAO_YUAN_MODE:String = "TAO_YUAN_MODE";
      
      private static var m_data:SharedObject = null;
      
      public function SharedUtilRoot()
      {
         super();
      }
      
      private static function ready() : void
      {
         try
         {
            m_data = SharedObject.getLocal("savedData","/");
            m_data.addEventListener(NetStatusEvent.NET_STATUS,onSharedObjectStatusChanged);
         }
         catch(err:Error)
         {
            return;
         }
      }
      
      private static function onSharedObjectStatusChanged(param1:NetStatusEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.FLASH_SO_CLOSE));
      }
      
      public static function read(param1:String) : *
      {
         if(!m_data)
         {
            ready();
         }
         if(Boolean(m_data))
         {
            return m_data.data[param1];
         }
         return null;
      }
      
      public static function write(param1:String, param2:*) : void
      {
         var flushStatus:String = null;
         var key:String = param1;
         var obj:* = param2;
         if(!m_data)
         {
            ready();
         }
         if(Boolean(m_data))
         {
            flushStatus = null;
            m_data.data[key] = obj;
            try
            {
               flushStatus = m_data.flush(1024 * 1024 * 8);
            }
            catch(err:Error)
            {
            }
            if(flushStatus == SharedObjectFlushStatus.PENDING)
            {
               Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.FLASH_SO_POPUP));
            }
         }
      }
      
      public static function readFashionInfo(param1:String) : Object
      {
         var _loc2_:Array = read(FASHION_INFO) as Array;
         if(!_loc2_)
         {
            return null;
         }
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc2_[_loc4_]["acc"] == param1)
            {
               _loc3_ = _loc2_[_loc4_];
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function writeFashionInfo(param1:String, param2:String, param3:ByteArray) : void
      {
         var _loc4_:Array = read(FASHION_INFO) as Array;
         if(!_loc4_)
         {
            _loc4_ = [];
         }
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_.length)
         {
            if(_loc4_[_loc6_]["acc"] == param1)
            {
               _loc5_ = _loc4_[_loc6_];
               break;
            }
            _loc6_++;
         }
         if(_loc5_ == null)
         {
            if(_loc4_.length >= 5)
            {
               _loc4_.sortOn("time",Array.NUMERIC | Array.DESCENDING);
               _loc4_.pop();
            }
            _loc5_ = {"acc":param1};
            _loc4_.push(_loc5_);
         }
         var _loc7_:Date = new Date();
         _loc5_["time"] = uint(_loc7_.getTime() / 1000);
         _loc5_["info"] = param2;
         _loc5_["img"] = param3;
         _loc4_.sortOn("time",Array.NUMERIC | Array.DESCENDING);
         write(FASHION_INFO,_loc4_);
      }
      
      public static function readDebugUserInfo() : Array
      {
         var _loc1_:Array = read(DEBUG_USERINFO) as Array;
         if(!_loc1_)
         {
            return [];
         }
         return _loc1_;
      }
      
      public static function writeDebugUserInfo(param1:String) : int
      {
         var _loc2_:Array = readDebugUserInfo();
         if(!_loc2_)
         {
            _loc2_ = [];
         }
         if(param1 == "clear_all")
         {
            _loc2_ = [];
            write(DEBUG_USERINFO,_loc2_);
            return 2;
         }
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == param1)
            {
               return 1;
            }
            _loc3_++;
         }
         _loc2_.push(param1);
         write(DEBUG_USERINFO,_loc2_);
         return 0;
      }
   }
}

