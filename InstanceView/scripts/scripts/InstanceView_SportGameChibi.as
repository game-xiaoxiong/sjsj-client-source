package
{
   import flash.display.*;
   import flash.events.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1074")]
   public dynamic class InstanceView_SportGameChibi extends MovieClip
   {
      
      public function InstanceView_SportGameChibi()
      {
         super();
         addFrameScript(74,this.frame75);
      }
      
      internal function frame75() : *
      {
         this.dispatchEvent(new Event("STOP"));
      }
   }
}

