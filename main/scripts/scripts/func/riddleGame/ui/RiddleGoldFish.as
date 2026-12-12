package func.riddleGame.ui
{
   import control.DelayManage;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import func.riddleGame.RiddleGameControl;
   import utils.easing.TweenUtil;
   
   public class RiddleGoldFish extends RiddleFish
   {
      
      public function RiddleGoldFish(param1:int, param2:DisplayObjectContainer)
      {
         super(param1,param2);
      }
      
      override public function abs_beBeated() : void
      {
         super.abs_beBeated();
         stopWalk();
         m_beatTime = m_beatTime + 1;
         if(m_beatTime > 5)
         {
            m_beatTime = 5;
         }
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
            TweenUtil.tweenTo(m_content,0.5,{
               "scaleX":1 + m_beatTime * 0.1,
               "scaleY":1 + m_beatTime * 0.1,
               "onComplete":afterBeat
            });
         }
      }
      
      public function afterBeat(param1:*) : void
      {
         startWalk();
         if(m_beatTime >= 5)
         {
            stopCheckHit();
            stopWalk();
            RiddleGameControl.getInstance().openSharkPanel(m_content.x,m_content.y);
            DelayManage.getInstance().doDelay(2000,killFish);
         }
      }
   }
}

