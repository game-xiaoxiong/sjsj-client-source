package ui.skin
{
   import flash.display.DisplayObject;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class TplGraphicButtonSkin extends StatefulSkinBase
   {
      
      private var _upState:DisplayObject;
      
      private var _overState:DisplayObject;
      
      private var _downState:DisplayObject;
      
      private var _disabledState:DisplayObject;
      
      private var _selectedUpState:DisplayObject;
      
      private var _selectedOverState:DisplayObject;
      
      private var _selectedDownState:DisplayObject;
      
      private var _selectedDisabledState:DisplayObject;
      
      public var _edgeMetrics:EdgeMetrics;
      
      public function TplGraphicButtonSkin(param1:EdgeMetrics)
      {
         super();
         this._edgeMetrics = param1;
      }
      
      public function get upState() : DisplayObject
      {
         return this._upState;
      }
      
      public function set upState(param1:DisplayObject) : void
      {
         this._upState = param1;
         this.addStateChild(this._upState,false);
      }
      
      public function get overState() : DisplayObject
      {
         return this._overState;
      }
      
      public function set overState(param1:DisplayObject) : void
      {
         this._overState = param1;
         this.addStateChild(this._overState,false);
      }
      
      public function get downState() : DisplayObject
      {
         return this._downState;
      }
      
      public function set downState(param1:DisplayObject) : void
      {
         this._downState = param1;
         this.addStateChild(this._downState,false);
      }
      
      public function get disabledState() : DisplayObject
      {
         return this._disabledState;
      }
      
      public function set disabledState(param1:DisplayObject) : void
      {
         this._disabledState = param1;
         this.addStateChild(this._disabledState,false);
      }
      
      public function get selectedUpState() : DisplayObject
      {
         return this._selectedUpState;
      }
      
      public function set selectedUpState(param1:DisplayObject) : void
      {
         this._selectedUpState = param1;
         this.addStateChild(this._selectedUpState,false);
      }
      
      public function get selectedOverState() : DisplayObject
      {
         return this._selectedOverState;
      }
      
      public function set selectedOverState(param1:DisplayObject) : void
      {
         this._selectedOverState = param1;
         this.addStateChild(this._selectedOverState,false);
      }
      
      public function get selectedDownState() : DisplayObject
      {
         return this._selectedDownState;
      }
      
      public function set selectedDownState(param1:DisplayObject) : void
      {
         this._selectedDownState = param1;
         this.addStateChild(this._selectedDownState,false);
      }
      
      public function get selectedDisabledState() : DisplayObject
      {
         return this._selectedDisabledState;
      }
      
      public function set selectedDisabledState(param1:DisplayObject) : void
      {
         this._selectedDisabledState = param1;
         this.addStateChild(this._selectedDisabledState,false);
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         return this._edgeMetrics;
      }
      
      private function addStateChild(param1:DisplayObject, param2:Boolean) : void
      {
         if(param1 != null)
         {
            param1.visible = param2;
            addChild(param1);
         }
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
         if(this.disabledState != null)
         {
            this.disabledState.visible = false;
         }
         if(this.selectedUpState != null)
         {
            this.selectedUpState.visible = false;
         }
         if(this.selectedOverState != null)
         {
            this.selectedOverState.visible = false;
         }
         if(this.selectedDownState != null)
         {
            this.selectedDownState.visible = false;
         }
         if(this.selectedDisabledState != null)
         {
            this.selectedDisabledState.visible = false;
         }
      }
   }
}

