package ui.uiLoad.base
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import flash.events.EventDispatcher;
   import ui.uiLoad.UILoadControl;
   
   public class AbsControlWithProgress extends EventDispatcher implements IResetResourceWithProgress
   {
      
      protected var m_isLoad:Boolean = true;
      
      protected var m_isOpenPanel:Boolean = false;
      
      protected var m_isCompleted:Boolean = false;
      
      public function AbsControlWithProgress()
      {
         super();
      }
      
      public function loadSwf(param1:String) : void
      {
         if(this.m_isLoad == false)
         {
            return;
         }
         UILoadControl.getInstance().target = this;
         Global.g_ResourcesManager.loadingSwf(param1,this);
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         UILoadControl.getInstance().onComplete(this);
         this.m_isCompleted = true;
         if(this.m_isOpenPanel)
         {
            this.openPanel();
         }
      }
      
      public function openPanel() : void
      {
         this.m_isOpenPanel = true;
      }
      
      public function closePanel() : void
      {
         this.m_isOpenPanel = false;
      }
   }
}

