package func.rewardBubble
{
   import animation.AbsTween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.Bitmap;
   import flash.geom.Point;
   import ui.loading.FightLoadingControl;
   import uiComponent.movieClip.F_number;
   
   public class NumberMoveItem extends AbsTween
   {
      
      private static var NUMBER_MOVE_SPEED:Number = 0.03;
      
      private static var NUMBER_MOVE_TIME:Number = 800;
      
      private var m_number:Bitmap;
      
      private var m_itemCount:int;
      
      private var m_origionPos:Point;
      
      private var m_stateTime:int;
      
      public function NumberMoveItem(param1:int, param2:Point)
      {
         super();
         m_origionPos = param2;
         m_itemCount = param1;
      }
      
      public function start() : void
      {
         this.addNumber();
         this.checkMovePosition();
         TweenControl.getInstance().addTween(this);
      }
      
      private function checkMovePosition() : void
      {
         var _loc1_:Boolean = false;
         m_number.visible = true;
         this.m_number.x = this.m_origionPos.x - this.m_number.width / 2;
         this.m_number.y = this.m_origionPos.y - this.m_number.height / 2 - m_stateTime * NUMBER_MOVE_SPEED;
         if(m_stateTime < NUMBER_MOVE_TIME)
         {
            this.m_number.alpha = Math.sqrt(1 - m_stateTime / NUMBER_MOVE_TIME);
         }
         else
         {
            this.m_number.alpha = 0;
            _loc1_ = true;
         }
         if(_loc1_)
         {
            this.destroy();
         }
      }
      
      private function addNumber() : void
      {
         var _loc1_:F_number = new F_number(FightLoadingControl.GOLD_NUM_ARR,23,27);
         if(this.m_itemCount >= 0)
         {
            _loc1_.setString("+" + this.m_itemCount);
         }
         else
         {
            _loc1_.setString("-" + this.m_itemCount);
         }
         m_number = _loc1_ as Bitmap;
         Global.g_SceneManager.addChildToScene(this.m_number,9);
         m_number.visible = false;
      }
      
      override public function refresh(param1:int) : void
      {
         this.m_stateTime += param1;
         this.checkMovePosition();
      }
      
      override public function destroy() : void
      {
         if(m_number)
         {
            if(m_number.parent)
            {
               m_number.parent.removeChild(m_number);
            }
            m_number = null;
         }
         TweenControl.getInstance().removeTween(this);
         super.destroy();
      }
   }
}

