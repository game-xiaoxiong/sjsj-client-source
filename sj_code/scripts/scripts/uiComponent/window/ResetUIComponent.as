package uiComponent.window
{
   import cfg.Global;
   import control.AbsSceneManager;
   import control.ILoadingBar;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import ui.uiLoad.ModuleLoadControl;
   import ui.uiLoad.UILoadControl;
   import wx.core.UIComponent;
   
   public class ResetUIComponent extends UIComponent implements IResetResourceWithProgress
   {
      
      protected var m_resourceList:Array;
      
      protected var m_resLength:int;
      
      protected var m_progress:Number;
      
      protected var m_needShowAfterChildren:Boolean;
      
      protected var m_barType:int = 1;
      
      protected var m_loadingBar:ILoadingBar;
      
      protected var m_startLoad:Boolean;
      
      protected var m_loadCompleted:Boolean;
      
      public function ResetUIComponent()
      {
         super();
      }
      
      public function get loadCompleted() : Boolean
      {
         return this.m_loadCompleted;
      }
      
      override protected function initialize() : void
      {
         if(initialized)
         {
            return;
         }
         m_layer = AbsSceneManager.LAYER_UI;
         tabEnabled = false;
      }
      
      protected function addResourceArr(param1:Array) : void
      {
         if(!param1)
         {
            return;
         }
         if(!this.m_resourceList)
         {
            this.m_resourceList = param1;
            return;
         }
         this.m_resourceList = this.m_resourceList.concat(param1);
      }
      
      override public function show() : void
      {
         this.m_needShowAfterChildren = true;
         super.show();
         if(this.m_startLoad == false)
         {
            this.startLoad();
            return;
         }
         this.invalidateDisplayList();
      }
      
      protected function startLoad() : void
      {
         if(Boolean(this.m_resourceList) && this.m_resourceList.length > 0)
         {
            this.m_resLength = this.m_resourceList.length;
         }
         switch(this.m_barType)
         {
            case 1:
               this.m_loadingBar = ModuleLoadControl.getInstance();
               break;
            case 2:
               this.m_loadingBar = UILoadControl.getInstance();
         }
         if(this.m_needShowAfterChildren == false)
         {
            this.m_loadingBar = null;
         }
         if(Boolean(this.m_loadingBar))
         {
            this.m_loadingBar.target = this;
         }
         this.m_startLoad = true;
         this.m_loadCompleted = false;
         this.resetResource(null);
      }
      
      public function onProgress(param1:Number) : void
      {
         this.m_progress = (this.m_resLength - this.m_resourceList.length - 1 + param1) / Number(this.m_resLength);
         if(Boolean(this.m_loadingBar))
         {
            this.m_loadingBar.onProgress(param1,this);
         }
      }
      
      public function justLoad() : void
      {
         this.m_needShowAfterChildren = false;
         if(this.m_startLoad == false)
         {
            this.startLoad();
            return;
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(Boolean(this.m_resourceList) && this.m_resourceList.length > 0)
         {
            Global.g_ResourcesManager.loadingSwf(this.m_resourceList.pop(),this);
         }
         else
         {
            this.onLoadingCompleted();
         }
      }
      
      protected function onLoadingCompleted() : void
      {
         this.m_loadCompleted = true;
         createChildren();
         pushAllMovingObjects();
         childrenCreated();
         initializationComplete();
         if(Boolean(this.m_loadingBar))
         {
            this.m_loadingBar.onComplete(this);
         }
      }
      
      override protected function invalidateDisplayList() : void
      {
         if(this.m_loadCompleted == false)
         {
            return;
         }
         super.invalidateDisplayList();
      }
   }
}

