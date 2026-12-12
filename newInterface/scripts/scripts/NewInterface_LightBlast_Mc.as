package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol302")]
   public dynamic class NewInterface_LightBlast_Mc extends MovieClip
   {
      
      public function NewInterface_LightBlast_Mc()
      {
         super();
         addFrameScript(9,this.frame10);
      }
      
      internal function frame10() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

