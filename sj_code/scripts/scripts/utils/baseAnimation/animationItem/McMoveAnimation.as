package utils.baseAnimation.animationItem
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import utils.baseAnimation.move.IMove;
   
   public class McMoveAnimation extends ItemMoveAnimation
   {
      
      private var m_className:String;
      
      public function McMoveAnimation(param1:DisplayObjectContainer, param2:IMove, param3:String)
      {
         this.m_className = param3;
         super(param1,param2);
      }
      
      override public function start() : void
      {
         if(!this.m_item)
         {
            m_item = Global.g_ResourcesManager.namespace1::getResForDisObj(this.m_className) as MovieClip;
         }
         super.start();
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
