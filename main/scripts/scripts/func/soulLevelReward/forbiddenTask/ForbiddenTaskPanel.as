package func.soulLevelReward.forbiddenTask
{
   import control.JumpToModuleControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.soulLevelReward.SoulLevelRewardModule;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class ForbiddenTaskPanel
   {
      
      private const TASK_NUM:int = 3;
      
      private const REWARD_LIST:Array = [[12031,1],[12061,1]];
      
      private var m_content:MovieClip;
      
      private var m_chosenArr:Array;
      
      private var m_btnGet:F_button;
      
      private var m_mcGot:MovieClip;
      
      private var m_isPopUp:Boolean;
      
      public function ForbiddenTaskPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         var _loc4_:F_absGrid = null;
         var _loc2_:Array = null;
         var _loc3_:PropBaseData = null;
         m_chosenArr = [];
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_chosenArr[_loc1_] = m_content["fla_mcCompleted" + _loc1_] as MovieClip;
            m_chosenArr[_loc1_].visible = false;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < REWARD_LIST.length)
         {
            _loc4_ = new F_absGrid(_loc1_,m_content["fla_mcItem" + (_loc1_ + 1)] as MovieClip);
            _loc2_ = REWARD_LIST[_loc1_];
            _loc3_ = GameData.g_propList.getProp(_loc2_[0]);
            _loc3_.curHeapNum = _loc2_[1];
            _loc4_.addOrUpdateIcon(_loc3_);
            _loc1_++;
         }
         m_btnGet = new F_button(m_content["fla_btnReward"] as SimpleButton);
         m_mcGot = m_content["fla_mcGot"] as MovieClip;
      }
      
      private function goPalace() : void
      {
         SoulLevelRewardModule.getInstance().closePanel();
         JumpToModuleControl.jumpToCatchSoul(10176);
      }
      
      public function updatePanel() : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc1_:int = 0;
         if(!SoulModel.getInstance().soulIsEquiped(10176) && GameData.g_goodsList.getCountByItemId(10176) == 0)
         {
            _loc3_ = "先到猎魂殿猎取一个禁·武魂，再开启水下洛阳城之旅吧！";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3,goPalace);
            _loc2_.yesLabel = "马上就去";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_chosenArr[_loc1_].visible = ForbiddenTaskControl.getInstance().getTaskStatus(_loc1_) == 1;
            _loc1_++;
         }
         switch(ForbiddenTaskControl.getInstance().rewardStatus - 1)
         {
            case 0:
               m_btnGet.enabled = true;
               m_btnGet.visible = true;
               m_mcGot.visible = false;
               break;
            case 1:
               m_btnGet.visible = false;
               m_mcGot.visible = true;
               break;
            default:
               m_btnGet.enabled = false;
               m_btnGet.visible = true;
               m_mcGot.visible = false;
         }
      }
      
      public function set isPopUp(param1:Boolean) : void
      {
         if(m_isPopUp == param1)
         {
            return;
         }
         m_isPopUp = param1;
         if(isPopUp)
         {
            m_btnGet.addEventListener("click",onReward);
            ForbiddenSend.requestData();
         }
         else
         {
            m_btnGet.removeEventListener("click",onReward);
         }
      }
      
      public function get isPopUp() : Boolean
      {
         return m_isPopUp;
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         ForbiddenTaskControl.getInstance().requestGetReward();
      }
   }
}

