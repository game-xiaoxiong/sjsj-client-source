package newFunc.dessertIsland
{
   import cookie.CacheData;
   import data.Adventure.AdventureModel;
   import flash.events.MouseEvent;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import func.sportGameThird.protocal.SportSend;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class DessertIslandPanel extends CommonWindow
   {
      
      private static var STORY_ID:Array = [300551,300561,300561,300581,300591,300601,300611,300621,300631,300641,300651,300661,300671,300681];
      
      private var rewardList:Vector.<F_button>;
      
      private var conchList:Vector.<F_button>;
      
      private var m_txtDeclare:F_label;
      
      private var m_conchPosition:int = 0;
      
      public function DessertIslandPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         super.abs_initChildrenName();
         rewardList = new Vector.<F_button>();
         m_txtDeclare = new F_label(m_mainView["fla_txtDeclare"]);
         m_txtDeclare.visible = false;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            rewardList.push(new F_button(m_mainView["fla_btn" + (_loc2_ + 1)]));
            rewardList[_loc2_].addEventListener("click",onItem);
            _loc2_++;
         }
         conchList = new Vector.<F_button>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            conchList.push(new F_button(m_mainView["fla_conch" + (_loc2_ + 1)]));
            conchList[_loc2_].addEventListener("click",onItem1);
            conchList[_loc2_].visible = false;
            _loc2_++;
         }
         var _loc1_:int = Math.ceil(Math.random() * 5) - 1;
         m_conchPosition = _loc1_;
      }
      
      private function onItem(param1:MouseEvent) : void
      {
         var _loc2_:int = rewardList.indexOf(F_button(param1.currentTarget));
         var _loc3_:int = int(AdventureModel.getInstance().getEvaluateById(160451));
         switch(_loc2_)
         {
            case 0:
               DessertIslandControl.getInstance().openMiaoPanel();
               break;
            case 2:
               SportSend.request_chest_pass_enter();
               break;
            default:
               switch(_loc2_ - 1)
               {
                  case 0:
                     FishingInSongJiangControll.instance.openTimeFactory();
                     DessertIslandControl.getInstance().closePanel();
                     break;
                  case 2:
                     AdventureMapContorl.getInstance().openToPass(180302);
                     hide();
                     break;
                  case 3:
                     FishingInSongJiangControll.instance.showFishingPanel();
               }
         }
      }
      
      private function onItem1(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onEvent:* = function():void
         {
            FishingInSongJiangControll.instance.requestgetConchReward();
         };
         var _jq:int = FishingInSongJiangControll.instance.m_todayStory;
         if(_jq)
         {
            NewStoryModule.getInstance().startStory(STORY_ID[int(Math.random() * 10)],onEvent);
         }
         else
         {
            NewStoryModule.getInstance().startStory(300701,onEvent);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DessertIsland";
         mainViewClass = "DessertIslandPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function removeRandomReward() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            conchList[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      public function isShow() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            rewardList[_loc1_].enabled = true;
            _loc1_++;
         }
         m_txtDeclare.visible = false;
      }
      
      private function update() : void
      {
         var _loc2_:int = 0;
         if(CacheData.getInstance().getCache("NEWSTORY") != 2)
         {
            NewStoryModule.getInstance().startStory(300541);
            CacheData.getInstance().setCache("NEWSTORY",2);
         }
         var _loc1_:int = FishingInSongJiangControll.instance.m_getHuangYueYing;
         if(_loc1_ != 1)
         {
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               rewardList[_loc2_].enabled = false;
               m_txtDeclare.visible = true;
               _loc2_++;
            }
            rewardList[0].enabled = true;
            rewardList[2].enabled = true;
            rewardList[3].enabled = true;
            rewardList[4].enabled = true;
         }
         var _loc3_:int = FishingInSongJiangControll.instance.m_storyReward;
         conchList[m_conchPosition].visible = _loc3_ != 1;
      }
   }
}

