package func.kingdom.kingdomAttack
{
   import cfg.constCFG;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.protocal.KingdomAttackSend;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class KingdomAttackReportItem extends CommonSubUI
   {
      
      private var m_mcResult:MovieClip;
      
      private var m_txtReport:TextField;
      
      private var m_btnReward:SimpleButton;
      
      private var m_btnRevenge:SimpleButton;
      
      private var m_txtComment:TextField;
      
      private var m_itemTip:F_itemTip;
      
      public function KingdomAttackReportItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc5_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc2_:KingdomAttackReportData = _loc5_.reportArr[m_cfgIndex - 1];
         if(_loc2_)
         {
            this.visible = true;
            m_mcResult.gotoAndStop(_loc2_.result + 1);
            var _loc3_:String = constCFG.NationName[_loc2_.attackCamp];
            var _loc6_:String = CommonUtils.getChangeTimeFormat(_loc2_.time,3);
            m_txtReport.text = StringUtil.format("{0} {1} 在{2}攻击你的城池。",_loc3_,_loc2_.attackName,_loc6_);
            updateByResult(_loc2_);
            var _loc1_:String = "<p>复仇消耗:</p>";
            var _loc4_:String = KingdomAttackControl.getInstance().getAttackFood() > KingdomDataControl.getInstance().getRealResNumByType(34) ? "#ff0000" : "#ffffff";
            _loc1_ += StringUtil.format("<p>肉块:<font color=\'{0}\'>{1}</font></p>",_loc4_,KingdomAttackControl.getInstance().getAttackFood());
            m_itemTip.tipContent = _loc1_;
            return;
         }
         this.visible = false;
      }
      
      private function updateByResult(param1:KingdomAttackReportData) : void
      {
         m_btnRevenge.visible = false;
         m_btnReward.visible = false;
         switch(KingdomAttackControl.getInstance().getReportStatus(param1) - 1)
         {
            case 0:
               m_btnReward.visible = true;
               m_txtComment.text = StringUtil.format("奖励：{0}铜币",param1.wallLv * 1000);
               break;
            case 1:
               m_txtComment.text = StringUtil.format("已领取奖励");
               break;
            case 2:
               m_btnRevenge.visible = true;
               m_txtComment.text = StringUtil.format("消耗{0}肉块进行复仇",KingdomAttackControl.getInstance().getAttackFood());
               break;
            case 3:
               m_txtComment.text = StringUtil.format("已复仇");
               break;
            case 4:
               m_txtComment.text = StringUtil.format("冤冤相报何时了，无法复仇");
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcResult = m_content["fla_mcResult"];
         m_txtReport = m_content["fla_txtReport"];
         m_btnReward = m_content["fla_btnReward"];
         m_txtComment = m_content["fla_txtComment"];
         m_btnRevenge = m_content["fla_btnRevenge"];
         m_itemTip = new F_itemTip(m_btnRevenge);
         m_btnReward.addEventListener("click",onRewardClick);
         m_btnRevenge.addEventListener("click",onRevengeClick);
      }
      
      private function onRevengeClick(param1:MouseEvent) : void
      {
         var _loc3_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc2_:KingdomAttackReportData = _loc3_.reportArr[m_cfgIndex - 1];
         if(_loc2_.result == 1 && _loc2_.revenged == 0)
         {
            if(KingdomAttackControl.getInstance().getAttackFood() > KingdomDataControl.getInstance().getRealResNumByType(34))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("肉块不足");
            }
            else
            {
               KingdomAttackSend.request_unify_expedition_revenge(_loc3_.reportArr.length - m_cfgIndex + 1);
            }
         }
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         var _loc3_:WallBuildingData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
         var _loc2_:KingdomAttackReportData = _loc3_.reportArr[m_cfgIndex - 1];
         if(_loc2_.result == 0 && _loc2_.rewarded == 0)
         {
            KingdomAttackSend.request_unify_expedition_get_defense_reward(_loc3_.reportArr.length - m_cfgIndex + 1);
         }
      }
   }
}

