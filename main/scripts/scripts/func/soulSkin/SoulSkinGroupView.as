package func.soulSkin
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import wx.events.ItemClickEvent;
   
   public class SoulSkinGroupView
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAttrVec:Vector.<F_label>;
      
      private var m_txtCombatFinal:F_label;
      
      private var m_txtCombatAdd:F_label;
      
      private var m_viewTab:F_tabBar;
      
      public function SoulSkinGroupView(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      protected function initPanel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SimpleButton = null;
         m_viewTab = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = m_content["fla_btnGroup" + _loc1_] as SimpleButton;
            switch(SoulSkinControl.getInstance().getMallIndex() - 1)
            {
               case 0:
                  if(SoulSkinModule.getInstance().skinList(_loc1_).length == 0)
                  {
                     _loc2_.filters = ColorTool.FILTER_GREY_COLOR;
                     _loc2_.mouseEnabled = false;
                  }
                  else
                  {
                     _loc2_.filters = [];
                     _loc2_.mouseEnabled = true;
                  }
                  break;
               case 2:
                  if(SoulSkinModule.getInstance().actList(_loc1_).length == 0)
                  {
                     _loc2_.filters = ColorTool.FILTER_GREY_COLOR;
                     _loc2_.mouseEnabled = false;
                  }
                  else
                  {
                     _loc2_.filters = [];
                     _loc2_.mouseEnabled = true;
                  }
            }
            m_viewTab.pushSimpleBtn(_loc2_);
            _loc1_++;
         }
         m_viewTab.selectIndex = 1;
         m_viewTab.addEventListener("itemClick",onTabSwitch);
      }
      
      public function resetPanel() : void
      {
         initPanel();
      }
      
      private function onTabSwitch(param1:ItemClickEvent) : void
      {
         trace(param1.index);
         if(SoulSkinControl.getInstance().getGroupIndex() == param1.index - 1)
         {
            return;
         }
         SoulSkinControl.getInstance().setGroupSelectIndex(1);
         SoulSkinControl.getInstance().changeGroupSkin(param1.index - 1);
         m_content.visible = false;
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function refresh() : void
      {
         m_viewTab.selectIndex = SoulSkinControl.getInstance().getGroupIndex() + 1;
      }
   }
}

