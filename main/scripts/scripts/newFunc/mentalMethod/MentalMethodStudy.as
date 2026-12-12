package newFunc.mentalMethod
{
   import cfg.Global;
   import control.MoneyControl;
   import data.GameData;
   import data.mentalMethod.MentalMethodXmlData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.godCamp.GodCampControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class MentalMethodStudy
   {
      
      private static const STUDY_TIME:int = 1;
      
      private static const STUDY_NEED_COST:Array = [0,1500,1500,1500,1500,1500,1500,1500,1500];
      
      private var m_content:MovieClip;
      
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
      
      public function MentalMethodStudy(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc3_:* = null;
         var _loc1_:* = null;
         var _loc2_:int = 0;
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
         m_btnStudyTen = m_content["fla_btnStudyTen"] as SimpleButton;
         m_btnStudy.addEventListener("click",onStudyClick);
         m_btnStudyTen.addEventListener("click",onStudyTenClick);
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
            PromptControl.getInstance().autoDestroyText("军功不足，可点击右下角【获取军功】");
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
         this.m_channel = MentalMethodControl.getInstance().selectSlot;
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
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

