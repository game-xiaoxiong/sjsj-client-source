package control.load
{
   public interface IProxyMsg
   {
      
      function get data() : *;
      
      function get resourceType() : int;
      
      function get type() : int;
      
      function set type(param1:int) : void;
      
      function get url() : String;
      
      function set url(param1:String) : void;
      
      function get name() : String;
      
      function set name(param1:String) : void;
      
      function get fileDir() : String;
      
      function set fileDir(param1:String) : void;
      
      function get timeoutTime() : int;
      
      function set timeoutTime(param1:int) : void;
      
      function get isTimeoutReload() : Boolean;
      
      function set isTimeoutReload(param1:Boolean) : void;
      
      function set param(param1:*) : void;
      
      function get param() : *;
      
      function set filterColor(param1:int) : void;
      
      function get filterColor() : int;
      
      function get needProgress() : Boolean;
      
      function onProgress(param1:Number) : void;
      
      function complete(param1:Object) : Boolean;
      
      function pushResetResource(param1:IResetResource) : void;
   }
}

