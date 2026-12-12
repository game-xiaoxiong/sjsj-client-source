package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class MinimizeButtonSkin extends StatefulSkinBase
   {
      
      private var upState:DisplayObject;
      
      private var overState:DisplayObject;
      
      private var downState:DisplayObject;
      
      private var disabledState:DisplayObject;
      
      public function MinimizeButtonSkin()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.upState = GlobalResource.getDisplayObject(GlobalResource.MINIMIZEBTN_UP);
         this.overState = GlobalResource.getDisplayObject(GlobalResource.MINIMIZEBTN_OVER);
         this.downState = GlobalResource.getDisplayObject(GlobalResource.MINIMIZEBTN_DOWN);
         this.addChildren(this.upState,true);
         this.addChildren(this.overState,false);
         this.addChildren(this.downState,false);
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
               _loc4_ = this.downState;
               break;
            case StatelessType.DISABLED:
         }
         _loc4_.visible = true;
         _loc4_.width = param1;
         _loc4_.height = param2;
      }
      
      private function resetState() : void
      {
         this.upState.visible = false;
         this.overState.visible = false;
         this.downState.visible = false;
      }
   }
}

