package func.barracks.godCamp.mentalMethod
{
   import cfg.Global;
   import control.MoneyControl;
   import data.GameData;
   import data.mentalMethod.MentalMethodXmlData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.GodCampControl;
   import newFunc.mentalMethod.MentalMethodControl;
   import newFunc.mentalMethod.MentalMethodSend;
   import ui.backpack.BackpackControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class GodCampMentalMethodSubPage extends CommonSubUI
   {
      
      private static const STUDY_TIME:int = 1;
      
      private static const STUDY_NEED_COST:Array = [0,1500,1500,1500,1500,1500,1500,1500,1500];
      
      private var m_btnBack:SimpleButton;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_gridBgVec:Vector.<MovieClip>;
      
      private var m_txtTips:F_label;
      
      private var m_mcTween:MovieClip;
      
      private var m_mcCost:MovieClip;
      
      private var m_txtCost:F_label;
      
      private var m_txtCostTen:F_label;
      
      private var m_txtOwn:F_label;
      
      private var m_mcBar:MovieClip;
      
      private var m_mcSpirt:MovieClip;
      
      private var m_btnStudy:SimpleButton;
      
      private var m_btnStudyTen:SimpleButton;
      
      private var m_btnBag:SimpleButton;
      
      private var m_channel:int;
      
      public function GodCampMentalMethodSubPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = null;
         var _loc1_:* = null;
         _loc2_ = 0;
         super.abs_initChildrenName();
         m_content.x = 100;
         m_content.y = 35;
         m_btnBack = m_content["fla_btnBack"];
         m_btnBack.addEventListener("click",onBackClick);
         m_vecChannelBtn = new Vector.<F_button>();
         _loc2_ = 1;
         while(_loc2_ < 9)
         {
            m_vecChannelBtn.push(new F_button(m_content["fla_btnChannel" + _loc2_]));
            m_vecChannelBtn[_loc2_ - 1].index = _loc2_;
            m_vecChannelBtn[_loc2_ - 1].addEventListener("click",OnBtnChannelClicked);
            _loc2_++;
         }
         m_gridVec = new Vector.<F_absGrid>();
         m_gridBgVec = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ < 5)
         {
            m_gridVec.push(new F_absGrid(_loc2_,m_content["fla_mcMentalMethod" + _loc2_]));
            m_gridBgVec.push(m_content["fla_mcMentalMethodBg" + _loc2_]);
            _loc2_++;
         }
         m_txtTips = new F_label(m_content["fla_txtTips"]);
         m_txtOwn = new F_label(m_content["fla_mcOwn"]["fla_txtOwnCount"]);
         m_mcCost = m_content["fla_mcCost"];
         m_txtCost = new F_label(m_mcCost["fla_txtNeedCount"]);
         m_txtCostTen = new F_label(m_content["fla_mcCostTen"]["fla_txtNeedCount"]);
         m_mcTween = m_content["fla_mcTween"];
         m_mcTween.visible = false;
         m_mcBar = m_mcTween["fla_mcBar"];
         m_mcSpirt = m_mcTween["fla_mcSpirit"];
         m_btnStudy = m_content["fla_btnStudy"] as SimpleButton;
         m_btnBag = m_content["fla_btnBag"] as SimpleButton;
         m_btnStudyTen = m_content["fla_btnStudyTen"] as SimpleButton;
         m_btnStudy.addEventListener("click",onStudyClick);
         m_btnStudyTen.addEventListener("click",onStudyTenClick);
         m_btnBag.addEventListener("click",onBagClick);
         m_btnHelp = m_content["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1、可以在心法殿任意切换研习的心法分类\n2、每次研习心法消耗军功相同\n3、在选择的分类里研习，随机获得分类下的心法\n4、研习必定成功，获得的心法进入心法背包";
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
         Global.g_LocalEvents.addEventListener("updateMentalMethodData",onUpdateProtect);
      }
      
      private function onStudyClick(param1:MouseEvent) : void
      {
         doStudy(1);
      }
      
      private function onStudyTenClick(param1:MouseEvent) : void
      {
         doStudy(10);
      }
      
      private function doStudy(param1:int) : void
      {
         if(STUDY_NEED_COST[this.m_channel] * param1 > MoneyControl.getInstance().exploit)
         {
            BackpackControl.getInstance().showAlert(6610000);
            return;
         }
         MentalMethodSend.sendLearnMentalMehtod(this.m_channel,param1);
      }
      
      private function tweenComplete(param1:Object) : void
      {
         MentalMethodSend.sendLearnMentalMehtod(this.m_channel);
         this.reset();
      }
      
      private function reset() : void
      {
         m_mcTween.visible = false;
         this.m_btnStudy.enabled = true;
         this.m_btnStudy.filters = null;
      }
      
      private function onBagClick(param1:MouseEvent) : void
      {
         MentalMethodControl.getInstance().openPanel();
         GodCampControl.getInstance().closeAllPanel();
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         dispatchEvent(new LocalEvent("SUBPAGE_CLOSE"));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "GodCamp_MentalMethod_Mc";
         m_resourceName = "GodCamp_MentalMethod";
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         MentalMethodSend.requestMentalMethodData();
         reset();
         switchChannel(1);
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchChannel(_loc2_.index);
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_channel != param1)
         {
            this.m_channel = param1;
         }
         m_vecChannelBtn[this.m_channel - 1].selected = true;
         this.update();
      }
      
      public function update() : void
      {
         var _loc3_:PropBaseData = null;
         var _loc5_:MentalMethodXmlData = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Array = SoulModel.getInstance().getMentalMethod().values();
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc1_.length)
         {
            _loc5_ = _loc1_[_loc6_];
            if(_loc5_.slotId == this.m_channel)
            {
               _loc2_.push(_loc5_);
            }
            _loc6_++;
         }
         _loc4_ = 0;
         while(_loc4_ < this.m_gridBgVec.length)
         {
            if(this.m_channel > 4)
            {
               this.m_gridBgVec[_loc4_].gotoAndStop(2);
            }
            else
            {
               this.m_gridBgVec[_loc4_].gotoAndStop(1);
            }
            _loc5_ = _loc2_[_loc4_];
            _loc3_ = null;
            if(_loc5_)
            {
               _loc3_ = GameData.g_propList.getProp(_loc5_.id);
            }
            this.m_gridVec[_loc4_].addOrUpdateIcon(_loc3_);
            _loc4_++;
         }
         this.m_txtCost.text = STUDY_NEED_COST[this.m_channel].toString();
         this.m_txtCostTen.text = (STUDY_NEED_COST[this.m_channel] * 10).toString();
         this.onUpdateMoney(null);
         this.onUpdateProtect(null);
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.m_txtOwn.text = MoneyControl.getInstance().exploit.toString();
      }
      
      private function onUpdateProtect(param1:LocalEvent) : void
      {
         this.m_txtTips.text = "再研习" + MentalMethodControl.getInstance().purpleProtect + "次必出紫品心法，" + MentalMethodControl.getInstance().orangeProtect + "次必出橙品心法";
      }
   }
}

