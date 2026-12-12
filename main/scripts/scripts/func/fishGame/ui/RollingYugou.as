package func.fishGame.ui
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import func.fishGame.FishGameControl;
   import func.fishGame.data.FishConfigData;
   import func.fishGame.data.FishGameData;
   import func.rewardBubble.RewardBubbleControl;
   
   public class RollingYugou implements ITween
   {
      
      private static const offsetX:int = 483;
      
      private static const offsetY:int = 119;
      
      private static const ROPE_DOWN:int = 1;
      
      private static const ROPE_UP_NOTHING:int = 2;
      
      private static const ROPE_UP_CATCH:int = 3;
      
      private static const ROPE_ROLLING:int = 4;
      
      private static const MAXLENGTH:Number = 500;
      
      private var m_bmdYugou:BitmapData;
      
      private var m_bmdRope:BitmapData;
      
      private var m_content:Sprite;
      
      private var m_currentAngle:Number = 0;
      
      private var m_startAngle:Number = 20;
      
      private var m_endAngle:Number = 160;
      
      private var m_rollTickCount:int;
      
      private var m_flyTickCount:int;
      
      private var m_ox:Number = 0;
      
      private var m_oy:Number = 0;
      
      private var m_currentX:Number = 0;
      
      private var m_currentY:Number = 0;
      
      private var m_ropeCenterOffsetX:Number = -1;
      
      private var m_ropeCenterOffsetY:Number = -1;
      
      private var m_ropeToYugouX:Number = 34;
      
      private var m_ropeToYugouY:Number = -16;
      
      private var m_refreshType:int;
      
      private var m_flyDownDefaultSpeed:Number = 200;
      
      private var m_flyUpDefaultSpeed:Number = 200;
      
      private var m_flyUpSpeed:Number = 0;
      
      private var m_distance:Number;
      
      private var m_isDown:Boolean = true;
      
      private var m_hitX:Number;
      
      private var m_hitY:Number;
      
      private var m_yugouCenterOffsetX:Number = -34;
      
      private var m_yugouCenterOffsetY:Number = 11;
      
      private var m_funcData:FishGameData;
      
      private var m_justMaxDistance:Number = 500;
      
      private var m_catchingFish:Boolean = false;
      
      private var m_ropeStatus:int;
      
      private var maxAngle:Number = 60;
      
      private var m_isRopeBackNow:Boolean = false;
      
      public function RollingYugou(param1:Sprite)
      {
         super();
         m_content = param1;
         var _loc2_:BitmapData = Global.g_ResourcesManager.getResForBitmap("FishGame_Yugou");
         var _loc3_:Matrix = new Matrix();
         _loc3_.translate(1,1);
         m_bmdYugou = new BitmapData(_loc2_.width + 2,_loc2_.height + 2,true,0);
         m_bmdYugou.draw(_loc2_,_loc3_,null,null,null,true);
         _loc2_ = Global.g_ResourcesManager.getResForBitmap("FishGame_Rope");
         m_bmdRope = new BitmapData(_loc2_.width + 2,_loc2_.height + 2,true,0);
         m_bmdRope.draw(_loc2_,_loc3_,null,null,null,true);
         m_ox = 483 + m_content.x;
         m_oy = 119 + m_content.y;
         m_content.addEventListener("enterFrame",onTurnStatusByDistance);
         m_funcData = FishGameControl.getInstance().funcData;
      }
      
      protected function onTurnStatusByDistance(param1:Event) : void
      {
         if(m_isDown == true && FishGameControl.getInstance().checkIsCatchFish(m_hitX,m_hitY))
         {
            m_ropeStatus = 3;
            m_isDown = false;
            m_flyUpSpeed = FishConfigData.getInstance().getItem(m_funcData.justCatchedFish.confIndex).upSpeed;
            m_justMaxDistance = m_distance;
            m_flyTickCount = 0;
            m_catchingFish = true;
         }
         else if(m_distance > 500)
         {
            m_ropeStatus = 2;
            if(FishGameControl.getInstance().checkInBuff(1))
            {
               m_flyUpSpeed = m_flyUpDefaultSpeed * 2;
            }
            else
            {
               m_flyUpSpeed = m_flyUpDefaultSpeed;
            }
            m_flyTickCount = 0;
            m_isDown = false;
         }
         else if(m_distance <= 0)
         {
            if(m_catchingFish == true)
            {
               eatTheFish();
            }
            m_refreshType = 1;
            m_justMaxDistance = 500;
            m_isRopeBackNow = false;
            m_ropeStatus = 4;
         }
         else if(m_isRopeBackNow)
         {
            m_isDown = false;
            m_flyUpSpeed = m_flyUpDefaultSpeed;
            m_justMaxDistance = m_distance;
            m_flyTickCount = 0;
         }
      }
      
      private function eatTheFish() : void
      {
         var _loc1_:int = 0;
         m_catchingFish = false;
         if(m_funcData.gameStatus == 1)
         {
            _loc1_ = m_funcData.justCatchedFish.confIndex;
            m_funcData.thisPassScore += FishConfigData.getInstance().getItem(_loc1_).score;
            RewardBubbleControl.getInstance().addNumber(FishConfigData.getInstance().getItem(_loc1_).score,new Point(597,56));
         }
         FishGameControl.getInstance().updateScoreText();
         FishGameControl.getInstance().killFish(m_funcData.justCatchedFish);
      }
      
      private function countAngle(param1:int) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         m_rollTickCount += 120 * param1 / 1000;
         if(m_rollTickCount > 360)
         {
            m_rollTickCount -= 360;
         }
         m_currentAngle = Math.sin(m_rollTickCount * 3.141592653589793 / 180) * maxAngle;
      }
      
      public function drawRolling(param1:Number) : void
      {
         m_content.graphics.clear();
         var _loc2_:Matrix = new Matrix();
         _loc2_.translate(m_ropeCenterOffsetX,m_ropeCenterOffsetY);
         _loc2_.rotate(m_currentAngle * 3.141592653589793 / 180);
         _loc2_.translate(483 - m_ropeCenterOffsetX + m_ropeToYugouX,119 - m_ropeCenterOffsetY + m_ropeToYugouY);
         m_content.graphics.beginBitmapFill(m_bmdRope,_loc2_,false,true);
         m_content.graphics.drawRect(0,0,1000,119 + m_ropeToYugouY + 15);
         m_content.graphics.endFill();
         _loc2_.identity();
         _loc2_.translate(m_yugouCenterOffsetX,m_yugouCenterOffsetY);
         _loc2_.rotate(param1 * 3.141592653589793 / 180);
         _loc2_.translate(483 - m_yugouCenterOffsetX,119 - m_yugouCenterOffsetY);
         m_content.graphics.beginBitmapFill(m_bmdYugou,_loc2_,false,true);
         m_content.graphics.drawRect(483 - 80,119 - 50,500,500);
         m_content.graphics.endFill();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_funcData.gameStatus == 3)
         {
            return;
         }
         switch(m_refreshType - 1)
         {
            case 0:
               countAngle(param1);
               drawRolling(m_currentAngle);
               break;
            case 1:
               countDistance(param1);
               drawFishing();
         }
      }
      
      private function drawFishing() : void
      {
         m_content.graphics.clear();
         var _loc1_:Matrix = new Matrix();
         _loc1_.translate(m_ropeCenterOffsetX,m_ropeCenterOffsetY);
         _loc1_.rotate(m_currentAngle * 3.141592653589793 / 180);
         _loc1_.translate(483 - m_ropeCenterOffsetX + m_ropeToYugouX,119 - m_ropeCenterOffsetY + m_ropeToYugouY);
         m_content.graphics.beginBitmapFill(m_bmdRope,_loc1_,false,true);
         m_content.graphics.drawRect(0,0,1000,m_currentY + 20);
         m_content.graphics.endFill();
         _loc1_.identity();
         _loc1_.translate(m_yugouCenterOffsetX,m_yugouCenterOffsetY);
         _loc1_.rotate(m_currentAngle * 3.141592653589793 / 180);
         _loc1_.translate(m_currentX,m_currentY);
         m_content.graphics.beginBitmapFill(m_bmdYugou,_loc1_,false,true);
         m_content.graphics.drawRect(m_currentX - 80,m_currentY - 10,500,500);
         m_content.graphics.endFill();
      }
      
      public function destroy() : void
      {
      }
      
      public function startRoll() : void
      {
         m_refreshType = 1;
         TweenControl.getInstance().addTween(this);
      }
      
      public function stopRoll() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      private function countDistance(param1:int) : void
      {
         m_flyTickCount += param1;
         if(m_isDown)
         {
            if(FishGameControl.getInstance().checkInBuff(1))
            {
               m_distance = m_flyTickCount * m_flyDownDefaultSpeed * 2 / 1000;
            }
            else
            {
               m_distance = m_flyTickCount * m_flyDownDefaultSpeed / 1000;
            }
         }
         else if(FishGameControl.getInstance().checkInBuff(3))
         {
            m_distance = m_justMaxDistance - m_flyTickCount * 200 / 1000;
         }
         else
         {
            m_distance = m_justMaxDistance - m_flyTickCount * m_flyUpSpeed / 1000;
         }
         m_currentX = m_distance * Math.cos((m_currentAngle + 90) * 3.141592653589793 / 180) + 483 - m_yugouCenterOffsetX;
         m_currentY = m_distance * Math.sin((m_currentAngle + 90) * 3.141592653589793 / 180) + 119 - m_yugouCenterOffsetY;
         countHitPointXY();
      }
      
      private function countHitPointXY() : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = 0;
         var _loc1_:Number = 55;
         _loc3_ = m_currentAngle * 3.141592653589793 / 180;
         m_hitX = _loc2_ * Math.cos(_loc3_) - _loc1_ * Math.sin(_loc3_);
         m_hitY = _loc1_ * Math.cos(_loc3_) + _loc2_ * Math.sin(_loc3_);
         m_hitX += m_currentX;
         m_hitY += m_currentY;
         FishGameControl.getInstance().funcData.hitX = m_hitX;
         FishGameControl.getInstance().funcData.hitY = m_hitY;
      }
      
      public function startToFish() : void
      {
         if(m_distance > 0)
         {
            return;
         }
         readyToFish();
         TweenControl.getInstance().addTween(this);
      }
      
      private function readyToFish() : void
      {
         stopRoll();
         m_refreshType = 2;
         m_flyTickCount = 0;
         m_distance = 0;
         m_isDown = true;
      }
      
      public function takeRopeBack() : void
      {
         m_isRopeBackNow = true;
      }
   }
}

