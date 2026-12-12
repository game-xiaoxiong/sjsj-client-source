package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol991")]
   public dynamic class Fla_Dangerous_Mc extends MovieClip
   {
      
      public function Fla_Dangerous_Mc()
      {
         super();
         addFrameScript(60,this.frame61);
      }
      
      internal function frame61() : *
      {
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

