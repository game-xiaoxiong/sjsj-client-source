package func.barracks.godCamp.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_BitmapButton;
   import wx.core.UIComponent;
   
   public class GodCampActivityItem extends CommonSubUI
   {
      
      private var m_data:Object;
      
      private var m_btn:F_BitmapButton;
      
      public function GodCampActivityItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initUI();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      private function initUI() : void
      {
         m_content.removeChildAt(0);
         m_btn = new F_BitmapButton();
         m_btn.getBitmapData("SJ_GodCamp_Activity_none");
         m_content.addChild(m_btn);
      }
      
      public function resetData(param1:Object) : void
      {
         if(m_data == param1)
         {
            return;
         }
         m_data = param1;
         if(m_data)
         {
            m_btn.getBitmapData(m_data.bitmapName);
            m_btn.clickCallback = m_data.callback;
         }
         else
         {
            m_btn.getBitmapData("SJ_GodCamp_Activity_none");
            m_btn.clickCallback = null;
         }
      }
   }
}

