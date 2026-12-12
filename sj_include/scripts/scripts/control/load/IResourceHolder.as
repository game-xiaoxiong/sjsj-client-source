package control.load
{
   import control.particle.IRandomImgHolder;
   import flash.media.Sound;
   
   public interface IResourceHolder extends IBitmapDataHolder, IRandomImgHolder
   {
      
      function loadingSound(param1:String, param2:* = null) : void;
      
      function getSound(param1:String, param2:IResetResource = null, param3:* = null, param4:int = 0) : Sound;
      
      function putSound(param1:String, param2:Sound) : void;
      
      function deleteRes(param1:String) : void;
      
      function loadingSwf(param1:String, param2:IResetResource) : void;
      
      function loadingModule(param1:String, param2:IResetResource) : void;
      
      function loadingMiniGame(param1:String, param2:IResetResource) : void;
      
      function loadingBitmap(param1:String, param2:IResetResource) : void;
      
      function onSwfLoadingCompleted(param1:String) : void;
      
      function loadLocalResource(param1:String) : void;
      
      function putLocalResource(param1:String, param2:Object) : void;
      
      function getLocalResource(param1:String, param2:IResetResource = null, param3:* = null) : *;
   }
}

