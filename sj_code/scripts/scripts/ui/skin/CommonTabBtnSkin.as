package ui.skin
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import utils.ColorTool;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class CommonTabBtnSkin extends StatefulSkinBase
   {
      
      private var upState:DisplayObject;
      
      private var overState:DisplayObject;
      
      private var selectedState:DisplayObject;
      
      private var selectedOver:DisplayObject;
      
      private var m_currSkin:DisplayObject;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      public function CommonTabBtnSkin()
      {
         super();
      }
      
      public function setDisplayObject(param1:DisplayObject, param2:DisplayObject = null, param3:DisplayObject = null, param4:DisplayObject = null) : void
      {
         this.upState = param1;
         this.overState = param2;
         this.selectedState = param3;
         this.selectedOver = param4;
         this.addChildren();
         this.resetVisible();
         mouseChildren = false;
         mouseEnabled = false;
      }
      
      private function addChildren() : void
      {
         if(!this.upState)
         {
            return;
         }
         if(!this.overState)
         {
            this.overState = this.upState;
         }
         if(!this.selectedState)
         {
            this.selectedState = this.overState;
         }
         if(!this.selectedOver)
         {
            this.selectedOver = this.selectedState;
         }
         addChild(this.upState);
         addChild(this.overState);
         addChild(this.selectedState);
         addChild(this.selectedOver);
      }
      
      private function resetVisible() : void
      {
         this.upState.visible = false;
         this.overState.visible = false;
         this.selectedState.visible = false;
         this.selectedOver.visible = false;
         if(Boolean(this.m_currSkin) && Boolean(this.m_currSkin.filters))
         {
            this.m_currSkin.filters = null;
         }
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_edgeMetrics)
         {
            this.m_edgeMetrics = new EdgeMetrics(0,0,0,0);
         }
         return this.m_edgeMetrics;
      }
      
      public function set edgeMetrics(param1:EdgeMetrics) : void
      {
         this.m_edgeMetrics = param1;
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         super.updateDisplayList(param1,param2,param3);
         this.resetVisible();
         switch(param3)
         {
            case StatelessType.UP:
               this.m_currSkin = this.upState;
               break;
            case StatelessType.OVER:
               this.m_currSkin = this.overState;
               break;
            case StatelessType.DOWN:
               this.m_currSkin = this.upState;
               break;
            case StatelessType.DISABLED:
               this.m_currSkin = this.upState;
               this.m_currSkin.filters = ColorTool.FILTER_GREY_COLOR;
               break;
            case StatelessType.SELECTED_UP:
               this.m_currSkin = this.selectedState;
               break;
            case StatelessType.SELECTED_OVER:
               this.m_currSkin = this.selectedOver;
               break;
            case StatelessType.SELECTED_DOWN:
               this.m_currSkin = this.selectedState;
               break;
            case StatelessType.SELECTED_DISABLED:
               this.m_currSkin = this.selectedState;
               this.m_currSkin.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(!(this.m_currSkin is Bitmap))
         {
            this.m_currSkin.width = param1;
            this.m_currSkin.height = param2;
         }
         if(Boolean(this.m_currSkin))
         {
            this.m_currSkin.visible = true;
         }
      }
   }
}

