package func.latestActivity
{
   import cfg.Global;
   import control.JumpToModuleControl;
   import control.conquer.ConquerControl;
   import control.practiceTower.PracticeTowerControl;
   import data.AbsIconData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.hotactivity.HotActivityController;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   import wx.events.ItemClickEvent;
   
   public class LatestActivityPanel extends F_window
   {
      
      private static const ActivityNumber:int = 8;
      
      private static const ICON_NUM:int = 8;
      
      private var m_switchTabs:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnGoNow:F_button;
      
      private var m_reward:Array;
      
      private var m_rewardIcon:Vector.<F_absGrid>;
      
      public function LatestActivityPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["LatestActivity"];
         initData();
      }
      
      private function initData() : void
      {
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propLatestActivity");
         m_reward = [];
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc1_ = _loc4_["Reward"].split(",");
               _loc5_ = int(_loc1_.length);
               _loc3_ = 0;
               while(_loc3_ < _loc5_)
               {
                  _loc1_[_loc3_] = int(_loc1_[_loc3_]);
                  _loc3_++;
               }
               m_reward[_loc4_["ActivityId"]] = _loc1_;
            }
         }
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:F_button = null;
         var _loc3_:int = 0;
         var _loc2_:F_absGrid = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_LatestActivity") as MovieClip;
         m_switchTabs = m_mainView["fla_mcSwitchTabs"] as MovieClip;
         m_switchTabs.gotoAndStop(1);
         m_tabBar = new F_tabBar();
         _loc3_ = 1;
         while(_loc3_ <= 8)
         {
            _loc1_ = new F_button(m_mainView["fla_btnActivity" + _loc3_]);
            m_tabBar.pushButton(_loc1_);
            _loc3_++;
         }
         m_tabBar.addEventListener("itemClick",onSwitchTab);
         m_btnGoNow = new F_button(m_mainView["fla_btnGoNow"]);
         m_btnGoNow.addEventListener("click",onClickGoNow);
         m_rewardIcon = new Vector.<F_absGrid>();
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc2_ = new F_absGrid(_loc3_,m_mainView["fla_mcIcon" + _loc3_]);
            m_rewardIcon.push(_loc2_);
            _loc3_++;
         }
         m_tabBar.selectIndex = 2;
         super.createChildren();
      }
      
      private function onClickGoNow(param1:MouseEvent) : void
      {
         HotActivityController.instance.onClosePanel();
         hide();
         var _loc2_:int = int(m_tabBar.selectIndex);
         switch(_loc2_)
         {
            case 0:
            case 1:
               PracticeTowerControl.getInstance().onOpenSpeed();
               break;
            case 2:
               AdventureMapContorl.getInstance().openPanel();
               break;
            case 3:
               PKKingControl.getInstance().enterPKKingRoom();
               break;
            case 4:
               ConquerControl.getInstance().openChoosePanel();
               break;
            case 5:
               JumpToModuleControl.jumpToWoLongTower();
               break;
            case 6:
               break;
            case 7:
               PracticeTowerControl.getInstance().openPrepareFight();
         }
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         var _loc2_:int = int(param1.index);
         m_switchTabs.gotoAndStop(_loc2_);
         if(_loc2_ == 8)
         {
            m_btnGoNow.visible = false;
         }
         else
         {
            m_btnGoNow.visible = true;
         }
         updateReward(_loc2_);
      }
      
      private function updateReward(param1:int) : void
      {
         var _loc2_:AbsIconData = null;
         var _loc3_:int = 0;
         var _loc4_:int = int(m_reward[param1].length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = GameData.g_propList.getProp(m_reward[param1][_loc3_]);
            if(m_rewardIcon.length > _loc3_ && m_rewardIcon[_loc3_])
            {
               m_rewardIcon[_loc3_].addOrUpdateIcon(_loc2_);
            }
            else
            {
               PromptControl.getInstance().debugText("玩法奖励配置的个数太多了");
            }
            _loc3_++;
         }
         _loc3_ = _loc4_;
         while(_loc3_ < 8)
         {
            m_rewardIcon[_loc3_].removeIcon();
            _loc3_++;
         }
      }
   }
}

