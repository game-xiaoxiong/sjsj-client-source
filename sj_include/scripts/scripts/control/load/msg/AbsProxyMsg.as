package control.load.msg
{
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import control.load.IResetResourceWithProgress;
   import control.load.ProxyLoadControl;
   import control.load.ProxyMsgControl;
   
   public class AbsProxyMsg implements IProxyMsg
   {
      
      public static const RESOURCE_TYPE_BITMAP:int = 1;
      
      public static const RESOURCE_TYPE_BYTE:int = 2;
      
      public static const RESOURCE_TYPE_SWF:int = 3;
      
      public static const RESOURCE_TYPE_SOUND:int = 4;
      
      public static const RESOURCE_TYPE_ACTIVITY:int = 5;
      
      public static const RESOURCE_TYPE_NEWSPAPER:int = 6;
      
      public static const RESOURCE_TYPE_MODULE:int = 7;
      
      public static const RESOURCE_TYPE_MINIGAME:int = 8;
      
      public static const RESOURCE_LOCAL_SOUND:int = 9;
      
      protected var m_type:int;
      
      protected var m_url:String;
      
      protected var m_name:String;
      
      protected var m_fileDir:String;
      
      protected var m_timeoutTime:int = 60000;
      
      protected var m_isTimeoutReload:Boolean;
      
      protected var m_param:*;
      
      protected var m_resetResources:Array;
      
      protected var m_filterColor:int;
      
      protected var m_resourceType:int;
      
      protected var m_data:*;
      
      private var m_needProgress:Boolean;
      
      public function AbsProxyMsg()
      {
         super();
         this.m_resetResources = new Array();
      }
      
      public function pushResetResource(param1:IResetResource) : void
      {
         if(this.m_resetResources.indexOf(param1) < 0)
         {
            this.m_resetResources.push(param1);
         }
         if(param1 is IResetResourceWithProgress)
         {
            this.m_needProgress = true;
         }
      }
      
      public function get needProgress() : Boolean
      {
         return this.m_needProgress;
      }
      
      public function onProgress(param1:Number) : void
      {
         var _loc2_:IResetResource = null;
         for each(_loc2_ in this.m_resetResources)
         {
            if(_loc2_ is IResetResourceWithProgress)
            {
               (_loc2_ as IResetResourceWithProgress).onProgress(param1);
            }
         }
      }
      
      public function get param() : *
      {
         return this.m_param;
      }
      
      public function set param(param1:*) : void
      {
         this.m_param = param1;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function set type(param1:int) : void
      {
         this.m_type = param1;
      }
      
      public function get url() : String
      {
         return this.m_url;
      }
      
      public function set url(param1:String) : void
      {
         this.m_url = param1;
      }
      
      public function set name(param1:String) : void
      {
         this.m_name = param1;
      }
      
      public function get name() : String
      {
         return this.m_name;
      }
      
      public function set fileDir(param1:String) : void
      {
         this.m_fileDir = param1;
      }
      
      public function get fileDir() : String
      {
         return this.m_fileDir;
      }
      
      public function get timeoutTime() : int
      {
         return this.m_timeoutTime;
      }
      
      public function set timeoutTime(param1:int) : void
      {
         this.m_timeoutTime = param1;
      }
      
      public function get isTimeoutReload() : Boolean
      {
         return this.m_isTimeoutReload;
      }
      
      public function set isTimeoutReload(param1:Boolean) : void
      {
         this.m_isTimeoutReload = param1;
      }
      
      public function complete(param1:Object) : Boolean
      {
         var _loc2_:IResetResource = null;
         this.m_data = param1;
         var _loc3_:int = 0;
         while(_loc3_ < this.m_resetResources.length)
         {
            _loc2_ = this.m_resetResources[_loc3_];
            _loc2_.resetResource(this);
            _loc3_++;
         }
         this.destroy();
         return true;
      }
      
      public function get data() : *
      {
         return this.m_data;
      }
      
      protected function destroy() : void
      {
         this.m_data = null;
         this.m_resetResources.length = 0;
         this.m_resetResources = null;
         this.m_param = null;
         ProxyMsgControl.getInstance().removeProxyMsg(this);
         ProxyLoadControl.getInstance().removeProxyMsg(this);
      }
      
      public function get filterColor() : int
      {
         return this.m_filterColor;
      }
      
      public function set filterColor(param1:int) : void
      {
         this.m_filterColor = param1;
      }
      
      public function get resourceType() : int
      {
         return this.m_resourceType;
      }
   }
}

