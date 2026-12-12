package func.pageflip.hydrotik.book
{
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.pageflip.foxaweb.pageflip.PageFlip;
   import func.pageflip.transitions.Tweener;
   
   public class Page extends EventDispatcher
   {
      
      private var _scope:*;
      
      private var flip:Point;
      
      private var front:BitmapData;
      
      private var back:BitmapData;
      
      private var render:Shape;
      
      private var _width:Number;
      
      private var _height:Number;
      
      private var _page:Sprite;
      
      private var _oPage:Page;
      
      private var _name:String;
      
      public function Page(param1:*, param2:Number, param3:Number, param4:Number, param5:Number, param6:*, param7:*, param8:String)
      {
         super();
         _scope = param1;
         _width = param2;
         _height = param3;
         _oPage = this;
         trace(_oPage);
         _name = param8;
         _page = new Sprite();
         _page.x = param4;
         _page.y = param5;
         _scope.addChild(_page);
         render = new Shape();
         _page.addChild(render);
         front = new BitmapData(_width,_height,true,0);
         front.draw(param6);
         back = new BitmapData(_width,_height,true,0);
         back.draw(param7);
         flip = new Point(_width,_height);
         drawPage();
         _page.addEventListener("click",turnPageForward);
      }
      
      public function getName() : String
      {
         return _name;
      }
      
      private function turnPageForward(param1:MouseEvent = null) : void
      {
         _page.removeEventListener("click",turnPageForward);
         dispatchEvent(new PageEvent("flipStart",_page,_oPage,true));
         Tweener.addTween(flip,{
            "x":-_width,
            "y":_height,
            "_bezier":{
               "x":0,
               "y":0
            },
            "time":3,
            "transition":"easeoutquad",
            "onUpdate":drawPage,
            "onComplete":onPageDoneForward
         });
      }
      
      private function drawPage() : void
      {
         render.graphics.clear();
         var _loc1_:Object = PageFlip.computeFlip(flip,new Point(1,1),front.width,back.height,true,1);
         PageFlip.drawBitmapSheet(_loc1_,render,front,back);
      }
      
      private function onPageDoneForward() : void
      {
         dispatchEvent(new PageEvent("flipComplete",_page,_oPage,true));
         _page.addEventListener("click",turnPageBack);
      }
      
      private function onPageDoneBack() : void
      {
         dispatchEvent(new PageEvent("flipComplete",_page,_oPage,true));
         _page.addEventListener("click",turnPageForward);
      }
      
      private function turnPageBack(param1:MouseEvent = null) : void
      {
         _page.removeEventListener("click",turnPageBack);
         dispatchEvent(new PageEvent("flipStart",_page,_oPage,true));
         Tweener.addTween(flip,{
            "x":_width,
            "y":_height,
            "_bezier":{
               "x":0,
               "y":0
            },
            "time":3,
            "transition":"easeoutquad",
            "onUpdate":drawPage,
            "onComplete":onPageDoneBack
         });
      }
   }
}

