package ui.uiLoad.base
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import flash.events.Event;
   import ui.WindowNotClose;
   
   public class AbsLoadingView extends WindowNotClose implements IResetResourceWithProgress
   {
      
      protected var m_resList:Array;
      
      protected var m_resNum:int;
      
      protected var m_callBack:Function;
      
      protected var m_progress:Number;
      
      protected var m_isCompleted:Boolean;
      
      protected var m_isLoading:Boolean;
      
      public function AbsLoadingView()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_resList = [];
         this.m_resNum = 0;
         this.m_isCompleted = false;
         this.m_isLoading = false;
      }
      
      public function startLoad(param1:Function = null) : void
      {
         this.m_callBack = param1;
         this.resetResource(null);
      }
      
      public function pushRes(param1:String) : void
      {
         this.m_resList.push(param1);
         ++this.m_resNum;
         this.m_isCompleted = false;
      }
      
      public function onProgress(param1:Number) : void
      {
         this.m_progress = this.m_resNum * 100 / (this.m_resNum - this.m_resList.length) + param1 * 100 / this.m_resNum;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(this.m_resList.length > 0)
         {
            this.m_isLoading = true;
            Global.g_ResourcesManager.loadingSwf(this.m_resList.pop(),this);
         }
         else
         {
            this.m_isCompleted = true;
            this.onLoadingCompleted();
         }
      }
      
      protected function onLoadingCompleted() : void
      {
         this.m_isCompleted = true;
         if(this.m_callBack != null)
         {
            this.m_callBack();
         }
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

