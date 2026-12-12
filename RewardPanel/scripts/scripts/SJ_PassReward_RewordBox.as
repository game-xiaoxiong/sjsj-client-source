package
{
   import flash.display.*;
   import flash.events.*;
   import flash.text.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol81")]
   public dynamic class SJ_PassReward_RewordBox extends MovieClip
   {
      
      public var fla_textReselectCount:TextField;
      
      public var fla_btnReselect:SimpleButton;
      
      public var fla_mcReselectDescribe:MovieClip;
      
      public var fla_textConfirmCountDown:TextField;
      
      public var fla_mcCountDown:MovieClip;
      
      public var fla_containerText:MovieClip;
      
      public var fla_btnConfirm:SimpleButton;
      
      public var fla_mcBackGround:MovieClip;
      
      public function SJ_PassReward_RewordBox()
      {
         super();
         addFrameScript(9,this.frame10,20,this.frame21);
      }
      
      internal function frame10() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
      
      internal function frame21() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

