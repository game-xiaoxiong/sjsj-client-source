package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol131")]
   public dynamic class NewInterface_GridLight_Mc extends MovieClip
   {
      
      public function NewInterface_GridLight_Mc()
      {
         super();
         addFrameScript(13,this.frame14);
      }
      
      internal function frame14() : *
      {
         stop();
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

