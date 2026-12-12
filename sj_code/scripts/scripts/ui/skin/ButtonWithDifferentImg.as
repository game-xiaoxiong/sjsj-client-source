package ui.skin
{
   import flash.display.DisplayObject;
   import wx.component.StatelessType;
   import wx.skin.StatefulSkinBase;
   
   public class ButtonWithDifferentImg extends StatefulSkinBase
   {
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_downState:DisplayObject;
      
      public function ButtonWithDifferentImg(param1:DisplayObject, param2:DisplayObject, param3:DisplayObject = null)
      {
         super();
         if(param3 == null)
         {
            param3 = param2;
         }
         this.m_upState = param1;
         addChild(this.m_upState);
         this.m_overState = param2;
         addChild(this.m_overState);
         this.m_overState.visible = false;
         this.m_downState = param3;
         addChild(this.m_downState);
         this.m_downState.visible = false;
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
               _loc4_ = this.m_downState;
               break;
            case StatelessType.SELECTED_DOWN:
            case StatelessType.SELECTED_OVER:
            case StatelessType.SELECTED_UP:
               _loc4_ = this.m_downState;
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
         this.m_downState.visible = false;
      }
   }
}

