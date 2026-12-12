package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import utils.ColorTool;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class CheckBoxSkin extends StatefulSkinBase
   {
      
      private var upState:DisplayObject;
      
      private var overState:DisplayObject;
      
      private var downState:DisplayObject;
      
      private var disabledState:DisplayObject;
      
      private var selectedUpState:DisplayObject;
      
      private var selectedOverState:DisplayObject;
      
      private var selectedDownState:DisplayObject;
      
      private var selectedDisabledState:DisplayObject;
      
      private var _edgeMetrics:EdgeMetrics;
      
      public function CheckBoxSkin()
      {
         super();
         this.init();
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this._edgeMetrics)
         {
            this._edgeMetrics = new EdgeMetrics(0,0,0,0);
         }
         return this._edgeMetrics;
      }
      
      private function init() : void
      {
         this.upState = GlobalResource.getDisplayObject(GlobalResource.CHECKBOX_UP);
         this.addChildren(this.upState,true);
         this.overState = GlobalResource.getDisplayObject(GlobalResource.CHECKBOX_OVER);
         this.addChildren(this.overState,false);
         this.disabledState = GlobalResource.getDisplayObject(GlobalResource.CHECKBOX_UP);
         ColorTool.setButtonGrayFilter(this.disabledState);
         this.addChildren(this.disabledState,false);
         this.selectedUpState = GlobalResource.getDisplayObject(GlobalResource.CHECKBOX_SELECTED);
         this.addChildren(this.selectedUpState,false);
         this.selectedOverState = GlobalResource.getDisplayObject(GlobalResource.CHECKBOX_SELECTEDOVER);
         this.addChildren(this.selectedOverState,false);
         this.selectedDisabledState = GlobalResource.getDisplayObject(GlobalResource.CHECKBOX_SELECTED);
         ColorTool.setButtonGrayFilter(this.selectedDisabledState);
         this.addChildren(this.selectedDisabledState,false);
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
               break;
            case StatelessType.OVER:
               _loc4_ = this.overState;
               break;
            case StatelessType.DOWN:
               _loc4_ = this.upState;
               break;
            case StatelessType.DISABLED:
               _loc4_ = this.disabledState;
               break;
            case StatelessType.SELECTED_UP:
               _loc4_ = this.selectedUpState;
               break;
            case StatelessType.SELECTED_OVER:
               _loc4_ = this.selectedOverState;
               break;
            case StatelessType.SELECTED_DOWN:
               _loc4_ = this.selectedUpState;
               break;
            case StatelessType.SELECTED_DISABLED:
               _loc4_ = this.selectedDisabledState;
         }
         if(Boolean(_loc4_))
         {
            _loc4_.visible = true;
         }
      }
      
      private function resetState() : void
      {
         this.upState.visible = false;
         this.overState.visible = false;
         this.disabledState.visible = false;
         this.selectedUpState.visible = false;
         this.selectedOverState.visible = false;
         this.selectedDisabledState.visible = false;
      }
   }
}

