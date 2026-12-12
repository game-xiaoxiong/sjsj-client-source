package control.conquer
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import event.LocalEvent;
   import ui.uiLoad.UILoadControl;
   
   public class ConquerResourceControl implements IResetResourceWithProgress
   {
      
      private static var g_instance:ConquerResourceControl;
      
      private var m_loadComplete:Boolean = false;
      
      public function ConquerResourceControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("ConquerResourceControl是单例");
         }
      }
      
      public static function getInstance() : ConquerResourceControl
      {
         if(!g_instance)
         {
            g_instance = new ConquerResourceControl();
         }
         return g_instance;
      }
      
      public function startLoading() : void
      {
         Global.g_ResourcesManager.loadingSwf("ConquerResource",this);
         trace("开始加载过关斩将资源");
         UILoadControl.getInstance().target = this;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         trace("加载过关斩将资源完毕：");
         UILoadControl.getInstance().onComplete(this);
         this.m_loadComplete = true;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("CONQUER_RESOURCE_LOADING_COMPLETE"));
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      public function get complete() : Boolean
      {
         return this.m_loadComplete;
      }
   }
}

