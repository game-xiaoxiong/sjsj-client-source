package newFunc.soulInstallment
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.tip.F_itemTip;
   
   public class SoulInstallmentNormalPanel extends CommonWindow
   {
      
      private var m_mcBg:MovieClip;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_checkboxGroup1:F_checkBoxGroup;
      
      private var m_btnBuy:F_button;
      
      private var m_btnUpQuality:F_button;
      
      private var m_mcDiscount:MovieClip;
      
      private var m_txt1:TextField;
      
      private var m_txt2:TextField;
      
      private var m_txt3:TextField;
      
      private var m_txt4:TextField;
      
      private var m_txtMonth1:TextField;
      
      private var m_txtMonth2:TextField;
      
      private var m_data:Object;
      
      private var m_help:F_itemTip;
      
      private var m_payDateType:int;
      
      private var m_payedMonth:int;
      
      public function SoulInstallmentNormalPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcDiscount = m_mainView["fla_mcDiscount"];
         m_mcDiscount.stop();
         m_checkboxGroup = new F_checkBoxGroup();
         m_checkboxGroup1 = new F_checkBoxGroup();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_btnQuality" + _loc1_] as MovieClip);
            m_checkboxGroup1.pushCheckBoxMc(m_mainView["fla_btnMonth" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup1.selectLimit = 1;
         m_checkboxGroup.selectItem(2);
         m_checkboxGroup1.selectItem(1);
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_checkboxGroup1.addEventListener("click",onCheckBoxClick1);
         m_btnBuy = new F_button(m_mainView["fla_btnBuy"] as SimpleButton);
         m_btnBuy.addEventListener("click",onExch);
         m_btnUpQuality = new F_button(m_mainView["fla_btnUpQuality"] as SimpleButton);
         m_btnUpQuality.addEventListener("click",onUpQualityClick);
         m_btnUpQuality.visible = false;
         m_txt1 = m_mainView["fla_txt1"];
         m_txt2 = m_mainView["fla_txt2"];
         m_txt3 = m_mainView["fla_txt3"];
         m_txt4 = m_mainView["fla_txt4"];
         m_txtMonth1 = m_mainView["fla_txt5"];
         m_txtMonth2 = m_mainView["fla_txt6"];
         m_help = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_help.tipWidth = 300;
         m_help.tipContent = "规则说明\n1、玩家购买月花花武魂可选择6个月或者12个月分期购买，每个月的分期期限为30天。\n2、玩家自购买首期之后，武魂就会到账至背包，在分期购买期间，武魂不可出售，直至分期购买完毕。\n3、分期购买后，当期时间到期后，玩家暂时无法使用该武魂进入战斗，但该武魂以及培养进度不会消失，直到购买下一期之后，武魂即可马上恢复使用。\n4、在背包内双击武魂可查看剩余期数，也可选择提前购买。\n5、提升品质需要支付月花花武魂变极的费用。\n6、月花花活动不计入商城消费";
      }
      
      private function onCheckBoxClick1(param1:MouseEvent) : void
      {
         update();
      }
      
      private function onUpQualityClick(param1:MouseEvent) : void
      {
         var _soulId:int;
         var _prop:PropBaseData;
         var _cost:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var onOk:* = function():void
         {
            SoulInstallmentSend.requestSoulUpQuality(m_data["Id"]);
         };
         if(!m_data)
         {
            return;
         }
         _soulId = int(m_data["SoulId"]);
         _prop = GameData.g_propList.getProp(int(m_data["SoulId"]));
         if(m_payDateType == 12)
         {
            _cost = m_payedMonth * (int(m_data["OnceCost22"]) - int(m_data["OnceCost12"]));
         }
         else
         {
            _cost = m_payedMonth * (int(m_data["OnceCost21"]) - int(m_data["OnceCost11"]));
         }
         _str = "确认花费<font color=\'#6600FF\'>" + _cost + "</font>元宝提升月花花武魂-" + _prop.name + "的品质吗？";
         _prompt = new PromptMsgCanCallBack(_str,"提示",2,onOk);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         _prompt.tipContent = "提升品质后，后续剩余的分期购买期间都需要按极品质的费用进行支付";
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      private function onExch(param1:MouseEvent) : void
      {
         var _index1:int;
         var _index2:int;
         var _str:String;
         var _prop:PropBaseData;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var onOk:* = function():void
         {
            SoulInstallmentSend.requestSoulStageNormalPay(_index1,_index2);
         };
         if(!m_data)
         {
            return;
         }
         _index1 = int(m_checkboxGroup.firstSelectedItem());
         _index2 = int(m_checkboxGroup1.firstSelectedItem());
         _str = "您确认分期";
         if(_index2 == 2)
         {
            _str += "<font color=\'#FF0000\'>" + m_data["Month2"] + "个月</font>购买";
         }
         else
         {
            _str += "<font color=\'#FF0000\'>" + m_data["Month1"] + "个月</font>购买";
         }
         if(_index1 == 2)
         {
            _str += "<font color=\'#6600FF\'>极";
         }
         else
         {
            _str += "<font color=\'#1f79e3\'>优+";
         }
         _prop = GameData.g_propList.getProp(int(m_data["SoulId"]));
         _str += _prop.name + "</font>";
         _prompt = new PromptMsgCanCallBack(_str,"提示",2,onOk);
         _prompt.yesLabel = "确定";
         _prompt.noLabel = "取消";
         _prompt.tipContent = "背包中双击月花花武魂可提前购买";
         PromptWindowControl.getInstance().prompt(_prompt);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulInstallment";
         mainViewClass = "SoulInstallmentNormalPanel";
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
         var _loc4_:int = 0;
         var _loc2_:Array = SoulInstallmentControl.getInstance().nowNormalData;
         if(!m_mainView || !_loc2_)
         {
            return;
         }
         m_data = SoulInstallmentControl.getInstance().getCFGById(_loc2_[0]);
         var _loc1_:String = m_data["Month1"];
         var _loc3_:String = m_data["Month2"];
         var _loc6_:int = int(m_data["SoulId"]);
         var _loc5_:int = int(m_data["StartTime"]);
         m_txt1.text = m_data["OnceCost11"] + "元宝/月(" + _loc1_ + "期)";
         m_txt2.text = m_data["OnceCost12"] + "元宝/月(" + _loc3_ + "期)";
         m_txt3.text = m_data["OnceCost21"] + "元宝/月(" + _loc1_ + "期)";
         m_txt4.text = m_data["OnceCost22"] + "元宝/月(" + _loc3_ + "期)";
         m_txtMonth1.text = m_data["Month1"] + "个月";
         m_txtMonth2.text = m_data["Month2"] + "个月";
         if(_loc2_[1])
         {
            m_btnBuy.enabled = false;
            m_btnBuy.visible = false;
            if(_loc2_[1] == 100)
            {
               m_checkboxGroup.selectItem(2);
               m_btnUpQuality.visible = false;
            }
            else
            {
               m_checkboxGroup.selectItem(1);
               if(_loc5_ == 0)
               {
                  m_btnUpQuality.visible = true;
               }
            }
            if(_loc2_[2] == 12)
            {
               m_checkboxGroup1.selectItem(2);
            }
            else
            {
               m_checkboxGroup1.selectItem(1);
            }
            m_payDateType = _loc2_[2];
         }
         if(m_checkboxGroup.firstSelectedItem() == 2)
         {
            _loc4_ = int(m_data["Discount21"]);
         }
         else
         {
            _loc4_ = int(m_data["Discount11"]);
         }
         m_mcDiscount.gotoAndStop(_loc4_);
         m_payedMonth = _loc2_[3];
      }
   }
}

