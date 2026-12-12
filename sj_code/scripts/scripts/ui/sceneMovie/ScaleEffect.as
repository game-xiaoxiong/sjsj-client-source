package ui.sceneMovie
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.DisplayObject;
   import flash.events.EventDispatcher;
   
   public class ScaleEffect extends EventDispatcher implements ITween
   {
      
      private static var m_instance:ScaleEffect = new ScaleEffect();
      
      private const m_scanList:Array = [0.7,0.75,0.8,0.95,1,1.04,1.08,1.1,1.1,1.1,1.08,1.04,1.02,1];
      
      private const m_alpha:Array = [0.1,0.2,0.3,0.3,0.3,0.3,0.5,0.7,0.8,0.9,1,1,1,1];
      
      private var m_maxTime:int;
      
      private var m_step:int = 33;
      
      private var m_target:DisplayObject;
      
      private var m_closeCallBack:Function;
      
      private var m_currentTime:int;
      
      private var m_type:int;
      
      private var m_frame:int;
      
      private var m_centerX:int;
      
      private var m_centerY:int;
      
      private var m_width:int;
      
      private var m_height:int;
      
      public function ScaleEffect()
      {
         super();
         this.m_maxTime = this.m_scanList.length * this.m_step;
      }
      
      public static function openWind(param1:DisplayObject) : void
      {
         m_instance.closeCallBack = null;
         m_instance.target = param1;
         m_instance.openEffect();
      }
      
      public static function closeWind(param1:DisplayObject, param2:Function) : void
      {
         m_instance.closeCallBack = param2;
         m_instance.target = param1;
         m_instance.closeEffect();
      }
      
      public function get closeCallBack() : Function
      {
         return this.m_closeCallBack;
      }
      
      public function set closeCallBack(param1:Function) : void
      {
         this.m_closeCallBack = param1;
      }
      
      public function get target() : DisplayObject
      {
         return this.m_target;
      }
      
      public function set target(param1:DisplayObject) : void
      {
         this.m_target = param1;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function openEffect() : void
      {
         if(Boolean(this.m_target))
         {
            this.m_width = this.m_target.width;
            this.m_height = this.m_target.height;
            this.m_centerX = this.m_target.x + this.m_width / 2;
            this.m_centerY = this.m_target.y + this.m_height / 2;
            this.m_target.scaleX = this.m_scanList[0];
            this.m_target.scaleY = this.m_scanList[0];
            this.m_target.x = this.m_centerX - this.m_width / 2 * this.m_target.scaleX;
            this.m_target.y = this.m_centerY - this.m_height / 2 * this.m_target.scaleY;
            this.m_target.alpha = 0;
         }
         this.m_type = 1;
         this.m_currentTime = 0;
         Global.g_SceneManager.mouseChildren = false;
         Global.g_SceneManager.mouseEnabled = false;
         TweenControl.getInstance().addTween(this);
      }
      
      public function closeEffect() : void
      {
         if(Boolean(this.m_target))
         {
            this.m_target.scaleX = 1;
            this.m_target.scaleY = 1;
            this.m_target.alpha = 1;
            this.m_centerX = this.m_target.x + this.m_target.width / 2;
            this.m_centerY = this.m_target.y + this.m_target.height / 2;
         }
         this.m_type = -1;
         this.m_currentTime = this.m_maxTime;
         Global.g_SceneManager.mouseChildren = false;
         Global.g_SceneManager.mouseEnabled = false;
         TweenControl.getInstance().addTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         this.m_currentTime += param1 * this.m_type;
         if(this.m_currentTime < 0 || this.m_currentTime > this.m_maxTime)
         {
            this.onCompleted();
            return;
         }
         this.m_frame = int(this.m_currentTime / this.m_step);
         if(this.m_frame >= this.m_scanList.length)
         {
            this.m_frame = this.m_scanList.length - 1;
         }
         if(Boolean(this.m_target))
         {
            this.m_target.scaleX = this.m_scanList[this.m_frame];
            this.m_target.scaleY = this.m_scanList[this.m_frame];
            this.m_target.alpha = this.m_alpha[this.m_frame];
            this.m_target.x = this.m_centerX - this.m_width / 2 * this.m_target.scaleX;
            this.m_target.y = this.m_centerY - this.m_height / 2 * this.m_target.scaleY;
         }
      }
      
      public function onCompleted() : void
      {
         if(this.m_closeCallBack != null)
         {
            this.m_closeCallBack(this.m_target);
            this.m_closeCallBack = null;
         }
         if(Boolean(this.m_target))
         {
            this.m_target.scaleX = 1;
            this.m_target.scaleY = 1;
            this.m_target.x = this.m_centerX - this.m_width / 2 * this.m_target.scaleX;
            this.m_target.y = this.m_centerY - this.m_height / 2 * this.m_target.scaleY;
            this.m_target.alpha = 1;
            this.m_target = null;
         }
         Global.g_SceneManager.mouseChildren = true;
         Global.g_SceneManager.mouseEnabled = true;
         TweenControl.getInstance().removeTween(this);
      }
      
      public function destroy() : void
      {
      }
   }
}

