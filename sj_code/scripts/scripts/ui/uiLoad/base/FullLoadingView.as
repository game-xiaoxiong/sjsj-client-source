package ui.uiLoad.base
{
   import Loading.LProgressBar;
   import control.AbsSceneManager;
   import flash.display.MovieClip;
   import ui.WindowNotClose;
   
   public class FullLoadingView extends WindowNotClose
   {
      
      private var m_bar:LProgressBar;
      
      public function FullLoadingView()
      {
         super();
         this.closeByEsc = false;
         isExclusive = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_bar = new LProgressBar();
         layer = AbsSceneManager.LAYER_TOP;
         addElement(this.m_bar);
      }
      
      public function resetProgress() : void
      {
         this.m_bar.clear();
      }
      
      public function hideBar(param1:int) : void
      {
         this.m_bar.hideBar(param1);
      }
      
      public function set progress(param1:int) : void
      {
         this.m_bar.setPercent(param1,param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function setOutProgress(param1:MovieClip) : void
      {
         if(Boolean(this.m_bar))
         {
            this.m_bar.registerOutProgress(param1);
         }
      }
   }
}

