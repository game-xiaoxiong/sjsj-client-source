package func.childrenplay
{
   import cfg.Global;
   import control.room.RoomControl;
   import cookie.CacheData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.dragonVally.DragonVallyModule;
   import func.dragonVally.ui.dragonValley.dragonMedal.MedalControl;
   import func.hunterHire.ui.RoleFashionUI;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryEvent;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class ChildrenPlayPanle extends CommonWindow
   {
      
      private var m_roleFashionUI:RoleFashionUI;
      
      private var m_txtNum0:F_label;
      
      private var m_txtNum1:F_label;
      
      private var m_vecButtons:Vector.<F_button>;
      
      private var rewardList:Vector.<F_button>;
      
      private var m_btnGoToChuo:F_button;
      
      private var m_txtTime:Vector.<F_label>;
      
      private var m_mcMovie:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      public function ChildrenPlayPanle(param1:MovieClip = null)
      {
         super(param1);
         exclusiveType = 1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc4_:F_absGrid = null;
         var _loc3_:PropBaseData = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         rewardList = new Vector.<F_button>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            rewardList.push(new F_button(m_mainView["fla_btnItem" + _loc2_]));
            rewardList[_loc2_].name = "fla_btn" + _loc2_;
            rewardList[_loc2_].addEventListener("click",onItemClick);
            _loc2_++;
         }
         m_mainView["fla_btnItem1"].filters = F_button.FILTER_GREY_COLOR;
         m_roleFashionUI = new RoleFashionUI(m_mainView["fla_mcHolder"]["fla_mcRoleHolder"]);
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            _loc4_ = new F_absGrid(_loc1_,m_mainView["fla_mcGrid" + _loc1_]);
            _loc3_ = GameData.g_propList.getProp(30255 + _loc1_);
            _loc3_.curHeapNum = 1;
            _loc4_.addOrUpdateIcon(_loc3_);
            _loc1_++;
         }
         m_txtNum0 = new F_label(m_mainView["fla_txtNum0"]);
         m_txtNum0.text = "";
         m_txtNum1 = new F_label(m_mainView["fla_txtNum1"]);
         m_txtNum1.text = "";
         m_txtTime = new Vector.<F_label>();
         m_btnGoToChuo = new F_button(m_mainView["fla_btnGoToChuo"]);
         m_btnGoToChuo.addEventListener("click",onGoToChuoChuo);
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "childrenplaycityUI";
         mainViewClass = "SJ_childrenplaycity_MainUI";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         updateData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateData();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      private function initPanel() : void
      {
      }
      
      public function updateRedPoint(param1:Boolean) : void
      {
         m_mcRedPoint.visible = param1;
      }
      
      public function updateData() : void
      {
         if(m_txtNum0 == null)
         {
            return;
         }
         var _loc1_:Array = DragonVallyModule.getInstance().m_resArr;
         m_txtNum0.text = "x" + MedalControl.getInstance().lotteryNum;
         m_txtNum1.text = "x" + MedalControl.getInstance().beibiNum;
         DragonVallyModule.getInstance().updateManWangPanel();
      }
      
      private function onGoToChuoChuo(param1:MouseEvent) : void
      {
         DragonVallyModule.getInstance().openPanelFromQiyuan(1);
      }
      
      private function onItemClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "fla_btn0":
               RoomControl.getInstance().openAllPkRoomListPanel();
               break;
            case "fla_btn1":
               PromptControl.getInstance().autoDestroyText("该活动已于2024年1月4日结束");
               break;
            case "fla_btn2":
               DragonVallyModule.getInstance().openManWangPanel();
               break;
            case "fla_btn3":
               AdventureMapContorl.getInstance().openToPass(180802);
               break;
            case "fla_btn4":
               AdventureMapContorl.getInstance().openToPass(180812);
         }
      }
      
      private function onShowStory() : void
      {
         m_vecButtons[3].visible = false;
      }
      
      private function onShowLoginMovieEnd() : void
      {
      }
      
      private function onPlayeStory(param1:int) : void
      {
         Global.g_LocalEvents.addEventListener("STORY_OVER",onLoginStoryOver);
         NewStoryModule.getInstance().startStory(param1);
      }
      
      private function onLoginStoryOver(param1:NewStoryEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         Global.g_LocalEvents.removeEventListener("STORY_OVER",onLoginStoryOver);
         switch(_loc2_ - 500041)
         {
            case 0:
               if(CacheData.getInstance().yuanDanActivityStory != 1)
               {
                  CacheData.getInstance().yuanDanActivityStory = 1;
               }
               onShowOld();
         }
      }
      
      private function onShowOld() : void
      {
         if(m_vecButtons.length >= 7)
         {
            m_vecButtons[3].visible = false;
            if(CacheData.getInstance().yuanDanActivityStory != 1)
            {
               m_vecButtons[3].visible = true;
            }
         }
      }
   }
}

