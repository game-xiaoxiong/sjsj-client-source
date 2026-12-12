package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class DropDownItemRendererSkin extends StatefulSkinBase
   {
      
      private var overState:DisplayObject;
      
      private var downState:DisplayObject;
      
      private var selectedUpState:DisplayObject;
      
      private var selectedOverState:DisplayObject;
      
      private var selectedDownState:DisplayObject;
      
      private var _edgeMetrics:EdgeMetrics;
      
      public function DropDownItemRendererSkin()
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
         this.overState = GlobalResource.getDisplayObject(GlobalResource.DropDownPanel_OVER);
         this.addChildren(this.overState,false);
         this.downState = GlobalResource.getDisplayObject(GlobalResource.DropDownPanel_OVER);
         this.addChildren(this.downState,false);
         this.selectedUpState = GlobalResource.getDisplayObject(GlobalResource.DropDownPanel_OVER);
         this.addChildren(this.selectedUpState,false);
         this.selectedOverState = GlobalResource.getDisplayObject(GlobalResource.DropDownPanel_OVER);
         this.addChildren(this.selectedOverState,false);
         this.selectedDownState = GlobalResource.getDisplayObject(GlobalResource.DropDownPanel_OVER);
         this.addChildren(this.selectedDownState,false);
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
            case StatelessType.OVER:
               _loc4_ = this.overState;
               break;
            case StatelessType.DOWN:
               _loc4_ = this.downState;
               break;
            case StatelessType.SELECTED_UP:
               _loc4_ = this.selectedUpState;
               break;
            case StatelessType.SELECTED_OVER:
               _loc4_ = this.selectedOverState;
               break;
            case StatelessType.SELECTED_DOWN:
               _loc4_ = this.selectedDownState;
         }
         if(Boolean(_loc4_))
         {
            _loc4_.visible = true;
            _loc4_.width = param1;
            _loc4_.height = param2;
         }
      }
      
      private function resetState() : void
      {
         this.overState.visible = false;
         this.downState.visible = false;
         this.selectedUpState.visible = false;
         this.selectedOverState.visible = false;
         this.selectedDownState.visible = false;
      }
   }
}

