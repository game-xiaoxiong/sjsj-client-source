package func.awake
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import func.awake.newItem.AwakeContent5;
   import func.awake.newItem.AwakeContent6;
   import func.awake.newItem.AwakeContent7;
   import func.driveYearBeast.DriveYearBeastExchangePanel;
   import net.protocol.awake.AwakeSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import wx.events.ItemClickEvent;
   
   public class AwakePanel extends CommonWindow
   {
      
      private var m_btns:F_tabBar;
      
      private var m_vecItems:Array;
      
      public function AwakePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initPanel();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         this.moveable = false;
         resourceName = "LunarProbeProject";
         mainViewClass = "LunarProbeProjectPanel";
      }
      
      override public function show() : void
      {
         super.show();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_btns.selectIndex = 1;
         if(m_btns.selectIndex == 2)
         {
            m_vecItems[1].onClosePanle(true);
            AwakeSend.requestawakeSunRuSecondData();
         }
         onUpdate();
         var _loc1_:Boolean = AwakeData.instance.isOpenSec();
         if(_loc1_)
         {
            m_btns.selectIndex = 2;
         }
         if(AwakeData.instance.iStateSecondReward == 1)
         {
            m_btns.selectIndex = 3;
         }
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         if(m_btns.selectIndex == 2)
         {
            m_vecItems[1].onClosePanle(false);
         }
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_vecItems = [];
         m_vecItems.push(new AwakeContent5(m_mainView["fla_mcConten1"]));
         m_vecItems.push(new AwakeContent6(m_mainView["fla_mcConten2"]));
         m_vecItems.push(new AwakeContent7(m_mainView["fla_mcConten3"]));
         m_vecItems.push(new DriveYearBeastExchangePanel(m_mainView["fla_mcConten4"]));
         m_btns = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_btns.pushButton(new F_button(m_mainView["fla_btnTag" + _loc1_] as SimpleButton));
            _loc1_++;
         }
         m_btns.addEventListener("itemClick",onItemClick);
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.index);
         var _loc2_:int = int(m_vecItems.length);
         _loc4_ = 0;
         while(_loc4_ < _loc2_ - 1)
         {
            m_vecItems[_loc4_].setVisible(false);
            _loc4_++;
         }
         m_vecItems[_loc3_ - 1].setVisible(true);
         m_vecItems[_loc3_ - 1].updateView();
      }
      
      public function onUpdate() : void
      {
         var _loc2_:int = 0;
         if(m_mainView == null)
         {
            return;
         }
         updateBtns();
         var _loc1_:int = int(m_vecItems.length);
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            m_vecItems[_loc2_].updateView();
            _loc2_++;
         }
      }
      
      private function updateBtns() : void
      {
         var _loc1_:Boolean = AwakeData.instance.isOpenSec();
         if(_loc1_)
         {
            m_btns.setButtonEnable(2,true);
         }
         else
         {
            m_btns.setButtonEnable(2,false);
         }
         if(AwakeData.instance.iStateSecondReward == 1)
         {
            m_btns.setButtonEnable(3,true);
         }
         else
         {
            m_btns.setButtonEnable(3,false);
         }
      }
      
      public function changeTag(param1:int) : void
      {
         if(m_btns == null)
         {
            return;
         }
         m_btns.selectIndex = param1;
      }
   }
}

