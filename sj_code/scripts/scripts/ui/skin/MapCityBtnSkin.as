package ui.skin
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class MapCityBtnSkin extends StatefulSkinBase
   {
      
      private var upState:DisplayObject;
      
      private var overState:DisplayObject;
      
      private var downState:DisplayObject;
      
      private var m_scale:Number;
      
      public function MapCityBtnSkin(param1:String, param2:Number = 1.1)
      {
         super();
         this.m_scale = param2;
         this.init(param1);
      }
      
      private function init(param1:String) : void
      {
         var _loc2_:Bitmap = new Bitmap(Global.g_ResourcesManager.namespace1::getResForBitmap(param1));
         var _loc3_:Bitmap = new Bitmap(Global.g_ResourcesManager.namespace1::getResForBitmap(param1));
         this.upState = _loc2_;
         this.downState = _loc2_;
         this.addChildren(this.upState,true);
         this.addChildren(this.downState,false);
         this.overState = _loc3_;
         this.overState.scaleX = this.m_scale;
         this.overState.scaleY = this.m_scale;
         this.overState.x = (this.upState.width - this.overState.width) / 2;
         this.overState.y = (this.upState.height - this.overState.height) / 2;
         this.overState.filters = [new GlowFilter(16777215,1,2,2,5)];
         this.addChildren(this.overState,false);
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
      }
      
      private function resetState() : void
      {
         this.upState.visible = false;
         this.overState.visible = false;
         this.downState.visible = false;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
