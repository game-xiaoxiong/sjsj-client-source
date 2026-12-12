package func.childrensday.river
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.childrensday.ChildrensDayData;
   import func.childrensday.ChildrensDayModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class GetRewardPanel extends F_window
   {
      
      public static const CHOICE_COUNT:int = 4;
      
      private var m_textDescribe:F_label;
      
      private var m_mcReward:F_absGrid;
      
      private var m_btnGetReward:F_button;
      
      private var m_index:int;
      
      public function GetRewardPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["ChildrensDayPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         this.x = 355;
         this.y = 144;
         if(!m_loadCompleted)
         {
            return;
         }
         refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GetReward_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         m_textDescribe = new F_label(m_mainView["fla_textDescribe"] as TextField);
         m_mcReward = new F_absGrid(0,m_mainView["fla_mcReward1"] as MovieClip);
         m_btnGetReward = new F_button(m_mainView["fla_btnGetReward"] as SimpleButton);
         m_btnGetReward.addEventListener("click",onGetReward);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         this.windowClose();
         ChildrensDayModule.getInstance().requestGetReward(this.m_index);
      }
      
      public function setIndex(param1:int) : void
      {
         this.m_index = param1;
      }
      
      public function refresh() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc1_:RiverItemData = ChildrensDayData.riverArr[this.m_index];
         if(_loc1_)
         {
            this.m_textDescribe.text = _loc1_.rewardInfo.describe;
            _loc2_ = GameData.g_propList.getProp(_loc1_.rewardInfo.rewardId);
            if(_loc2_)
            {
               _loc2_.curHeapNum = _loc1_.rewardInfo.rewardCount;
               if(_loc2_.ItemKind2 == 16)
               {
                  _loc2_.soulBallLv = 1;
                  _loc2_.soulBallQuality = int(_loc1_.rewardInfo.quality * 100);
                  _loc2_.getDefaultSkill();
               }
            }
            this.m_mcReward.addOrUpdateIcon(_loc2_);
         }
      }
   }
}

