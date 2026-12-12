package ui.skin
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class ButtonSkin extends StatefulSkinBase
   {
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_downState:DisplayObject;
      
      private var m_disabledState:DisplayObject;
      
      private var m_selectedUpState:DisplayObject;
      
      private var m_selectedOverState:DisplayObject;
      
      private var m_selectedDownState:DisplayObject;
      
      private var m_selectedDisabledState:DisplayObject;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      public function ButtonSkin()
      {
         super();
         this.init();
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_edgeMetrics)
         {
            this.m_edgeMetrics = new EdgeMetrics(6,0,6,0);
         }
         return this.m_edgeMetrics;
      }
      
      private function init() : void
      {
         this.m_upState = GlobalResource.getDisplayObject(GlobalResource.BUTTON_UP);
         this.addChildren(this.m_upState,true);
         this.m_overState = GlobalResource.getDisplayObject(GlobalResource.BUTTON_OVER);
         this.addChildren(this.m_overState,false);
         this.m_disabledState = GlobalResource.getDisplayObject(GlobalResource.BUTTON_DISABLED);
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
               _loc4_ = this.m_upState;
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

