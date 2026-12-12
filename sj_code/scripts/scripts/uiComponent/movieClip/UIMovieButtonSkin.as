package uiComponent.movieClip
{
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import uiComponent.button.F_button;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class UIMovieButtonSkin extends StatefulSkinBase
   {
      
      private var m_kButton:SimpleButton;
      
      private var m_arrFrames:Array;
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_downState:DisplayObject;
      
      private var m_disabledState:DisplayObject;
      
      private var m_selectedUpState:DisplayObject;
      
      private var m_selectedOverState:DisplayObject;
      
      private var m_selectedDownState:DisplayObject;
      
      private var m_selectedDisabledState:DisplayObject;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      public function UIMovieButtonSkin(param1:SimpleButton, param2:Array = null)
      {
         super();
         this.m_kButton = param1;
         this.m_arrFrames = Boolean(param2) ? param2 : [0,0,0];
         this.initSkin();
      }
      
      private function initSkin() : void
      {
         this.m_upState = new UIMovieProxy(new UIMovieData(this.m_kButton.upState,this.m_arrFrames[0]));
         this.m_overState = new UIMovieProxy(new UIMovieData(this.m_kButton.overState,this.m_arrFrames[1]));
         this.m_downState = new UIMovieProxy(new UIMovieData(this.m_kButton.downState,this.m_arrFrames[2]));
         this.m_disabledState = this.m_upState;
         this.m_selectedUpState = this.m_downState;
         this.m_selectedOverState = this.m_downState;
         this.m_selectedDownState = this.m_downState;
         this.m_selectedDisabledState = this.m_downState;
         this.m_overState.visible = false;
         this.m_downState.visible = false;
         addChild(this.m_upState);
         addChild(this.m_overState);
         addChild(this.m_downState);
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
            case StatelessType.DISABLED:
               _loc4_ = this.m_disabledState;
               break;
            case StatelessType.SELECTED_UP:
               _loc4_ = this.m_selectedUpState;
               break;
            case StatelessType.SELECTED_OVER:
               _loc4_ = this.m_selectedOverState;
               break;
            case StatelessType.SELECTED_DOWN:
               _loc4_ = this.m_selectedDownState;
               break;
            case StatelessType.SELECTED_DISABLED:
               _loc4_ = this.m_selectedDisabledState;
         }
         if(Boolean(_loc4_))
         {
            _loc4_.visible = true;
         }
         if(param3 == StatelessType.DISABLED || param3 == StatelessType.SELECTED_DISABLED)
         {
            if(_loc4_.filters != F_button.FILTER_GREY_COLOR)
            {
               _loc4_.filters = F_button.FILTER_GREY_COLOR;
            }
         }
         else if(_loc4_.filters != null)
         {
            _loc4_.filters = null;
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

