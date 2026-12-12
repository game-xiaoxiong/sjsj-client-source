package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import utils.ColorTool;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public final class ComBoxSkin extends StatefulSkinBase
   {
      
      private var upState:DisplayObject;
      
      private var overState:DisplayObject;
      
      private var arrowUp:Bitmap;
      
      private var arrowSel:Bitmap;
      
      private var _edgeMetrics:EdgeMetrics;
      
      public function ComBoxSkin()
      {
         super();
         this.init();
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this._edgeMetrics)
         {
            this._edgeMetrics = new EdgeMetrics(3,0,3,0);
         }
         return this._edgeMetrics;
      }
      
      private function init() : void
      {
         this.upState = GlobalResource.getDisplayObject(GlobalResource.TEXTINPUT);
         this.addChildren(this.upState,true);
         this.arrowUp = UIFactory.getBitmap("SJ_Common_DropDownButton_Blue_Up");
         this.overState = GlobalResource.getDisplayObject(GlobalResource.TEXTINPUT);
         this.addChildren(this.overState,false);
         this.arrowSel = UIFactory.getBitmap("SJ_Common_DropDownButton_Blue_Over");
         this.addChildren(this.arrowSel,false);
         this.addChildren(this.arrowUp,true);
      }
      
      private function addChildren(param1:DisplayObject, param2:Boolean) : void
      {
         param1.visible = param2;
         addChild(param1);
      }
      
      override public function updateDisplayList(param1:int, param2:int, param3:StatelessType) : void
      {
         var _loc4_:DisplayObject = null;
         super.updateDisplayList(param1,param2,param3);
         this.resetState();
         switch(param3)
         {
            case StatelessType.UP:
               _loc4_ = this.upState;
               this.arrowUp.visible = true;
               break;
            case StatelessType.OVER:
               _loc4_ = this.overState;
               this.overState.visible = true;
               this.arrowSel.visible = true;
               break;
            case StatelessType.DOWN:
               _loc4_ = this.overState;
               this.overState.visible = true;
               this.arrowSel.visible = true;
               break;
            case StatelessType.DISABLED:
               _loc4_ = this.upState;
               this.upState.filters = ColorTool.FILTER_GREY_COLOR;
               this.arrowUp.visible = true;
               this.arrowUp.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(Boolean(_loc4_))
         {
            _loc4_.visible = true;
            _loc4_.width = param1;
            _loc4_.height = param2;
            this.arrowUp.x = this.upState.width - this.arrowUp.width - 5;
            this.arrowUp.y = (this.upState.height - this.arrowUp.height) / 2;
            this.arrowSel.x = this.overState.width - this.arrowSel.width - 5;
            this.arrowSel.y = (this.overState.height - this.arrowSel.height) / 2;
         }
      }
      
      private function resetState() : void
      {
         this.upState.visible = false;
         this.overState.visible = false;
         this.arrowUp.visible = false;
         this.arrowSel.visible = false;
         this.arrowUp.filters = null;
         this.upState.filters = null;
      }
   }
}

