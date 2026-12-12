package cookie
{
   import flash.net.SharedObject;
   
   public class CookieShared
   {
      
      private var m_time:uint;
      
      private var m_name:String;
      
      private var m_sObject:SharedObject;
      
      public function CookieShared(param1:String = "ShenJiangShiJieStart", param2:uint = 432000)
      {
         super();
         this.m_name = param1;
         this.m_time = param2;
         this.m_sObject = SharedObject.getLocal(this.m_name,"/");
      }
      
      public function clearTimeOut() : void
      {
         var key:String = null;
         var obj:* = this.m_sObject.data.cookie;
         if(obj == undefined)
         {
            return;
         }
         for(key in obj)
         {
            if(obj[key] == undefined || obj[key].time == undefined || this.isTimeOut(obj[key].time))
            {
               delete obj[key];
            }
         }
         this.m_sObject.data.cookie = obj;
         try
         {
            this.m_sObject.flush();
         }
         catch(_err:Error)
         {
         }
      }
      
      private function isTimeOut(param1:uint) : Boolean
      {
         var _loc2_:Date = new Date();
         return param1 + this.m_time < uint(_loc2_.getTime() / 1000);
      }
      
      public function getTimeOut() : uint
      {
         return this.m_time;
      }
      
      public function getName() : String
      {
         return this.m_name;
      }
      
      public function clear() : void
      {
         this.m_sObject.clear();
      }
      
      public function put(param1:String, param2:Object) : Boolean
      {
         var _finish:Boolean = false;
         var obj:Object = null;
         var key:String = param1;
         var value:Object = param2;
         var today:Date = new Date();
         if(!value.time)
         {
            value.time = uint(today.getTime() / 1000);
         }
         if(this.m_sObject.data.cookie == undefined)
         {
            obj = {};
            obj[key] = value;
            this.m_sObject.data.cookie = obj;
         }
         else
         {
            this.m_sObject.data.cookie[key] = value;
         }
         try
         {
            this.m_sObject.flush();
            _finish = true;
         }
         catch(_err:Error)
         {
            _finish = false;
         }
         return _finish;
      }
      
      public function remove(param1:String) : void
      {
         var key:String = param1;
         if(this.contains(key))
         {
            delete this.m_sObject.data.cookie[key];
            try
            {
               this.m_sObject.flush();
            }
            catch(_err:Error)
            {
            }
         }
      }
      
      public function get(param1:String) : Object
      {
         return this.contains(param1) ? this.m_sObject.data.cookie[param1] : null;
      }
      
      public function contains(param1:String) : Boolean
      {
         return this.m_sObject.data.cookie != undefined && this.m_sObject.data.cookie[param1] != undefined;
      }
   }
}

