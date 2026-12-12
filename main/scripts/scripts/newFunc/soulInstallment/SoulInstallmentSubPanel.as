package newFunc.soulInstallment
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.LogOnData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import utils.DateManage;
   
   public class SoulInstallmentSubPanel extends CommonWindow
   {
      
      private var m_mcQuality:MovieClip;
      
      private var m_txtSoulName:TextField;
      
      private var m_txtData1:TextField;
      
      private var m_txtData2:TextField;
      
      private var m_txtMonth:TextField;
      
      private var m_txtDate:TextField;
      
      private var m_txtRemain:TextField;
      
      private var m_mcTxt:MovieClip;
      
      private var m_prop:PropBaseData;
      
      private var m_btnRenewal:SimpleButton;
      
      private var m_btnRenewal1:SimpleButton;
      
      private var m_btnUpQuality:SimpleButton;
      
      private var m_btnList:MovieClip;
      
      private var m_mc1:MovieClip;
      
      private var m_btnListX:int = 0;
      
      public function SoulInstallmentSubPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mc1 = m_mainView["fla_mc1"];
         m_mc1.stop();
         m_mcQuality = m_mainView["fla_mcQuality"];
         m_mcQuality.stop();
         m_txtSoulName = m_mainView["fla_txtSoulName"];
         m_txtData1 = m_mainView["fla_txt1"];
         m_txtData2 = m_mainView["fla_txt2"];
         m_txtMonth = m_mainView["fla_txt3"];
         m_txtRemain = m_mainView["fla_txt4"];
         m_txtDate = m_mainView["fla_txt5"];
         m_mcTxt = m_mainView["fla_mcTxt"];
         m_mcTxt.stop();
         m_btnList = m_mainView["fla_mcBtnList"];
         m_btnListX = m_btnList.x;
         m_btnRenewal = m_btnList["fla_btnRenewal"];
         m_btnRenewal.addEventListener("click",onRenewal);
         m_btnRenewal.visible = false;
         m_btnRenewal1 = m_btnList["fla_btnRenewal1"];
         m_btnRenewal1.addEventListener("click",onRenewal);
         m_btnRenewal1.visible = false;
         m_btnUpQuality = m_btnList["fla_btnUpQuality"];
         m_btnUpQuality.addEventListener("click",onUpQuality);
         m_btnUpQuality.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulInstallment";
         mainViewClass = "SoulInstallmentSubPanel";
      }
      
      private function onRenewal(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         var onOk:* = function():void
         {
            SoulInstallmentSend.requestSoulStagePayRenewal(m_prop.index);
         };
         var _str:String = "是否花费" + m_prop.stagePayCost + "元宝提前购买1个月？";
         var _prompt:PromptMsgCanCallBack = new PromptMsgCanCallBack(_str,"提示",2,onOk);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      private function onUpQuality(param1:MouseEvent) : void
      {
         var _cost:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var onOk:* = function():void
         {
            SoulInstallmentSend.requestSoulUpQuality(m_data["Id"]);
         };
         var m_data:Object = SoulInstallmentControl.getInstance().getCFGById(m_prop.stagePayId);
         if(!m_data)
         {
            return;
         }
         if(m_prop.stagePayTotalMonth == 12)
         {
            _cost = m_prop.stagePayMonth * (int(m_data["OnceCost22"]) - int(m_data["OnceCost12"]));
         }
         else
         {
            _cost = m_prop.stagePayMonth * (int(m_data["OnceCost21"]) - int(m_data["OnceCost11"]));
         }
         _str = "确认花费<font color=\'#6600FF\'>" + _cost + "</font>元宝提升月花花武魂-" + m_prop.name + "的品质吗？";
         _prompt = new PromptMsgCanCallBack(_str,"提示",2,onOk);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         _prompt.tipContent = "提升品质后，后续剩余的分期购买期间都需要按极品质的费用进行支付";
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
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
      
      public function update() : void
      {
         var _loc2_:Array = null;
         m_prop = SoulInstallmentControl.getInstance().m_prop;
         var _loc5_:PropBaseData = GameData.g_propList.getProp(m_prop.id);
         if(!m_mainView || !m_prop)
         {
            return;
         }
         _loc5_.quality = SoulInstallmentControl.getInstance().getQuailtyByCostAndMonth(m_prop.id,m_prop.stagePayTotalMonth,m_prop.stagePayCost);
         var _loc6_:int = _loc5_.quality == 4 ? 2 : 1;
         m_mcQuality.gotoAndStop(_loc6_);
         m_txtSoulName.text = m_prop.name;
         m_data = SoulInstallmentControl.getInstance().getCFGBySoulId(_loc5_.id);
         m_mc1.gotoAndStop(int(m_data["Id"]));
         var _loc1_:String = m_data["Month1"];
         var _loc3_:String = m_data["Month2"];
         m_btnUpQuality.visible = false;
         if(_loc5_.quality == 4)
         {
            m_txtData1.text = m_data["OnceCost21"] + "元宝/月(" + _loc1_ + "期)";
            m_txtData2.text = m_data["OnceCost22"] + "元宝/月(" + _loc3_ + "期)";
         }
         else
         {
            m_txtData1.text = m_data["OnceCost11"] + "元宝/月(" + _loc1_ + "期)";
            m_txtData2.text = m_data["OnceCost12"] + "元宝/月(" + _loc3_ + "期)";
            _loc2_ = SoulInstallmentControl.getInstance().upQualityData;
            if(_loc2_ && _loc2_[m_prop.stagePayId])
            {
               m_btnUpQuality.visible = true;
            }
         }
         m_txtMonth.text = m_prop.stagePayTotalMonth + "个月";
         m_txtRemain.text = int(m_prop.stagePayTotalMonth - m_prop.stagePayMonth) + "个月";
         var _loc4_:int = int(DateManage.getInstance().checkDateDay(m_prop.stagePayLastTime + 2592000,LogOnData.serverTimes));
         if(_loc4_ >= 0)
         {
            m_mcTxt.gotoAndStop(1);
            m_txtDate.text = DateManage.getInstance().getDateStr(new Date((m_prop.stagePayLastTime + 2592000) * 1000));
            m_btnRenewal.visible = false;
            m_btnRenewal1.visible = true;
         }
         else
         {
            m_btnRenewal1.visible = false;
            m_mcTxt.gotoAndStop(2);
            m_btnRenewal.visible = true;
            m_txtDate.text = DateManage.getInstance().getPassedDayByTime((m_prop.stagePayLastTime + 2592000) * 1000) + "天";
         }
         m_btnList.x = m_btnListX + (m_btnUpQuality.visible ? 0 : 88);
      }
   }
}

