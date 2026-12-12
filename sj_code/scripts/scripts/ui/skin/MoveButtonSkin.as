package ui.skin
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class MoveButtonSkin extends StatefulSkinBase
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
      
      public function MoveButtonSkin()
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
         var _loc1_:Bitmap = new Bitmap(Global.g_ResourcesManager.namespace1::getResForBitmap("SJ_Task_Follow_Move_up"));
         var _loc2_:Bitmap = new Bitmap(Global.g_ResourcesManager.namespace1::getResForBitmap("SJ_Task_Follow_Move_Sel"));
         var _loc3_:Bitmap = new Bitmap(Global.g_ResourcesManager.namespace1::getResForBitmap("SJ_Task_Follow_Move_up"));
         var _loc4_:Bitmap = new Bitmap(Global.g_ResourcesManager.namespace1::getResForBitmap("SJ_Task_Follow_Move_Sel"));
         this.upState = _loc1_;
         this.addChildren(this.upState,true);
         this.overState = _loc2_;
         this.addChildren(this.overState,false);
         this.downState = _loc1_;
         this.addChildren(this.downState,false);
         this.disabledState = _loc1_;
         this.addChildren(this.disabledState,false);
         this.selectedUpState = _loc3_;
         this.addChildren(this.selectedUpState,false);
         this.selectedOverState = _loc4_;
         this.addChildren(this.selectedOverState,false);
         this.selectedDownState = _loc3_;
         this.addChildren(this.selectedDownState,false);
         this.selectedDisabledState = _loc3_;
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
               _loc4_ = this.downState;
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
               _loc4_ = this.selectedDownState;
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
         this.downState.visible = false;
         this.disabledState.visible = false;
         this.selectedUpState.visible = false;
         this.selectedOverState.visible = false;
         this.selectedDownState.visible = false;
         this.selectedDisabledState.visible = false;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
