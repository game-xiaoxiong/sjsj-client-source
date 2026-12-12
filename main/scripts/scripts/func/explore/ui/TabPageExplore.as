package func.explore.ui
{
   import control.TimeManage;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import func.explore.ExploreModule;
   import func.explore.data.ExploreData;
   import func.explore.data.TaskItemData;
   import func.kingdom.data.KingdomDataControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.window.WindowPage;
   import utils.CommonUtils;
   
   public class TabPageExplore extends WindowPage
   {
      
      private var m_txtAdvise:TextField;
      
      private var m_btnChangeAdvise:SimpleButton;
      
      private var m_txtFreezeTime:TextField;
      
      private var m_txtResNum:TextField;
      
      private var m_btnGo:F_button;
      
      private var m_btnGPRight:SimpleButton;
      
      private var m_txtTips:TextField;
      
      private var m_mcTaskUIVec:Vector.<TaskItemUI> = new Vector.<TaskItemUI>();
      
      private var m_avatarUI:AvatarUI;
      
      private var m_txtMeatTips:TextField;
      
      private var m_hasRequestData:Boolean;
      
      public function TabPageExplore(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         super.initName();
         m_txtAdvise = m_content["fla_txtAdvise"];
         var _loc1_:TextFormat = m_txtAdvise.defaultTextFormat;
         _loc1_.bold = true;
         m_txtAdvise.defaultTextFormat = _loc1_;
         addMeatTips();
         m_btnChangeAdvise = m_content["fla_btnChangeAdvise"];
         m_txtFreezeTime = m_content["fla_txtFreezeTime"];
         m_txtResNum = m_content["fla_txtResNum"];
         m_btnGo = new F_button(m_content["fla_btnGo"]);
         m_txtTips = m_content["fla_txtTips"];
         m_btnGPRight = m_content["fla_btnGPRight"];
         m_avatarUI = new AvatarUI(m_content["fla_mcSoulSlot"]);
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            m_mcTaskUIVec.push(new TaskItemUI(m_content["fla_mcTaskItem" + (_loc2_ + 1)]));
            _loc2_++;
         }
      }
      
      private function addMeatTips() : void
      {
         m_txtMeatTips = new TextField();
         var _loc1_:TextFormat = new TextFormat();
         m_txtMeatTips.name = "toom";
         m_txtMeatTips.autoSize = "left";
         m_txtMeatTips.text = "【探查消耗肉块数量每天重置】";
         m_txtMeatTips.multiline = false;
         m_txtMeatTips.wordWrap = false;
         _loc1_.font = "宋体";
         _loc1_.size = 14;
         _loc1_.color = 16777215;
         m_txtMeatTips.setTextFormat(_loc1_);
         m_txtMeatTips.x = 538;
         m_txtMeatTips.y = 12;
         m_txtMeatTips.mouseEnabled = false;
         m_content.addChild(m_txtMeatTips);
      }
      
      override public function addInit() : void
      {
         updateWhenShow();
         updateWhenProtocal();
         TimeManage.getInstance().add(1000,updateTickCount);
         m_btnChangeAdvise.addEventListener("click",onChangeAdvise);
         m_btnGo.addEventListener("click",onGoToExplore);
         m_btnGPRight.addEventListener("click",onAccelerate);
      }
      
      protected function onAccelerate(param1:MouseEvent) : void
      {
         if(checkCanAccelerate())
         {
            ExploreModule.getInstance().requestAccelerate();
            PromptControl.getInstance().autoDestroyText("GP免冷却时间");
         }
         else
         {
            GPControl.getInstance().openQuickPayPanel();
         }
      }
      
      private function checkCanAccelerate() : Boolean
      {
         if(GameData.me.IAmGP)
         {
            return true;
         }
         return false;
      }
      
      protected function onGoToExplore(param1:Event) : void
      {
         if(checkCanExplore())
         {
            ExploreModule.getInstance().requestGoToExplore(m_avatarUI.soulId);
            m_avatarUI.clearAvatar();
         }
         else if(!checkAvatarEnable())
         {
            m_avatarUI.chooseSoul();
         }
         else if(!checkPackEnable())
         {
            PromptControl.getInstance().autoDestroyText("背包已满，清理背包再去探查吧");
         }
      }
      
      private function checkPackEnable() : Boolean
      {
         return CommonUtils.checkBagEnoughWithNum(1,0);
      }
      
      private function checkCanExplore() : Boolean
      {
         return checkResEnable() && checkTimeEnable() && checkAvatarEnable() && checkPackEnable();
      }
      
      private function checkAvatarEnable() : Boolean
      {
         return m_avatarUI.soulId != 0;
      }
      
      private function checkTimeEnable() : Boolean
      {
         if(ExploreData.getInstance().leaveTime == 0)
         {
            return true;
         }
         return false;
      }
      
      private function checkResEnable() : Boolean
      {
         if(ExploreData.getInstance().consumeResNum <= KingdomDataControl.getInstance().getResNumByType(34))
         {
            return true;
         }
         return false;
      }
      
      protected function onChangeAdvise(param1:MouseEvent) : void
      {
         var _loc3_:String = "更换建议需要花费500铜币，你确定更换吗？";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"提示",4,sendChangeAdvise);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function sendChangeAdvise() : void
      {
         ExploreModule.getInstance().requestNewAdvise();
      }
      
      public function updateWhenProtocal() : void
      {
         updateTaskItemVec();
         updateAdvise();
         m_txtResNum.text = ExploreData.getInstance().consumeStr;
      }
      
      public function updateWhenShow() : void
      {
         if(!m_hasRequestData)
         {
            m_hasRequestData = true;
         }
      }
      
      public function updateTaskItemVec() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TaskItemData = null;
         var _loc3_:Vector.<TaskItemData> = ExploreData.getInstance().taskItemDataVec;
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ = new TaskItemData(_loc3_[_loc2_].taskId);
            _loc1_.status = _loc3_[_loc2_].status;
            m_mcTaskUIVec[_loc2_].taskItemData = _loc1_;
            _loc2_++;
         }
      }
      
      public function updateTickCount() : void
      {
         m_txtFreezeTime.text = ExploreData.getInstance().leaveTimeStr;
         if(!checkTimeEnable())
         {
            m_txtTips.text = "时辰未到";
            m_btnGo.enabled = false;
         }
         else if(!checkResEnable())
         {
            m_txtTips.text = "肉块不足";
            m_btnGo.enabled = false;
         }
         else if(!checkAvatarEnable())
         {
            m_txtTips.text = "请根据建议点击头像框选择武魂";
            m_btnGo.enabled = false;
         }
         else
         {
            m_txtTips.text = "";
            m_btnGo.enabled = true;
         }
      }
      
      public function updateAdvise() : void
      {
         m_txtAdvise.text = ExploreData.getInstance().currentAdviseStr;
      }
      
      override public function removeInit() : void
      {
         TimeManage.getInstance().remove(updateTickCount);
         m_btnChangeAdvise.removeEventListener("click",onChangeAdvise);
         m_btnGo.removeEventListener("click",onGoToExplore);
         m_btnGPRight.removeEventListener("click",onAccelerate);
         m_avatarUI.clearAvatar();
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         updateWhenProtocal();
      }
   }
}

