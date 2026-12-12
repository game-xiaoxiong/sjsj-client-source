package func.hell.hellDoor.ui
{
   import data.GameData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hell.hellDoor.HellDoorControl;
   import func.hell.hellDoor.data.HellDoorData;
   import func.mission.MissionModule;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   
   public class HellDoorNormalPanel extends CommonWindow
   {
      
      private var m_txtMissionName:TextField;
      
      private var m_txtDesc:TextField;
      
      private var m_txtCondition:TextField;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnGo:SimpleButton;
      
      private var m_funcData:HellDoorData;
      
      private var m_txtProgress:TextField;
      
      public function HellDoorNormalPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_funcData = HellDoorControl.getInstance().funcData;
         m_gridVec = new Vector.<F_absGrid>();
         m_txtMissionName = m_mainView["fla_txtName"];
         m_txtDesc = m_mainView["fla_txtDesc"];
         m_txtCondition = m_mainView["fla_txtCondition"];
         m_txtProgress = m_mainView["fla_txtProgress"];
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_btnGo = m_mainView["fla_btnGoNow"];
         m_btnGo.addEventListener("click",onMouseClick);
         initPanelData();
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().autoDestroyText(m_funcData.curConfigDataItem.missionName);
         switch(m_funcData.curHellDoorTaskId - 1)
         {
            case 0:
               MissionModule.getInstance().missionJumpModule(m_funcData.currentSubTask);
               break;
            case 1:
               MissionModule.getInstance().missionJumpModule(m_funcData.currentSubTask);
               break;
            case 2:
               this.hide();
               HellDoorControl.getInstance().openSwordPanel();
               break;
            case 3:
               this.hide();
               HellDoorControl.getInstance().openMonsterPanel();
               break;
            case 4:
               MissionModule.getInstance().missionJumpModule(m_funcData.currentSubTask);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellDoor";
         mainViewClass = "HellDoor_MainView_Mc";
      }
      
      private function initPanelData() : void
      {
         m_txtCondition.text = "未定义";
         m_txtDesc.text = "未定义";
         m_txtMissionName.text = "未定义";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<PropBaseData> = undefined;
         var _loc4_:PropBaseData = null;
         var _loc6_:String = null;
         var _loc3_:int = 0;
         var _loc5_:PassData = null;
         super.updateWhenMainDataChange();
         m_txtCondition.text = m_funcData.currentSubTask.describe;
         m_txtDesc.text = m_funcData.currentSubTask.name;
         m_txtMissionName.text = m_funcData.curConfigDataItem.missionName;
         _loc2_ = 0;
         while(_loc2_ < m_gridVec.length)
         {
            _loc1_ = m_funcData.curConfigDataItem.rewardItem.rawList;
            if(_loc2_ < _loc1_.length)
            {
               _loc4_ = m_funcData.curConfigDataItem.rewardItem.rawList[_loc2_];
               m_gridVec[_loc2_].addOrUpdateIcon(_loc4_);
            }
            _loc2_++;
         }
         switch(m_funcData.curHellDoorTaskId - 1)
         {
            case 0:
               m_txtProgress.text = "";
               break;
            case 1:
               _loc6_ = "";
               _loc3_ = 0;
               while(_loc3_ < m_funcData.pass_ed.length)
               {
                  _loc5_ = GameData.g_passKeyBox.getValue(m_funcData.pass_ed[_loc3_]);
                  _loc6_ += " " + _loc5_.name;
                  _loc3_++;
               }
               m_txtProgress.text = m_funcData.pass_ed.length + "/1" + _loc6_;
               break;
            case 2:
               m_txtProgress.text = "当前修复进度" + m_funcData.swordStep;
               break;
            case 3:
               m_txtProgress.text = "";
               break;
            case 4:
               m_txtProgress.text = "";
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

