package func.pageflip
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import func.pageflip.hydrotik.book.Page;
   import func.pageflip.hydrotik.book.PageEvent;
   import uiComponent.window.F_window;
   
   public class FlipBook extends F_window
   {
      
      private var prevPage:DisplayObject;
      
      public function FlipBook()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["PageFlipUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("PageFlip_Panel_Mc") as MovieClip;
         initPanel();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function initPanel() : void
      {
         var _loc7_:BookPage = new BookPage(1);
         var _loc8_:BookPage = new BookPage(2);
         var _loc3_:Page = new Page(this,_loc7_.width,_loc7_.height,_loc7_.width,0,_loc7_,_loc8_,"Pages 1 and 2");
         _loc3_.addEventListener("flipStart",onFlipStartHandler);
         _loc3_.addEventListener("flipComplete",onFlipCompleteHandler);
         var _loc9_:BookPage = new BookPage(3);
         var _loc4_:BookPage = new BookPage(4);
         var _loc2_:Page = new Page(this,_loc9_.width,_loc9_.height,_loc9_.width,0,_loc9_,_loc4_,"Pages 3 and 4");
         _loc2_.addEventListener("flipStart",onFlipStartHandler);
         _loc2_.addEventListener("flipComplete",onFlipCompleteHandler);
         var _loc5_:BookPage = new BookPage(5);
         var _loc6_:BookPage = new BookPage(6);
         var _loc1_:Page = new Page(this,_loc5_.width,_loc5_.height,_loc5_.width,0,_loc5_,_loc6_,"Pages 5 and 6");
         _loc1_.addEventListener("flipStart",onFlipStartHandler);
         _loc1_.addEventListener("flipComplete",onFlipCompleteHandler);
      }
      
      private function onFlipStartHandler(param1:PageEvent) : void
      {
         trace("Flip Started! " + param1.page.getName() + " - " + param1.targ);
         setChildIndex(param1.targ,this.numChildren - 1);
      }
      
      private function onFlipCompleteHandler(param1:PageEvent) : void
      {
         trace("Flip Completed! " + param1.page.getName() + " - " + param1.targ);
         prevPage = param1.targ;
      }
   }
}

