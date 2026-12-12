package ui.sceneMovie
{
   import animation.ITween;
   import cfg.Global;
   import cfg.constCFG;
   import control.AbsSceneManager;
   import control.TweenControl;
   import flash.display.Shape;
   import flash.events.EventDispatcher;
   
   public class Darkening extends EventDispatcher implements ITween
   {
      
      private static var m_instance:Darkening = new Darkening();
      
      private const m_appear:int = 50;
      
      private const m_pause:int = 300;
      
      private const m_clear:int = 100;
      
      private var m_mask:Shape;
      
      private var m_isCompleted:Boolean;
      
      private var m_currTime:int;
      
      private var m_state:int;
      
      public var m_target:Object;
      
      public var m_openWin:Function;
      
      public var m_stop:Boolean;
      
      public function Darkening()
      {
         super();
         this.init();
      }
      
      public static function start() : void
      {
         m_instance.reset();
      }
      
      public static function openWindow(param1:Function, param2:Object) : void
      {
         m_instance.m_openWin = param1;
         m_instance.m_target = param2;
      }
      
      public static function clear() : void
      {
         m_instance.destroy();
      }
      
      private function init() : void
      {
         this.m_mask = new Shape();
         this.m_mask.graphics.beginFill(0,1);
         this.m_mask.graphics.drawRect(0,0,constCFG.VIEW_WIDTH,constCFG.VIEW_HEIGHT);
         this.m_mask.graphics.endFill();
      }
      
      public function reset() : void
      {
         this.m_isCompleted = false;
         this.m_state = 1;
         this.m_mask.alpha = 0;
         this.m_currTime = 0;
         Global.g_SceneManager.addChildToScene(this.m_mask,AbsSceneManager.LAYER_ALERT);
         TweenControl.getInstance().addTween(m_instance);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_isCompleted)
         {
            return;
         }
         this.m_currTime += param1;
         switch(this.m_state)
         {
            case 1:
               if(this.m_currTime >= this.m_appear)
               {
                  this.m_mask.alpha = 1;
                  this.m_currTime = 0;
                  ++this.m_state;
                  if(this.m_openWin != null)
                  {
                     this.m_openWin(this.m_target);
                  }
               }
               else
               {
                  this.m_mask.alpha = this.m_currTime / this.m_appear;
               }
               break;
            case 2:
               if(this.m_currTime >= this.m_pause)
               {
                  this.m_currTime = 0;
                  ++this.m_state;
               }
               this.m_mask.alpha = 1;
               break;
            case 3:
               if(this.m_currTime >= this.m_appear)
               {
                  this.m_mask.alpha = 0;
                  this.m_currTime = 0;
                  ++this.m_state;
               }
               else
               {
                  this.m_mask.alpha = 1 - this.m_currTime / this.m_appear;
               }
               break;
            default:
               this.destroy();
         }
      }
      
      public function destroy() : void
      {
         if(this.m_isCompleted)
         {
            return;
         }
         this.m_mask.alpha = 0;
         this.m_isCompleted = true;
         this.m_stop = false;
         this.m_openWin = null;
         this.m_target = null;
         TweenControl.getInstance().removeTween(m_instance);
         Global.g_SceneManager.removeChildFromScene(this.m_mask,AbsSceneManager.LAYER_ALERT);
      }
   }
}

