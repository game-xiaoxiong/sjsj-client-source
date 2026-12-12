package debuge
{
   import cfg.GlobalResource;
   import debuge.DebugView.DebugSkillEditor;
   import debuge.DebugView.DebugSuitEditor;
   import debuge.DebugView.DebugViewBase;
   import debuge.DebugView.DebugViewMask;
   import debuge.DebugView.DebugViewScript;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import ui.base.XyTabBar;
   import ui.base.XyTitleWindow;
   import wx.events.ItemClickEvent;
   
   public class DebugPosition extends XyTitleWindow
   {
      
      private var m_tabBar:XyTabBar;
      
      private var m_viewArr:Array;
      
      private var m_baseView:DebugViewBase;
      
      private var m_monsterView:DebugViewMask;
      
      private var m_scriptView:DebugViewScript;
      
      private var m_skillView:DebugSkillEditor;
      
      private var m_suitView:DebugSuitEditor;
      
      public function DebugPosition()
      {
         super();
         m_viewArr = [];
         m_viewArr.push(null);
         initForm();
         x = 1000 - width;
         y = 200;
      }
      
      private function initForm() : void
      {
         showCloseButton = false;
         title = "";
         var _loc1_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         if(_loc1_)
         {
            _loc1_.y = 20;
            _loc1_.width = 200;
            _loc1_.height = 200;
            addChild(_loc1_);
         }
         m_tabBar = new XyTabBar();
         m_tabBar.overTab = true;
         m_tabBar.overWidth = 5;
         m_tabBar.textColor = 16777215;
         m_tabBar.dataProvider = ["基本","其他","脚本","技能","时装"];
         m_tabBar.addEventListener("itemClick",onTabBarClick);
         m_tabBar.move(0,0);
         addChild(m_tabBar);
         m_baseView = new DebugViewBase();
         m_baseView.y = 20;
         m_baseView.visible = false;
         addChild(m_baseView);
         m_monsterView = new DebugViewMask();
         m_monsterView.y = 20;
         m_monsterView.visible = false;
         addChild(m_monsterView);
         m_scriptView = new DebugViewScript();
         m_scriptView.y = 20;
         m_scriptView.visible = false;
         addChild(m_scriptView);
         m_skillView = new DebugSkillEditor();
         m_scriptView.y = 20;
         m_skillView.visible = false;
         addChild(m_skillView);
         m_suitView = new DebugSuitEditor();
         m_scriptView.y = 20;
         m_suitView.visible = false;
         addChild(m_suitView);
         m_viewArr.push(m_baseView);
         m_viewArr.push(m_monsterView);
         m_viewArr.push(m_scriptView);
         m_viewArr.push(m_skillView);
         m_viewArr.push(m_suitView);
         m_tabBar.selectedIndex = 1;
         this.addEventListener("keyDown",stopKeyDown);
      }
      
      private function stopKeyDown(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function showViewByIndex(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ < m_viewArr.length)
         {
            if(_loc2_ != param1)
            {
               m_viewArr[_loc2_].visible = false;
            }
            else
            {
               m_viewArr[_loc2_].visible = true;
               if(_loc2_ == 2)
               {
                  this.m_monsterView.update();
               }
            }
            _loc2_++;
         }
      }
      
      private function onTabBarClick(param1:ItemClickEvent) : void
      {
         showViewByIndex(param1.index);
      }
      
      override protected function measure() : void
      {
         measuredWidth = 200;
         measuredHeight = 220;
      }
      
      override public function windowClose() : void
      {
         m_baseView.close();
         super.windowClose();
      }
      
      override protected function initSkin() : void
      {
         skin = null;
      }
      
      public function updateAIdata(param1:Object) : void
      {
         if(m_skillView == null)
         {
            return;
         }
         m_skillView.updateMonAIData(param1);
      }
   }
}

