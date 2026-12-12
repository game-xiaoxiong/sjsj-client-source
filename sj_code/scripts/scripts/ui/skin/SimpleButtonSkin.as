package ui.skin
{
   import cfg.Global;
   import flash.display.DisplayObject;
   import utils.ColorTool;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class SimpleButtonSkin extends StatefulSkinBase
   {
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_disabledState:DisplayObject;
      
      public function SimpleButtonSkin(param1:String, param2:String, param3:String = "")
      {
         super();
         this.fromBitMap(param1,param2,param3);
      }
      
      private function fromBitMap(param1:String, param2:String, param3:String) : void
      {
         this.m_upState = Global.g_ResourcesManager.namespace1::getResForDisObj(param1);
         this.addChildren(this.m_upState,true);
         this.m_overState = Global.g_ResourcesManager.namespace1::getResForDisObj(param2);
         this.addChildren(this.m_overState,false);
         if(param3 == "")
         {
            param3 = param1;
         }
         this.m_disabledState = Global.g_ResourcesManager.namespace1::getResForDisObj(param1);
         this.m_disabledState.filters = ColorTool.FILTER_GREY_COLOR;
         this.addChildren(this.m_disabledState,false);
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
               _loc4_ = this.m_upState;
               break;
            case StatelessType.OVER:
               _loc4_ = this.m_overState;
               break;
            case StatelessType.DOWN:
               _loc4_ = this.m_upState;
               break;
            case StatelessType.DISABLED:
               _loc4_ = this.m_disabledState;
               break;
            case StatelessType.SELECTED_UP:
               _loc4_ = this.m_upState;
               break;
            case StatelessType.SELECTED_OVER:
               _loc4_ = this.m_overState;
               break;
            case StatelessType.SELECTED_DOWN:
               _loc4_ = this.m_upState;
               break;
            case StatelessType.SELECTED_DISABLED:
               _loc4_ = this.m_disabledState;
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
         this.m_upState.visible = false;
         this.m_overState.visible = false;
         this.m_disabledState.visible = false;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
