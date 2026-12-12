package Loading
{
   import flash.display.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol150")]
   public dynamic class Advertisement_View extends MovieClip
   {
      
      public var fla_mcStartView:MovieClip;
      
      public var fla_mcNightView:MovieClip;
      
      public function Advertisement_View()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

