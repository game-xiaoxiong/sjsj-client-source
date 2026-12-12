package wx
{
   import flash.display.Stage;
   import flash.events.MouseEvent;
   import flash.external.ExternalInterface;
   
   public class ScrollControl
   {
      
      private static var _scrollSWFOnly:Boolean;
      
      private static var scrollFun:Function;
      
      private static var swfId:String;
      
      private static var theStage:Stage;
      
      private static var mouseIn:Boolean = false;
      
      private static var embeded:Boolean = false;
      
      public function ScrollControl()
      {
         super();
      }
      
      public static function scrollSWFOnly(param1:Stage, param2:Function = null) : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         swfId = "Loading";
         embedJS();
         _scrollSWFOnly = true;
         scrollFun = param2;
         theStage = param1;
         theStage.addEventListener("mouseOver",stageMouseOverHandler,false,0,true);
         theStage.addEventListener("mouseOut",stageMouseOutHandler,false,0,true);
         ExternalInterface.addCallback("scrollSWFOnly",isScrollSWFOnly);
         ExternalInterface.addCallback("scrollSWF",scroll);
      }
      
      private static function embedJS() : void
      {
         if(embeded)
         {
            return;
         }
         embeded = true;
         var _loc1_:String = "";
         _loc1_ += "function scrollSWF(delta) {        document.getElementById(\'" + swfId + "\').scrollSWF(delta);" + "}";
         _loc1_ += "function isScorllSWFOnly() {        return document.getElementById(\'" + swfId + "\').scrollSWFOnly();" + "}";
         _loc1_ += "function wheel(event){        if (!isScorllSWFOnly()) return;        var delta = 0;        if (!event) event = window.event;        if (event.wheelDelta) {                delta = event.wheelDelta/120;        } else if (event.detail) {                delta = -event.detail/3;        }        var allowWheel;        if (delta) scrollSWF(delta);        if (event.preventDefault) event.preventDefault();        event.returnValue = false;}";
         _loc1_ += "if (window.addEventListener) {        window.addEventListener(\'DOMMouseScroll\', wheel, false);}";
         _loc1_ += "window.onmousewheel = document.onmousewheel = wheel;";
         ExternalInterface.call("eval",_loc1_);
      }
      
      public static function release() : void
      {
         _scrollSWFOnly = false;
         scrollFun = null;
         theStage = null;
         mouseIn = false;
         if(theStage)
         {
            theStage.removeEventListener("mouseOver",stageMouseOverHandler);
            theStage.removeEventListener("mouseOut",stageMouseOutHandler);
         }
      }
      
      private static function isScrollSWFOnly() : Boolean
      {
         return _scrollSWFOnly && mouseIn;
      }
      
      private static function scroll(param1:Number) : void
      {
         if(_scrollSWFOnly && scrollFun != null)
         {
            scrollFun.apply(null,[param1]);
         }
      }
      
      private static function stageMouseOverHandler(param1:MouseEvent) : void
      {
         mouseIn = true;
      }
      
      private static function stageMouseOutHandler(param1:MouseEvent) : void
      {
         mouseIn = false;
      }
   }
}

