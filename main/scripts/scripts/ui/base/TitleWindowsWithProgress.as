package ui.base
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import ui.uiLoad.UILoadControl;
   import ui.uiLoad.base.LoadingProgress;
   import utils.DisplayTool;
   
   public class TitleWindowsWithProgress extends NewTitleWindows implements IResetResourceWithProgress
   {
      
      protected var m_loadingBar:LoadingProgress;
      
      protected var m_progress:Number;
      
      protected var m_isCompleted:Boolean;
      
      public function TitleWindowsWithProgress()
      {
         super();
      }
      
      public function loadSwf(param1:String) : void
      {
         m_isCompleted = false;
         m_loadingBar = UILoadControl.getInstance().getLoadingBar();
         Global.g_ResourcesManager.loadingSwf(param1,this);
         onProgress(0);
      }
      
      public function progress() : Number
      {
         return m_progress;
      }
      
      public function onProgress(param1:Number) : void
      {
         if(m_isCompleted)
         {
            return;
         }
         m_progress = param1;
         param1 *= 100;
         if(param1 > 100)
         {
            param1 = 100;
         }
         if(visible == false || !parent)
         {
            return;
         }
         if(!m_loadingBar)
         {
            return;
         }
         if(!m_loadingBar.parent || !contains(m_loadingBar))
         {
            m_loadingBar.x = (width - m_loadingBar.width) / 2;
            m_loadingBar.y = (height - m_loadingBar.height) / 2 + 10;
            DisplayTool.removeFromStage(m_loadingBar);
            addChild(m_loadingBar);
         }
         m_loadingBar.progress = param1;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         m_progress = 100;
         m_isCompleted = true;
         DisplayTool.removeFromStage(m_loadingBar);
         m_loadingBar = null;
      }
   }
}

