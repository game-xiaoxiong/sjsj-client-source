package utils
{
   import flash.net.*;
   
   public class SharedUtil
   {
      
      public static const LOGIN_ACCOUNT:String = "login_account";
      
      public static const MESSAGE_HISTORY:String = "message_history";
      
      public static const LOGIN_SOCKET:String = "LOGIN_SOCKET";
      
      public static const SYSTEM_MESSAGE_HISTORY:String = "system_message_history";
      
      private static var m_data:SharedObject = null;
      
      public function SharedUtil()
      {
         super();
      }
      
      private static function ready() : void
      {
         try
         {
            m_data = SharedObject.getLocal("savedData");
         }
         catch(err:Error)
         {
            return;
         }
      }
      
      private static function read(param1:String) : *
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
      
      private static function write(param1:String, param2:*) : void
      {
         var key:String = param1;
         var obj:* = param2;
         if(!m_data)
         {
            ready();
         }
         if(Boolean(m_data))
         {
            m_data.data[key] = obj;
            try
            {
               m_data.flush(10000);
            }
            catch(err:Error)
            {
            }
         }
      }
      
      public static function readMessageHistory(param1:String) : Array
      {
         var _loc2_:Object = read(SharedUtil.MESSAGE_HISTORY);
         if(Boolean(_loc2_))
         {
            if(_loc2_[param1] is Array)
            {
               return _loc2_[param1] as Array;
            }
         }
         return [];
      }
      
      public static function saveMessageHistory(param1:String, param2:Array) : void
      {
         var _loc3_:Object = read(SharedUtil.MESSAGE_HISTORY);
         if(!_loc3_)
         {
            _loc3_ = {};
         }
         var _loc4_:Array = _loc3_[param1] as Array;
         if(!_loc4_)
         {
            _loc4_ = [];
         }
         var _loc5_:int = 0;
         while(_loc5_ < param2.length)
         {
            _loc4_.push(String(param2[_loc5_]));
            _loc5_++;
         }
         _loc3_[param1] = _loc4_;
         write(SharedUtil.MESSAGE_HISTORY,_loc3_);
      }
      
      public static function saveSystemMessageForHistory(param1:String, param2:*) : void
      {
         var _loc3_:Object = read(SharedUtil.SYSTEM_MESSAGE_HISTORY);
         if(!_loc3_)
         {
            _loc3_ = {};
         }
         var _loc4_:Array = _loc3_[param1] as Array;
         if(!_loc4_)
         {
            _loc4_ = [];
         }
         _loc4_.push(param2);
         _loc3_[param1] = _loc4_;
         write(SharedUtil.SYSTEM_MESSAGE_HISTORY,_loc3_);
      }
      
      public static function readSystemMessageForShow(param1:String) : Array
      {
         var _loc2_:Object = read(SharedUtil.SYSTEM_MESSAGE_HISTORY);
         if(Boolean(_loc2_))
         {
            if(_loc2_[param1] is Array)
            {
               return _loc2_[param1] as Array;
            }
         }
         return [];
      }
      
      public static function readLoginAccount() : String
      {
         return read(LOGIN_ACCOUNT) as String;
      }
      
      public static function writeLoginAccount(param1:String) : void
      {
         var _loc2_:String = readLoginAccount();
         if(!_loc2_)
         {
            _loc2_ = "";
         }
         if(_loc2_ != param1)
         {
            m_data.clear();
         }
         write(LOGIN_ACCOUNT,param1);
      }
      
      public static function readLastSocket() : Array
      {
         return read(LOGIN_SOCKET) as Array;
      }
      
      public static function writeLastSocket(param1:String, param2:int) : void
      {
         var _loc3_:Array = new Array();
         _loc3_[0] = param1;
         _loc3_[1] = param2;
         write(LOGIN_SOCKET,_loc3_);
      }
      
      public static function deleteChatMessage(param1:String) : void
      {
         var _loc2_:Object = read(SharedUtil.MESSAGE_HISTORY);
         if(Boolean(_loc2_))
         {
            if(_loc2_[param1] is Array)
            {
               _loc2_[param1] = [];
            }
         }
         write(SharedUtil.MESSAGE_HISTORY,_loc2_);
      }
   }
}

