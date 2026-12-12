package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol321")]
   public dynamic class NewInterface_LightAppear_Mc extends MovieClip
   {
      
      public function NewInterface_LightAppear_Mc()
      {
         super();
         addFrameScript(17,this.frame18);
      }
      
      internal function frame18() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

