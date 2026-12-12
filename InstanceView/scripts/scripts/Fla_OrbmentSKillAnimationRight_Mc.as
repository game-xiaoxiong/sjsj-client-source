package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1132")]
   public dynamic class Fla_OrbmentSKillAnimationRight_Mc extends MovieClip
   {
      
      public var fla_mcSoulWord:MovieClip;
      
      public var fla_mcSoulHolder:MovieClip;
      
      public function Fla_OrbmentSKillAnimationRight_Mc()
      {
         super();
         addFrameScript(38,this.frame39);
      }
      
      internal function frame39() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

