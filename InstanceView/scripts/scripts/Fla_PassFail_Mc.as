package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1056")]
   public dynamic class Fla_PassFail_Mc extends MovieClip
   {
      
      public function Fla_PassFail_Mc()
      {
         super();
         addFrameScript(62,this.frame63);
      }
      
      internal function frame63() : *
      {
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

