package utils.baseAnimation.animationItem
{
   import control.load.ResetBitmap;
   import flash.display.DisplayObjectContainer;
   import utils.baseAnimation.move.IMove;
   
   public class BitmapMoveAnimation extends ItemMoveAnimation
   {
      
      private var m_className:String;
      
      public function BitmapMoveAnimation(param1:DisplayObjectContainer, param2:IMove, param3:String)
      {
         this.m_className = param3;
         super(param1,param2);
      }
      
      override public function start() : void
      {
         if(!this.m_item)
         {
            m_item = new ResetBitmap(this.m_className);
         }
         super.start();
      }
   }
}

