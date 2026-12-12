package func.riddleGame.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import utils.easing.TweenUtil;
   
   public class RiddleOtherFish extends RiddleFish
   {
      
      public function RiddleOtherFish(param1:int, param2:DisplayObjectContainer)
      {
         super(param1,param2);
      }
      
      override public function abs_beBeated() : void
      {
         super.abs_beBeated();
         stopWalk();
         stopCheckHit();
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
            m_beatMc.removeEventListener("enterFrame",onEnterFrame);
            m_beatMc.visible = false;
            m_normalMc.visible = true;
            TweenUtil.tweenTo(m_content,0.5,{
               "alpha":0,
               "onComplete":afterBeat
            });
         }
      }
      
      public function afterBeat(param1:*) : void
      {
         if(m_beatTime >= 1)
         {
            killFish();
         }
      }
   }
}

