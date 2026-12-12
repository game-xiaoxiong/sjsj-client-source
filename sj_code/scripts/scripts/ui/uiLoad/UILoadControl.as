package ui.uiLoad
{
   import control.ILoadingBar;
   import ui.PopUpControl;
   import ui.uiLoad.base.LoadingProgress;
   import ui.uiLoad.base.LoadingView;
   
   public class UILoadControl implements ILoadingBar
   {
      
      private static var m_instance:UILoadControl;
      
      private var m_progressView:LoadingView;
      
      private var m_innerBar:LoadingProgress;
      
      private var m_target:Object;
      
      public function UILoadControl()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : UILoadControl
      {
         if(!m_instance)
         {
            m_instance = new UILoadControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_progressView = new LoadingView();
         this.m_innerBar = new LoadingProgress();
      }
      
      public function set target(param1:Object) : void
      {
         this.m_target = param1;
         this.onProgress(0,this.m_target);
      }
      
      public function onComplete(param1:Object) : void
      {
         if(param1 == this.m_target)
         {
            this.m_target = null;
            this.closeView();
         }
      }
      
      public function onProgress(param1:Number, param2:Object) : void
      {
         var _loc3_:int = 0;
         if(param2 == this.m_target)
         {
            _loc3_ = int(param1 * 100);
            if(_loc3_ < 0)
            {
               _loc3_ = 0;
            }
            if(_loc3_ > 100)
            {
               _loc3_ = 100;
            }
            this.m_progressView.progress = _loc3_;
            this.openView();
         }
      }
      
      public function getLoadingBar() : LoadingProgress
      {
         return this.m_innerBar;
      }
      
      public function openView() : void
      {
         if(this.m_progressView.isPopUp)
         {
            return;
         }
         this.m_progressView.x = 0;
         this.m_progressView.y = 0;
         PopUpControl.addPopUp(this.m_progressView);
      }
      
      public function closeView() : void
      {
         if(!this.m_progressView.isPopUp)
         {
            return;
         }
         this.m_target = null;
         PopUpControl.removePopUp(this.m_progressView);
      }
   }
}

