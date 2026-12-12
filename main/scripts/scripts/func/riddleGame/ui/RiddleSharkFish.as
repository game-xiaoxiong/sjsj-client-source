package func.riddleGame.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import func.riddleGame.RiddleGameControl;
   import utils.easing.TweenUtil;
   
   public class RiddleSharkFish extends RiddleFish
   {
      
      private var m_progress:MovieClip;
      
      private var m_subProgress:MovieClip;
      
      public function RiddleSharkFish(param1:int, param2:DisplayObjectContainer)
      {
         super(param1,param2);
         m_progress = m_content["fla_mcProgress"];
         m_subProgress = m_progress["fla_mcProgress"];
      }
      
      override public function abs_beBeated() : void
      {
         super.abs_beBeated();
         stopWalk();
         m_beatTime = m_beatTime + 1;
         m_normalMc.visible = false;
         m_beatMc.visible = true;
         m_beatMc.addEventListener("enterFrame",onEnterFrame);
         m_beatMc.gotoAndPlay(1);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            m_normalMc.visible = true;
            m_beatMc.visible = false;
            m_beatMc.removeEventListener("enterFrame",onEnterFrame);
            afterBeat();
         }
      }
      
      public function afterBeat(param1:* = null) : void
      {
         var _loc2_:int = m_beatTime * -22;
         startWalk();
         TweenUtil.tweenTo(m_subProgress,0.3,{"x":_loc2_});
         if(m_beatTime >= 5)
         {
            killFish();
            stopCheckHit();
            stopWalk();
            RewardBubbleControl.getInstance().addBitmapBubble("Riddle_Tooth_Bmp",1,new Point(m_content.x,m_content.y),new Point(1020,m_content.y),turnOnTooth);
         }
      }
      
      private function turnOnTooth() : void
      {
         RiddleGameControl.getInstance().turnOnTooth();
      }
   }
}

