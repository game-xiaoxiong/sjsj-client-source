package func.barracks.godCamp.military
{
   import cfg.Global;
   import control.MoneyControl;
   import control.gp.GPControl;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import newFunc.mentalMethod.MentalMethodControl;
   import newFunc.mentalMethod.MentalMethodSend;
   import ui.commonComponent.CommonSubUI;
   import ui.newGuide.panel.Monster4StoryAnimation;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class GodCampMilitarySubPage extends CommonSubUI
   {
      
      private static const EXPLOIT_COUNT:Array = [10,15,20,30,40,50,65,80,100,120,150,180,180];
      
      private static const EXPLOIT_COST:Array = [50,110,120,130,150,170,190,220,250,280,320,360];
      
      private var m_btnBack:SimpleButton;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_txtCount:F_label;
      
      private var m_txtOwn:F_label;
      
      private var m_txtCost:F_label;
      
      private var m_txtTenCost:F_label;
      
      private var m_btnTenWar:SimpleButton;
      
      private var m_btnWar:SimpleButton;
      
      private var m_hurtStatus:Boolean = false;
      
      private var m_leftCount:int;
      
      private var m_needCost:int;
      
      private var m_needTenCost:int;
      
      private var m_monsterAnimation:Monster4StoryAnimation;
      
      public function GodCampMilitarySubPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_content.x = 5;
         m_content.y = 35;
         m_btnBack = m_content["fla_btnBack"];
         m_btnBack.addEventListener("click",onBackClick);
         var _loc1_:MovieClip = m_content["fla_mcContainer"];
         m_monsterAnimation = new Monster4StoryAnimation();
         _loc1_.addChild(m_monsterAnimation);
         m_monsterAnimation.x = 70;
         m_monsterAnimation.y = 165;
         this.m_monsterAnimation.setMonsterClassId(1003119);
         m_txtCount = new F_label(m_content["fla_txtCount"]);
         m_txtOwn = new F_label(m_content["fla_mcOwn"]["fla_txtOwnCount"]);
         m_txtCost = new F_label(m_content["fla_mcCost"]["fla_txtCostCount"]);
         m_txtTenCost = new F_label(m_content["fla_mcTenCost"]["fla_txtCostCount"]);
         m_btnHelp = m_content["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1、每天可讨伐的次数随着GP等级而增加次数上限\n2、每次讨伐获得军功数都一样\n3、达到讨伐上限，当天将不可以再做讨伐\n4、每天晚上12点恢复讨伐次数";
         m_btnWar = m_content["fla_btnWar"] as SimpleButton;
         m_btnWar.addEventListener("click",onWarClick);
         m_btnTenWar = m_content["fla_btnTenWar"] as SimpleButton;
         m_btnTenWar.addEventListener("click",onTenWarClick);
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
         Global.g_LocalEvents.addEventListener("updateMentalMethodData",onUpdateExploit);
      }
      
      private function onTenWarClick(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         if(this.m_leftCount < 10)
         {
            PromptControl.getInstance().autoDestroyText("剩余讨伐次数不足10次");
            return;
         }
         if(MoneyControl.getInstance().tael < this.m_needTenCost)
         {
            PromptControl.getInstance().autoDestroyText("银两不足");
            return;
         }
         if(!m_hurtStatus)
         {
            m_hurtStatus = true;
            m_monsterAnimation.setMonsterAct(8);
            setTimeout(function():void
            {
               m_hurtStatus = false;
               m_monsterAnimation.setMonsterAct(1);
               MentalMethodSend.sendMilitary(10);
            },500);
         }
      }
      
      private function onWarClick(param1:MouseEvent) : void
      {
         var evt:MouseEvent = param1;
         if(this.m_leftCount <= 0)
         {
            PromptControl.getInstance().autoDestroyText("今日讨伐次数已用完");
            return;
         }
         if(MoneyControl.getInstance().tael < this.m_needCost)
         {
            PromptControl.getInstance().autoDestroyText("银两不足");
            return;
         }
         if(!m_hurtStatus)
         {
            m_hurtStatus = true;
            m_monsterAnimation.setMonsterAct(8);
            setTimeout(function():void
            {
               m_hurtStatus = false;
               m_monsterAnimation.setMonsterAct(1);
               MentalMethodSend.sendMilitary();
            },500);
         }
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         dispatchEvent(new LocalEvent("SUBPAGE_CLOSE"));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "GodCamp_Military_Mc";
         m_resourceName = "GodCamp_Military";
      }
      
      override public function abs_update() : void
      {
         m_hurtStatus = false;
         super.abs_update();
         MentalMethodSend.requestMentalMethodData();
         update();
         if(this.m_monsterAnimation)
         {
            this.m_monsterAnimation.setMonsterClassId(1003119);
         }
      }
      
      private function onUpdateExploit(param1:LocalEvent) : void
      {
         this.update();
      }
      
      public function update() : void
      {
         this.m_leftCount = EXPLOIT_COUNT[GPControl.getInstance().myGPData.vipLevel] - MentalMethodControl.getInstance().exploitCount;
         this.m_txtCount.htmlText = "剩余次数:" + m_leftCount + "/" + EXPLOIT_COUNT[GPControl.getInstance().myGPData.vipLevel];
         var _loc1_:int = MentalMethodControl.getInstance().exploitCount + 1;
         if(this.m_leftCount >= 10)
         {
            this.m_btnTenWar.filters = null;
         }
         else
         {
            this.m_btnTenWar.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(180 - MentalMethodControl.getInstance().exploitCount >= 10)
         {
            this.m_needTenCost = getTenWarCost(_loc1_,_loc1_ + 10);
            this.m_txtTenCost.text = this.m_needTenCost.toString();
         }
         this.m_needCost = EXPLOIT_COST[getCostIndex(_loc1_)];
         this.m_txtCost.text = this.m_needCost.toString();
         this.onUpdateMoney(null);
      }
      
      private function getTenWarCost(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = param1;
         while(_loc4_ < param2)
         {
            _loc3_ += EXPLOIT_COST[getCostIndex(_loc4_)];
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function getCostIndex(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < EXPLOIT_COUNT.length)
         {
            if(param1 <= EXPLOIT_COUNT[0])
            {
               _loc2_ = 0;
               break;
            }
            if(param1 >= EXPLOIT_COUNT[EXPLOIT_COUNT.length - 1])
            {
               _loc2_ = EXPLOIT_COUNT.length - 1;
               break;
            }
            if(param1 >= EXPLOIT_COUNT[_loc3_] && param1 <= EXPLOIT_COUNT[_loc3_ + 1])
            {
               _loc2_ = _loc3_ + 1;
               break;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.m_txtOwn.text = MoneyControl.getInstance().tael.toString();
      }
   }
}

