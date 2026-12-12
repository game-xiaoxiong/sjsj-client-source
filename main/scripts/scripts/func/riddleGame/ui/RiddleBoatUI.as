package func.riddleGame.ui
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.riddleGame.RiddleGameControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.easing.TweenUtil;
   
   public class RiddleBoatUI
   {
      
      private static const START_STATUS:int = 1;
      
      private static const STOP_STATUS:int = 2;
      
      private static const m_arr:Array = ["流星雨？","包子？","是元宵！","煮了吃吧","船那边飘来一股香味"];
      
      private var m_content:MovieClip;
      
      private var m_break:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_holder:MovieClip;
      
      private var m_mcHit:MovieClip;
      
      private var m_ox:int;
      
      private var m_progress:MovieClip;
      
      private var m_subProgress:MovieClip;
      
      private var fishStatus:int;
      
      private var m_hitTimeNoTooth:int = 0;
      
      private var m_hitTimeHaveTooth:int = 0;
      
      public function RiddleBoatUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_break = m_content["fla_mcBreak"];
         m_normal = m_content["fla_mcNormal"];
         m_mcHit = m_content["fla_mcHit"];
         m_progress = m_content["fla_mcProgress"];
         m_subProgress = m_progress["fla_mcProgress"];
         m_progress.visible = false;
         m_break.stop();
         m_normal.play();
         m_break.visible = false;
         m_normal.visible = true;
         m_content.buttonMode = true;
         m_ox = m_content.x;
         m_content.addEventListener("enterFrame",onCheckHit);
         m_content.addEventListener("click",onBoatClick);
      }
      
      public function get content() : MovieClip
      {
         return m_content;
      }
      
      private function walkAround(param1:* = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(fishStatus == 2)
         {
            return;
         }
         _loc2_ = CommonUtils.getRandomInRange(15,377);
         _loc3_ = CommonUtils.getRandomInRange(175,400);
         var _loc4_:Number = Math.sqrt(Math.pow(m_content.x - _loc2_,2) + Math.pow(m_content.y - _loc3_,2)) / 185;
         var _loc5_:Number = CommonUtils.getRandomInRange(5,15) / 10;
         TweenUtil.tweenTo(m_content,_loc4_,{
            "x":_loc2_,
            "y":_loc3_,
            "onComplete":walkAround
         },_loc5_);
      }
      
      public function startWalk() : void
      {
         fishStatus = 1;
         m_progress.visible = true;
         walkAround();
      }
      
      public function stopWalk() : void
      {
         fishStatus = 2;
         TweenUtil.removeTween(m_content,false);
      }
      
      protected function onCheckHit(param1:Event) : void
      {
         var _loc2_:int = 0;
         if(RiddleGameControl.getInstance().checkHitFish(m_mcHit))
         {
            if(RiddleGameControl.getInstance().isTooth)
            {
               m_hitTimeHaveTooth = m_hitTimeHaveTooth + 1;
               _loc2_ = m_hitTimeHaveTooth * -18.333333333333332;
               TweenUtil.tweenTo(m_subProgress,0.4,{"x":_loc2_});
               m_content.x -= 20;
               if(m_hitTimeHaveTooth >= 6)
               {
                  stopWalk();
                  m_normal.stop();
                  m_break.visible = true;
                  m_normal.visible = false;
                  m_break.addEventListener("enterFrame",onBreakBoat);
                  m_break.gotoAndPlay(1);
               }
            }
            else
            {
               m_hitTimeNoTooth = m_hitTimeNoTooth + 1;
               if(m_hitTimeNoTooth > m_arr.length)
               {
                  m_hitTimeNoTooth = m_arr.length;
               }
               PromptControl.getInstance().autoDestroyText(m_arr[m_hitTimeNoTooth - 1]);
               m_content.x = m_ox - 20;
               onBeHit();
            }
         }
      }
      
      private function onBeHit() : void
      {
         TweenUtil.tweenTo(m_content,0.3,{"x":m_ox});
      }
      
      protected function onBoatClick(param1:MouseEvent) : void
      {
         if(RiddleGameControl.getInstance().isTooth)
         {
            PromptControl.getInstance().autoDestroyText("\"刚才有什么东西闪瞎了我的眼睛\",船上传来一个声音");
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("\"我是要当海贼王的女人\",船上传来一个声音");
         }
      }
      
      protected function onBreakBoat(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            m_break.visible = false;
            m_normal.visible = false;
            _loc2_.removeEventListener("enterFrame",onBreakBoat);
            RiddleGameControl.getInstance().openSuccessPanel();
         }
      }
   }
}

