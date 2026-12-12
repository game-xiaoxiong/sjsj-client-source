package func.fakeWolong
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.fakeWolong.protocal.FakeWolongSend;
   import func.mission.DataMissionControl;
   import func.mission.MissionData;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.WindowRenameTool;
   
   public class FakeWolongPanel extends CommonWindow
   {
      
      private var m_itemSlotVec:Vector.<F_absGrid>;
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_missionVec:Vector.<FakeWolongMissionItem>;
      
      private var m_btnStart:F_button;
      
      private var m_btnGetReward:F_button;
      
      private var m_hasGot:MovieClip;
      
      private var m_missionMc:MovieClip;
      
      public function FakeWolongPanel(param1:MovieClip = null)
      {
         super();
         isExclusive = true;
         exclusiveType = 1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_itemSlotVec = new Vector.<F_absGrid>();
         m_rewardVec = new Vector.<F_absGrid>();
         m_missionVec = new Vector.<FakeWolongMissionItem>();
         WindowRenameTool.renameToArrOrVec(m_itemSlotVec,m_mainView,"fla_mcItemSlot",1,4,F_absGrid);
         WindowRenameTool.renameToArrOrVec(m_rewardVec,m_mainView["fla_mcMissionItem"],"fla_mcReward",1,3,F_absGrid);
         WindowRenameTool.renameToArrOrVec(m_missionVec,m_mainView["fla_mcMissionItem"],"fla_mcMission",1,5,FakeWolongMissionItem);
         m_missionMc = m_mainView["fla_mcMissionItem"];
         m_btnStart = new F_button(m_mainView["f_btnStart"] as SimpleButton);
         m_btnGetReward = new F_button(m_missionMc["fla_btnGetReward"] as SimpleButton);
         m_hasGot = m_mainView["fla_mcHasGot"];
         m_btnStart.addEventListener("click",onOpenToPass);
         m_btnGetReward.addEventListener("click",onGetReward);
         this.init();
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         FakeWolongSend.requestGetReward();
      }
      
      private function onOpenToPass(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(211502,2);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         this.moveable = false;
         resourceName = "FakeWolong";
         mainViewClass = "FakeWolong_Mainview";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
      
      private function init() : void
      {
         var _loc4_:PropBaseData = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         _loc1_ = 0;
         while(_loc1_ < m_itemSlotVec.length)
         {
            _loc2_ = int(FakeWolongCfg.PASS_REWARD[_loc1_]);
            _loc4_ = GameData.g_propList.getProp(_loc2_);
            m_itemSlotVec[_loc1_].addOrUpdateIcon(_loc4_);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < m_rewardVec.length)
         {
            _loc3_ = FakeWolongCfg.REWARD_ARR[_loc1_];
            _loc4_ = GameData.g_propList.getProp(_loc3_[0]);
            if(_loc4_)
            {
               _loc4_.curHeapNum = _loc3_[1];
            }
            m_rewardVec[_loc1_].addOrUpdateIcon(_loc4_);
            _loc1_++;
         }
      }
      
      private function update() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:MissionData = null;
         var _loc5_:int = 0;
         var _loc2_:Boolean = true;
         _loc3_ = 0;
         while(_loc3_ < m_missionVec.length)
         {
            _loc4_ = int(FakeWolongCfg.TASK_ARR[_loc3_]);
            _loc1_ = DataMissionControl.getInstance().getMissionData(_loc4_);
            _loc5_ = this.m_missionVec[_loc3_].update(_loc1_);
            if(_loc5_ != 4)
            {
               _loc2_ = false;
            }
            _loc3_++;
         }
         if(FakeWolongModule.getInstance().getData().hasGetReward)
         {
            m_missionMc.visible = false;
            m_hasGot.visible = true;
         }
         else
         {
            m_missionMc.visible = true;
            if(!_loc2_)
            {
               this.m_btnGetReward.enabled = false;
            }
            else
            {
               this.m_btnGetReward.enabled = true;
            }
            m_hasGot.visible = false;
         }
      }
   }
}

