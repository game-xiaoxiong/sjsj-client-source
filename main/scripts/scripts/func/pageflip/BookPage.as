package func.pageflip
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class BookPage extends Sprite
   {
      
      private var m_index:int;
      
      public function BookPage(param1:int)
      {
         super();
         m_index = param1;
         createChildren();
      }
      
      private function createChildren() : void
      {
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("PageFlip_Panel_Mc" + m_index) as MovieClip;
         this.addChild(_loc1_);
         initPanel();
      }
      
      private function initPanel() : void
      {
      }
   }
}

