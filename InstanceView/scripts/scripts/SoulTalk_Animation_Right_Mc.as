package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1120")]
   public dynamic class SoulTalk_Animation_Right_Mc extends MovieClip
   {
      
      public var fla_mcSoulWord:MovieClip;
      
      public var fla_mcSoulHolder:MovieClip;
      
      public function SoulTalk_Animation_Right_Mc()
      {
         super();
         addFrameScript(58,this.frame59);
      }
      
      internal function frame59() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

