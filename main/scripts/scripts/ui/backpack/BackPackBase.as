package ui.backpack
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import uiComponent.window.F_window;
   
   public class BackPackBase extends F_window
   {
      
      protected var m_viewRight:Sprite = new Sprite();
      
      protected var m_viewLeft:Sprite = new Sprite();
      
      protected var m_viewBottom:Sprite = new Sprite();
      
      public function BackPackBase()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_BackPack_Window") as MovieClip;
         super.createChildren();
         this.addElement(this.m_mainView);
         this.addElement(this.m_viewLeft);
         this.addElement(this.m_viewRight);
         this.addElement(this.m_viewBottom);
      }
      
      protected function addElementR(param1:DisplayObject) : DisplayObject
      {
         this.m_viewRight.addChild(param1);
         return param1;
      }
      
      protected function addElementL(param1:DisplayObject) : DisplayObject
      {
         this.m_viewLeft.addChild(param1);
         return param1;
      }
      
      protected function addElementBottom(param1:DisplayObject) : DisplayObject
      {
         this.m_viewBottom.addChild(param1);
         return param1;
      }
      
      public function showLeftPack() : void
      {
         this.m_viewRight.x = 0;
         this.m_viewBottom.y = 328;
         this.m_viewLeft.visible = false;
      }
      
      public function showAll() : void
      {
         this.m_viewRight.x = 228;
         this.m_viewBottom.y = 285;
         this.m_viewLeft.visible = true;
      }
   }
}

