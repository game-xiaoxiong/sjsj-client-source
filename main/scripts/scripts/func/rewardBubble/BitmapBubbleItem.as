package func.rewardBubble
{
   import animation.AbsTween;
   import cfg.Global;
   import control.TweenControl;
   import control.load.CenterResetBitmap;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import ui.loading.FightLoadingControl;
   import uiComponent.movieClip.F_number;
   
   public class BitmapBubbleItem extends AbsTween
   {
      
      private static const GRAVITY:Number = 1200;
      
      private static const STATE_JUMP:int = 1;
      
      private static const STATE_WAIT:int = 2;
      
      private static const STATE_MOVE:int = 3;
      
      private static const STATE_END:int = 4;
      
      private var TIME_ARR:Array;
      
      private var m_speedX:Number = 0;
      
      private var m_origionPos:Point;
      
      private var m_destPos:Point;
      
      private var m_iconName:String;
      
      private var m_iconWidth:int;
      
      private var m_iconHeight:int;
      
      protected var m_itemCount:int;
      
      private var m_type:int;
      
      private var m_content:MovieClip;
      
      private var m_number:Bitmap;
      
      private var m_reward:CenterResetBitmap;
      
      private var m_state:int;
      
      private var m_stateTime:int;
      
      private var TIME:int = 500;
      
      private var TIME_RAND:Number = 0.4;
      
      private var REDUCTION:Number = 1.7;
      
      private var ALPHA_TIME:int = 100;
      
      private var XRAND:int = 100;
      
      private var WAIT_TIME:int = 1;
      
      private var MOVE_SPEED:int = 500;
      
      private var NUMBER_MOVE_SPEED:Number = 0.01;
      
      private var NUMBER_MOVE_TIME:Number = 1000;
      
      private var YRAND:Number = 10;
      
      private var m_reachCallback:Function;
      
      private var m_endCallback:Function;
      
      private var m_isCallbackEd:Boolean = false;
      
      public function BitmapBubbleItem(param1:String, param2:int, param3:Point, param4:Point, param5:int = 0, param6:Function = null)
      {
         super();
         switch(param5 - 1)
         {
            case 0:
               TIME = 1200;
               XRAND = 200;
               YRAND = 30;
               break;
            case 1:
               TIME = 1;
               XRAND = 0;
               YRAND = 0;
               WAIT_TIME = 0;
               ALPHA_TIME = 0;
         }
         m_iconName = param1;
         m_itemCount = param2;
         m_destPos = param4;
         m_endCallback = param6;
         this.m_origionPos = param3;
         m_origionPos.y += YRAND - YRAND * 2 * Math.random();
         var _loc7_:int = param3.x - XRAND + XRAND * 2 * Math.random();
         if(_loc7_ < 50)
         {
            _loc7_ = 50;
         }
         else if(_loc7_ > 950)
         {
            _loc7_ = 950;
         }
         this.m_speedX = (_loc7_ - this.m_origionPos.x) / TIME / REDUCTION * (REDUCTION - 1);
      }
      
      protected function resetSize(param1:int, param2:int) : void
      {
         m_iconWidth = param1;
         m_iconHeight = param2;
      }
      
      public function set reachCallback(param1:Function) : void
      {
         m_reachCallback = param1;
         m_endCallback = m_reachCallback;
      }
      
      public function start() : void
      {
         TweenControl.getInstance().addTween(this);
         this.changeToNextState();
      }
      
      override public function refresh(param1:int) : void
      {
         this.m_stateTime += param1;
         switch(this.m_state - 1)
         {
            case 0:
               this.checkJumpPosition();
               break;
            case 1:
               this.checkWaitPosition();
               break;
            case 2:
               this.checkMovePosition();
         }
      }
      
      private function checkJumpPosition() : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         m_reward.visible = true;
         if(this.m_stateTime < ALPHA_TIME)
         {
            this.m_reward.alpha = this.m_stateTime / ALPHA_TIME;
         }
         else
         {
            this.m_reward.alpha = 1;
         }
         if(!TIME_ARR)
         {
            TIME_ARR = [];
            _loc6_ = TIME * (1 + TIME_RAND - TIME_RAND * 2 * Math.random());
            TIME_ARR[0] = _loc6_;
            _loc4_ = 1;
            while(_loc4_ < 3)
            {
               _loc6_ /= 2;
               TIME_ARR[_loc4_] = int(TIME_ARR[_loc4_ - 1] + _loc6_);
               _loc4_++;
            }
         }
         var _loc7_:int = 0;
         var _loc5_:Number = this.m_origionPos.x;
         var _loc1_:Number = this.m_speedX;
         var _loc3_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc7_ = TIME_ARR[_loc4_] - int(TIME_ARR[_loc4_ - 1]);
            if(m_stateTime < TIME_ARR[_loc4_])
            {
               _loc2_ = m_stateTime - int(TIME_ARR[_loc4_ - 1]);
               _loc3_ = -600 * _loc7_ * _loc2_ / 1000 / 1000 + 1200 / 2 * _loc2_ * _loc2_ / 1000 / 1000;
               _loc5_ += _loc1_ * _loc2_;
               break;
            }
            _loc5_ += _loc1_ * _loc7_;
            _loc1_ /= 2;
            _loc4_++;
         }
         this.m_reward.x = _loc5_;
         this.m_reward.y = this.m_origionPos.y + _loc3_;
         if(_loc4_ == 3)
         {
            this.changeToNextState();
         }
      }
      
      private function checkWaitPosition() : void
      {
         var _loc2_:Point = new Point(this.m_reward.realX,this.m_reward.realY);
         var _loc1_:Point = new Point(Global.g_Stage.mouseX,Global.g_Stage.mouseY);
         if(this.m_reward.bitmapData && this.m_reward.bitmapData.hitTest(_loc2_,10,_loc1_))
         {
            this.changeToNextState();
            return;
         }
         if(this.m_stateTime > WAIT_TIME * 1000)
         {
            this.changeToNextState();
         }
      }
      
      private function checkMovePosition() : void
      {
         var _loc5_:Number = NaN;
         m_reward.visible = true;
         if(this.m_itemCount > 0)
         {
            m_number.visible = true;
         }
         else
         {
            m_number.visible = false;
         }
         var _loc4_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc3_:Point = this.m_destPos.subtract(this.m_origionPos);
         var _loc6_:Number = this.m_stateTime * MOVE_SPEED / 1000;
         if(_loc6_ > _loc3_.length)
         {
            _loc6_ = _loc3_.length;
            _loc4_ = true;
         }
         if(_loc3_.length - _loc6_ < MOVE_SPEED * ALPHA_TIME / 1000)
         {
            _loc5_ = (_loc3_.length - _loc6_) / MOVE_SPEED / 0.3;
            this.m_reward.alpha = _loc5_;
            onReachTarget();
         }
         _loc3_.normalize(_loc6_);
         var _loc2_:Point = this.m_origionPos.add(_loc3_);
         this.m_reward.x = _loc2_.x;
         this.m_reward.y = _loc2_.y;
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
         if(_loc1_ && _loc4_)
         {
            this.changeToNextState();
         }
      }
      
      protected function onReachTarget() : void
      {
         if(this.m_itemCount > 0)
         {
            this.m_itemCount = 0;
         }
         if(m_endCallback as Function != null && m_isCallbackEd == false)
         {
            m_endCallback();
            m_isCallbackEd = true;
         }
      }
      
      private function changeToNextState() : void
      {
         var _loc1_:F_number = null;
         this.m_stateTime = 0;
         this.m_state++;
         switch(this.m_state - 1)
         {
            case 0:
               this.m_reward = new CenterResetBitmap("",1,0);
               if(m_iconHeight == 0 || m_iconWidth == 0)
               {
                  m_reward.getBitmapDataByStr(this.m_iconName);
               }
               else
               {
                  m_reward.getBitmapDataByStr(this.m_iconName,1,this.m_iconWidth,this.m_iconHeight);
               }
               Global.g_SceneManager.addChildToScene(this.m_reward,10);
               m_reward.visible = false;
               break;
            case 1:
               this.m_origionPos = new Point(this.m_reward.x,this.m_reward.y);
               break;
            case 2:
               _loc1_ = new F_number(FightLoadingControl.GOLD_NUM_ARR,23,27);
               _loc1_.setString("+" + this.m_itemCount);
               m_number = _loc1_ as Bitmap;
               Global.g_SceneManager.addChildToScene(this.m_number,10);
               m_number.visible = false;
               break;
            case 3:
               this.destroy();
         }
      }
      
      override public function destroy() : void
      {
         this.onReachTarget();
         if(m_content)
         {
            if(m_content.parent)
            {
               m_content.parent.removeChild(m_content);
            }
            m_content = null;
         }
         if(m_reward)
         {
            Global.g_SceneManager.removeChildFromScene(this.m_reward,10);
            m_reward = null;
         }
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

