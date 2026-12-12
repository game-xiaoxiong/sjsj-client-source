package func.passTitle
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class PassTitleGroupView
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAttrVec:Vector.<F_label>;
      
      private var m_txtCombatFinal:F_label;
      
      private var m_txtCombatAdd:F_label;
      
      private var m_type:int;
      
      private var m_viewTab:F_tabBar;
      
      public function PassTitleGroupView(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_type = param2;
         initPanel();
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      protected function initPanel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SimpleButton = null;
         m_viewTab = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = m_content["fla_btnGroup" + _loc1_] as SimpleButton;
            m_viewTab.pushSimpleBtn(_loc2_);
            _loc1_++;
         }
         m_viewTab.selectIndex = 1;
         m_viewTab.addEventListener("itemClick",onTabSwitch);
      }
      
      private function onTabSwitch(param1:ItemClickEvent) : void
      {
         m_content.visible = false;
         PassTitleControl.getInstance().closeTage(m_type);
         PassTitleControl.getInstance().setGroupIndex(m_type,param1.index);
         PassTitleControl.getInstance().updatePanel();
      }
      
      public function refresh() : void
      {
      }
   }
}

