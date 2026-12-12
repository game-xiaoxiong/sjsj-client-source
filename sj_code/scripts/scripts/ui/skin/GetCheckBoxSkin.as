package ui.skin
{
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import utils.ColorTool;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class GetCheckBoxSkin extends StatefulSkinBase
   {
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_selectedState:DisplayObject;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      public function GetCheckBoxSkin(param1:String, param2:String, param3:String)
      {
         super();
         this.fromBitMap(param1,param2,param3);
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_edgeMetrics)
         {
            this.m_edgeMetrics = new EdgeMetrics(3,0,3,0);
         }
         return this.m_edgeMetrics;
      }
      
      private function fromBitMap(param1:String, param2:String, param3:String) : void
      {
         this.m_upState = UIFactory.getBitmap(param1);
         this.addChildren(this.m_upState,true);
         this.m_overState = UIFactory.getBitmap(param2);
         this.addChildren(this.m_overState,false);
         this.m_selectedState = UIFactory.getBitmap(param3);
         this.addChildren(this.m_selectedState,false);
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
         if(Boolean(_loc4_))
         {
            _loc4_.filters = null;
         }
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
               _loc4_ = this.m_upState;
               _loc4_.filters = ColorTool.FILTER_GREY_COLOR;
               break;
            case StatelessType.SELECTED_UP:
               _loc4_ = this.m_selectedState;
               break;
            case StatelessType.SELECTED_OVER:
               _loc4_ = this.m_selectedState;
               break;
            case StatelessType.SELECTED_DOWN:
               _loc4_ = this.m_selectedState;
               break;
            case StatelessType.SELECTED_DISABLED:
               _loc4_ = this.m_selectedState;
               _loc4_.filters = ColorTool.FILTER_GREY_COLOR;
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
         this.m_selectedState.visible = false;
      }
   }
}

