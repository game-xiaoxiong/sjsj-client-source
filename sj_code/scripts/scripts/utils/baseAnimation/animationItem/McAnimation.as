package utils.baseAnimation.animationItem
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import utils.DisplayTool;
   import utils.baseAnimation.event.AnimationEvent;
   
   public class McAnimation extends AbsAnimationItem
   {
      
      private var m_content:MovieClip;
      
      private var m_className:String;
      
      private var m_position:Point;
      
      private var m_holderName:String = "";
      
      private var m_bitmapName:String = "";
      
      public function McAnimation(param1:DisplayObjectContainer, param2:String, param3:Point)
      {
         this.m_className = param2;
         this.m_position = param3;
         super(param1);
      }
      
      public function addChange(param1:String, param2:String) : void
      {
         this.m_holderName = param1;
         this.m_bitmapName = param2;
      }
      
      override public function start() : void
      {
         var _loc1_:ResetBitmap = null;
         if(!this.m_content)
         {
            this.m_content = Global.g_ResourcesManager.getResForDisObj(this.m_className) as MovieClip;
         }
         if(!this.m_content)
         {
            this.onStop(null);
            return;
         }
         this.m_container.addChild(this.m_content);
         this.m_content.gotoAndPlay(1);
         this.m_content.x = this.m_position.x;
         this.m_content.y = this.m_position.y;
         this.m_content.addEventListener(AnimationEvent.STOP,onStop);
         this.m_content.addEventListener(AnimationEvent.CHANGE,onChange);
         if(this.m_holderName != "" && this.m_bitmapName != "")
         {
            if(Boolean(this.m_content[this.m_holderName]) && this.m_content[this.m_holderName] is DisplayObjectContainer)
            {
               _loc1_ = new ResetBitmap(this.m_bitmapName);
               (this.m_content[this.m_holderName] as DisplayObjectContainer).addChild(_loc1_);
            }
         }
      }
      
      override public function destroy() : void
      {
         if(Boolean(this.m_content) && Boolean(this.m_content.parent))
         {
            this.m_content.parent.removeChild(this.m_content);
         }
         if(Boolean(this.m_content))
         {
            DisplayTool.stopMovieClip(this.m_content);
            this.m_content = null;
         }
         super.destroy();
      }
   }
}

