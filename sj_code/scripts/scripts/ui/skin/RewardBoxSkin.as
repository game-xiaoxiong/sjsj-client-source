package ui.skin
{
   import flash.display.DisplayObject;
   import ui.base.UIFactory;
   import wx.component.StatelessType;
   import wx.core.EdgeMetrics;
   import wx.skin.StatefulSkinBase;
   
   public class RewardBoxSkin extends StatefulSkinBase
   {
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_edgeMetrics:EdgeMetrics;
      
      public function RewardBoxSkin()
      {
         super();
         this.init();
      }
      
      override public function get edgeMetrics() : EdgeMetrics
      {
         if(!this.m_edgeMetrics)
         {
            this.m_edgeMetrics = new EdgeMetrics(0,0,0,0);
         }
         return this.m_edgeMetrics;
      }
      
      private function init() : void
      {
         this.m_upState = UIFactory.getBitmap("SJ_Reward_ItemBox_Up");
         this.addChildren(this.m_upState,true);
         this.m_overState = UIFactory.getBitmap("SJ_Reward_ItemBox_Over");
         this.addChildren(this.m_overState,false);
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
               _loc4_ = this.m_upState;
               break;
            case StatelessType.SELECTED_UP:
            case StatelessType.SELECTED_OVER:
            case StatelessType.SELECTED_DOWN:
            case StatelessType.SELECTED_DISABLED:
               _loc4_ = this.m_upState;
         }
         if(Boolean(_loc4_))
         {
            _loc4_.visible = true;
         }
      }
      
      private function resetState() : void
      {
         this.m_upState.visible = false;
         this.m_overState.visible = false;
      }
   }
}

