package utils.baseAnimation.animationItem
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import utils.DisplayTool;
   import utils.baseAnimation.move.IMove;
   
   public class ItemMoveAnimation extends AbsAnimationItem implements ITween
   {
      
      private var m_moveMode:IMove;
      
      protected var m_item:DisplayObject;
      
      private var m_curTime:int;
      
      public function ItemMoveAnimation(param1:DisplayObjectContainer, param2:IMove, param3:DisplayObject = null)
      {
         this.m_moveMode = param2;
         this.m_item = param3;
         super(param1);
      }
      
      override public function start() : void
      {
         if(Boolean(this.m_item))
         {
            m_container.addChild(this.m_item);
            this.refresh(0);
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            this.onStop(null);
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Boolean = false;
         this.m_curTime += param1;
         if(Boolean(this.m_moveMode))
         {
            _loc2_ = this.m_moveMode.refresh(this.m_curTime,this.m_item);
            if(_loc2_)
            {
               this.onStop(null);
            }
         }
      }
      
      override public function destroy() : void
      {
         if(Boolean(this.m_item) && Boolean(this.m_item.parent))
         {
            this.m_item.parent.removeChild(this.m_item);
         }
         if(Boolean(this.m_item))
         {
            if(this.m_item is MovieClip)
            {
               DisplayTool.stopMovieClip(this.m_item);
            }
            this.m_item = null;
         }
         TweenControl.getInstance().removeTween(this);
         this.m_moveMode = null;
         super.destroy();
      }
   }
}

