package func.newOrbment.wakeUp
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentControl;
   import func.newOrbment.Synth.NewOrbmentSkillInfo;
   import func.orbment.OrbmentModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class NewOrbmentWakeUpHint extends F_window
   {
      
      private var m_currentTargetId:int;
      
      private var m_originalSkill:NewOrbmentSkillInfo;
      
      private var m_upgradeSkill:NewOrbmentSkillInfo;
      
      private var m_btnWakeUp:SimpleButton;
      
      private var m_txtContent:TextField;
      
      private var m_txtNeed:TextField;
      
      private var m_grid:F_absGrid;
      
      private var SkillStoneName:String = "";
      
      private var costStoneName:String = "";
      
      private var needStone:int;
      
      private var haveStone:int;
      
      private var m_awakeSkillId:int;
      
      public function NewOrbmentWakeUpHint()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         moveable = true;
         this.x = 330;
         this.y = 125;
         this.layer = 9;
         m_resourceList = ["OrbmentPanel"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_WakeUpHint_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         m_txtContent = m_mainView["fla_txtContent"];
         m_txtNeed = m_mainView["fla_txtNeed"];
         m_grid = new F_absGrid(0,m_mainView["fla_gridStone"]);
         m_btnWakeUp = m_mainView["fla_btnWakeUp"] as SimpleButton;
         m_btnWakeUp.addEventListener("click",onClick);
         m_originalSkill = new NewOrbmentSkillInfo(m_mainView["fla_mcOriginalSkill"] as MovieClip);
         m_upgradeSkill = new NewOrbmentSkillInfo(m_mainView["fla_mcUpgradeSkill"] as MovieClip);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(haveStone >= needStone)
         {
            _loc3_ = "确认消耗<font color=\'#FF0000\'>" + needStone + "</font>个<font color=\'#FF0000\'>" + costStoneName + "</font>对该武魂进行星魂觉醒【<font color=\'#FF0000\'>" + SkillStoneName + "</font>】吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",2,confirmClickCancel);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText(costStoneName + "数量不足");
         }
      }
      
      private function confirmClickCancel() : void
      {
         NewOrbmentControl.getInstance().requestAwake(m_awakeSkillId);
      }
      
      public function setTargetId(param1:int) : void
      {
         this.m_currentTargetId = param1;
         this.refresh();
      }
      
      public function refresh() : void
      {
         var _loc2_:SkillData = null;
         _loc2_ = null;
         if(!isPopUp || !m_loadCompleted)
         {
            return;
         }
         var _loc3_:PropBaseData = NewOrbmentControl.getInstance().getAwakeCostById(m_currentTargetId - 1);
         m_grid.addOrUpdateIconByPropId(int(_loc3_.avatarResId));
         var _loc1_:PropBaseData = GameData.g_propList.getProp(int(_loc3_.avatarResId));
         _loc1_.curHeapNum = OrbmentModule.getInstance().getItemNum(int(_loc3_.avatarResId));
         costStoneName = _loc3_.name;
         needStone = int(_loc3_.curHeapNum);
         haveStone = _loc1_.curHeapNum;
         m_txtContent.htmlText = "1.消耗<font color=\'#FF0000\'>" + needStone + "</font>个<font color=\'#FF0000\'>" + costStoneName + "</font>进行武魂星魂觉醒" + "\n2.星魂觉醒刻印在该武魂中，与星盘上的  星魂技能无关" + "\n3.星魂技能达到最高等级才拥有觉醒效果";
         if(haveStone >= needStone)
         {
            m_txtNeed.htmlText = "<font color=\'#33CC00\'>" + haveStone + "</font>/" + needStone;
         }
         else
         {
            m_txtNeed.htmlText = "<font color=\'#FF0000\'>" + haveStone + "</font>/" + needStone;
         }
         m_awakeSkillId = NewOrbmentControl.getInstance().getAwakeSkillIdById(m_currentTargetId - 1);
         m_originalSkill.resetData(m_currentTargetId - 1);
         if(m_currentTargetId == 25300205 || m_currentTargetId == 25600204)
         {
            _loc2_ = GameData.g_skillAll.getSkill(m_currentTargetId + 1);
            m_upgradeSkill.resetData(m_currentTargetId + 1);
         }
         else
         {
            _loc2_ = GameData.g_skillAll.getSkill(m_currentTargetId);
            m_upgradeSkill.resetData(m_currentTargetId);
         }
         SkillStoneName = _loc2_.name;
      }
   }
}

