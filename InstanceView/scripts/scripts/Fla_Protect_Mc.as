package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol985")]
   public dynamic class Fla_Protect_Mc extends MovieClip
   {
      
      public function Fla_Protect_Mc()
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

