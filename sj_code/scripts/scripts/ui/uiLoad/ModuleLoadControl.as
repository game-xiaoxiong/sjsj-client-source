package ui.uiLoad
{
   import cfg.Global;
   import control.AbsSceneManager;
   import control.ILoadingBar;
   import flash.display.MovieClip;
   import ui.PopUpControl;
   import ui.uiLoad.base.FullLoadingView;
   import utils.DisplayTool;
   import wx.core.UIComponent;
   
   public class ModuleLoadControl implements ILoadingBar
   {
      
      private static var m_instance:ModuleLoadControl;
      
      private var m_fullbar:FullLoadingView;
      
      private var m_target:Object;
      
      private var m_outUI:UIComponent;
      
      private var m_outProgress:MovieClip;
      
      public function ModuleLoadControl()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : ModuleLoadControl
      {
         if(!m_instance)
         {
            m_instance = new ModuleLoadControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_fullbar = new FullLoadingView();
         this.m_fullbar.hideBar(1);
      }
      
      public function set target(param1:Object) : void
      {
         this.m_target = param1;
         this.onProgress(0,this.m_target);
         this.openView();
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
            this.m_fullbar.progress = _loc3_;
         }
      }
      
      public function setOutProgress(param1:MovieClip = null, param2:UIComponent = null) : void
      {
         if(Boolean(param2))
         {
            Global.g_SceneManager.addChildToScene(param2,AbsSceneManager.LAYER_TOP);
         }
         this.m_fullbar.setOutProgress(param1);
         this.m_outProgress = param1;
         this.m_outUI = param2;
      }
      
      public function openView() : void
      {
         if(this.m_fullbar.isPopUp)
         {
            return;
         }
         if(this.m_outProgress == null)
         {
            PopUpControl.addPopUp(this.m_fullbar);
            DisplayTool.playMovieClip(this.m_fullbar);
         }
         this.m_outProgress = null;
      }
      
      public function set alpha(param1:int) : void
      {
         if(!this.m_fullbar)
         {
            return;
         }
         this.m_fullbar.alpha = param1;
      }
      
      public function get alpha() : int
      {
         if(!this.m_fullbar)
         {
            return 1;
         }
         return this.m_fullbar.alpha;
      }
      
      public function closeView() : void
      {
         if(Boolean(this.m_outUI) && this.m_outUI.isPopUp)
         {
            Global.g_SceneManager.addChildToScene(this.m_outUI,AbsSceneManager.LAYER_UI);
            this.m_outUI.hide();
            this.m_outUI = null;
            this.setOutProgress();
            return;
         }
         if(!this.m_fullbar.isPopUp)
         {
            return;
         }
         this.m_target = null;
         PopUpControl.removePopUp(this.m_fullbar);
         DisplayTool.stopMovieClip(this.m_fullbar);
      }
   }
}

