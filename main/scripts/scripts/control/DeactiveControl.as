package control
{
   import cfg.Global;
   import control.map.MapRenderControl;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class DeactiveControl
   {
      
      private static var m_deactivePanel:DeactiveControl;
      
      private var m_deactiveSp:Sprite;
      
      private var m_screenStop:MovieClip;
      
      public function DeactiveControl()
      {
         super();
         init();
      }
      
      public static function getDeactivePanel() : DeactiveControl
      {
         if(!m_deactivePanel)
         {
            m_deactivePanel = new DeactiveControl();
         }
         return m_deactivePanel;
      }
      
      private function init() : void
      {
         var _loc1_:TextField = new TextField();
         _loc1_.selectable = false;
         _loc1_.width = 130;
         this.m_deactiveSp = new Sprite();
         this.m_deactiveSp.graphics.beginFill(0,0.45);
         this.m_deactiveSp.graphics.drawRect(-200,0,1426,MapRenderControl.getInstance().m_viewRect.height);
         this.m_deactiveSp.graphics.endFill();
         m_screenStop = Global.g_ResourcesManager.getResForDisObj("SJ_Screen_stop") as MovieClip;
         m_screenStop.x = 600;
         m_screenStop.y = 560 / 2;
         m_screenStop.gotoAndStop(1);
         m_deactiveSp.addChild(m_screenStop);
      }
      
      public function isOpen() : Boolean
      {
         return Boolean(m_deactiveSp.parent);
      }
      
      public function addDeactivePanel() : void
      {
         Global.g_SceneManager.addChildToScene(m_deactiveSp,10);
         m_deactiveSp.x = -100;
         m_screenStop.gotoAndPlay(1);
         m_deactiveSp.addEventListener("keyDown",keyDownStopHandler);
      }
      
      public function Destroy(param1:MouseEvent) : void
      {
         m_deactiveSp.removeEventListener("click",Destroy);
         m_deactiveSp.removeEventListener("keyDown",keyDownStopHandler);
         if(m_deactiveSp.parent)
         {
            m_deactiveSp.parent.removeChild(m_deactiveSp);
            m_screenStop.gotoAndStop(1);
         }
         if(param1)
         {
            param1.stopPropagation();
         }
      }
      
      public function closeDeactivePan() : void
      {
         Destroy(new MouseEvent(""));
      }
      
      private function keyDownStopHandler(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      public function get deactiveSp() : Sprite
      {
         return m_deactiveSp;
      }
   }
}

