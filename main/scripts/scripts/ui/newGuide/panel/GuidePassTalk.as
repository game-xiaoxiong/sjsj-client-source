package ui.newGuide.panel
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GuidePassTalk extends GuideTalkingDialog
   {
      
      private var m_timer:Timer;
      
      public function GuidePassTalk()
      {
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("Fla_GuideTalkingDialog") as MovieClip;
         super(_loc1_);
      }
      
      public function setPassText(param1:String, param2:String, param3:String, param4:String, param5:int, param6:int) : void
      {
         this.m_backGround.visible = false;
         this.m_btnCancel.visible = false;
         this.m_btnConfirm.visible = false;
         this.m_btnJumpOver.visible = false;
         this.m_textAnswer.visible = false;
         this.m_textChapterFirstName.visible = false;
         this.m_textChapterSecondName.visible = false;
         this.m_textHint.visible = false;
         this.m_mcRewardFrame.visible = false;
         this.m_mcUpBackGround.visible = false;
         this.m_textHint.text = param3;
         this.m_textTalkerName.text = param1;
         this.m_headPic.getBitmapDataByStr(param4);
         this.m_headPic.x = param5;
         this.m_headPic.y = param6;
         this.m_textDialog.addText(this.changeText(param2));
         this.m_textDialog.addEventListener("complete",onTextComplete);
         m_textOver = false;
      }
      
      override protected function onTextComplete(param1:Event) : void
      {
         this.m_textOver = true;
         this.m_textHint.visible = true;
      }
      
      public function setLastTime(param1:int) : void
      {
         if(this.m_timer)
         {
            this.m_timer.removeEventListener("timerComplete",onComplete);
            this.m_timer.stop();
            this.m_timer = null;
         }
         this.m_timer = new Timer(param1,1);
         this.m_timer.addEventListener("timerComplete",onComplete);
         this.m_timer.start();
      }
      
      private function onComplete(param1:TimerEvent) : void
      {
         if(this.m_timer)
         {
            this.m_timer.removeEventListener("timerComplete",onComplete);
            this.m_timer.stop();
            this.m_timer = null;
         }
         this.hide();
      }
   }
}

