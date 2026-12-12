package func.yecha.ui.dreamDeliver
{
   import control.load.ResetBitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonShakeMc;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class DreamBag extends CommonSubUI
   {
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_shakeMc:CommonShakeMc;
      
      public function DreamBag(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_shakeMc = new CommonShakeMc(m_content as MovieClip,true);
         (m_content as MovieClip).gotoAndStop(m_uiIndex);
      }
      
      public function startShake() : void
      {
         m_shakeMc.startShake(500,true,false);
      }
      
      public function stopShake() : void
      {
         m_shakeMc.stopShake();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
   }
}

