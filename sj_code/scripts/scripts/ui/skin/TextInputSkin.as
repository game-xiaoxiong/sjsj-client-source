package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class TextInputSkin extends StatelessSkinBase
   {
      
      private var background:DisplayObject;
      
      private var em:EdgeMetrics;
      
      private var m_skinSource:Class;
      
      public function TextInputSkin(param1:Class = null)
      {
         super();
         if(param1 == null)
         {
            param1 = GlobalResource.TEXTINPUT;
         }
         this.m_skinSource = param1;
         this.init();
      }
      
      private function init() : void
      {
         if(!this.background)
         {
            this.background = GlobalResource.getDisplayObject(this.m_skinSource);
            addChild(this.background);
         }
      }
      
      override public function updateDisplayList(param1:int, param2:int) : void
      {
         super.updateDisplayList(param1,param2);
         this.background.width = param1;
         this.background.height = param2;
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.em)
         {
            this.em = new EdgeMetrics(4,1,4,1);
         }
         return this.em;
      }
   }
}

