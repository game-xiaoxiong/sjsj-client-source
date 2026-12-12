package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import wx.core.EdgeMetrics;
   import wx.skin.StatelessSkinBase;
   
   public class SkinComponent extends StatelessSkinBase
   {
      
      private var m_background:DisplayObject;
      
      private var m_type:int;
      
      private var m_em:EdgeMetrics;
      
      public function SkinComponent(param1:Object, param2:EdgeMetrics = null)
      {
         super();
         if(param1 is Class)
         {
            this.m_type = 1;
            this.getClassBG(param1 as Class);
         }
         else if(param1 is String)
         {
            this.m_type = 2;
            this.getBitmapBG(param1 as String);
         }
         if(Boolean(param2))
         {
            this.m_em = param2;
         }
      }
      
      private function getClassBG(param1:Class) : void
      {
         if(!this.m_background)
         {
            this.m_background = GlobalResource.getDisplayObject(param1);
            addChild(this.m_background);
         }
      }
      
      private function getBitmapBG(param1:String) : void
      {
         if(!this.m_background)
         {
            this.m_background = UIFactory.getBitmap(param1);
            addChild(this.m_background);
         }
      }
      
      override public function updateDisplayList(param1:int, param2:int) : void
      {
         super.updateDisplayList(param1,param2);
         if(this.m_type == 1)
         {
            this.m_background.width = param1;
            this.m_background.height = param2;
         }
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_em)
         {
            this.m_em = new EdgeMetrics(1,1,1,1);
         }
         return this.m_em;
      }
   }
}

