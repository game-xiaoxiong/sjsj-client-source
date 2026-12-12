package module
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import wx.core.UIComponent;
   
   public class AbsModule extends UIComponent implements IModule, IResetResourceWithProgress
   {
      
      protected var m_isComplete:Boolean = false;
      
      protected var m_progress:Number;
      
      protected var m_resLength:int;
      
      protected var m_resList:Array = [];
      
      protected var m_bitmapResList:Array = [];
      
      protected var m_bitmapResLength:int;
      
      protected var m_isLoading:Boolean;
      
      protected var m_isOpen:Boolean;
      
      public function AbsModule()
      {
         super();
         closeByEsc = false;
      }
      
      public function init() : void
      {
      }
      
      public function loadSwf(param1:String, param2:Boolean = true) : void
      {
         if(this.m_isLoading == true)
         {
            return;
         }
         this.m_isLoading = param2;
         if(!param2)
         {
            this.m_resList.push(param1);
         }
         else
         {
            this.m_resLength = this.m_resList.length + 1;
            this.m_bitmapResLength = this.m_bitmapResList.length + 1;
            Global.g_ResourcesManager.loadingSwf(param1,this);
         }
      }
      
      public function loadBitmap(param1:String, param2:Boolean = true) : void
      {
         if(this.m_isLoading == true)
         {
            return;
         }
         this.m_isLoading = param2;
         if(!param2)
         {
            this.m_bitmapResList.push(param1);
         }
         else
         {
            this.m_resLength = this.m_resList.length + 1;
            this.m_bitmapResLength = this.m_bitmapResList.length + 1;
            Global.g_ResourcesManager.loadingBitmap(param1,this);
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         var _loc2_:String = null;
         if(this.m_bitmapResList.length > 0)
         {
            _loc2_ = this.m_bitmapResList.pop();
            Global.g_ResourcesManager.loadingBitmap(_loc2_,this);
         }
         else if(this.m_resList.length > 0)
         {
            _loc2_ = this.m_resList.pop();
            Global.g_ResourcesManager.loadingSwf(_loc2_,this);
         }
         else
         {
            this.m_isComplete = true;
            this.onloadingCompleted();
         }
      }
      
      public function onloadingCompleted() : void
      {
      }
      
      public function onProgress(param1:Number) : void
      {
         this.m_progress = (this.m_bitmapResLength - this.m_bitmapResList.length + this.m_resLength - this.m_resList.length - 1 + param1) / Number(this.m_resLength + this.m_bitmapResLength);
      }
      
      public function openPanel() : void
      {
         this.m_isOpen = true;
      }
      
      public function closePanel() : void
      {
         this.m_isOpen = false;
      }
      
      public function openOrClosePanel() : void
      {
         this.m_isOpen = true;
      }
      
      public function isOpen() : Boolean
      {
         return this.m_isOpen;
      }
   }
}

