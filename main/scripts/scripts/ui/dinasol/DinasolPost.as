package ui.dinasol
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class DinasolPost extends F_window implements ITween
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_iEndTime:Number = 0;
      
      public function DinasolPost(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 2;
         m_resourceList = ["NewsPaper_ComeBack"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_NewsPaper_ComeBack") as MovieClip;
         m_mainView.x = 140;
         m_mainView.y = 40;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         m_mainView.addChild(m_mainView["fla_btnClose"]);
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      private function onEnd() : void
      {
         this.hide();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         m_iEndTime += param1;
         if(m_iEndTime > 3200)
         {
            TweenControl.getInstance().removeTween(this);
            m_mainView.gotoAndPlay(1);
         }
      }
   }
}

