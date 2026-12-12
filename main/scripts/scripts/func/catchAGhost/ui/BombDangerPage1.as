package func.catchAGhost.ui
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import newFunc.dailyQuestioning.DailyQuestioningCallback;
   import newFunc.dailyQuestioning.DailyQuestioningControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class BombDangerPage1
   {
      
      private var m_content:MovieClip;
      
      private var m_pageComb:MixPanel;
      
      private var m_btnRemove:F_button;
      
      private var m_btnPlan:F_button;
      
      private var m_gridSlake:F_absGrid;
      
      private var m_txtDeclare:TextField;
      
      private var m_txtDeclareEnd:TextField;
      
      private var m_fristBomb:MovieClip;
      
      private var m_judge:int;
      
      private var m_slakeNum:int;
      
      public function BombDangerPage1(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function init() : void
      {
         m_pageComb = new MixPanel(m_content["fla_MixPage"] as MovieClip);
         m_pageComb.visible = false;
         m_txtDeclare = m_content["fla_txtDeclare"];
         m_txtDeclare.mouseEnabled = false;
         m_txtDeclareEnd = m_content["fla_txtDeclareEnd"];
         m_txtDeclareEnd.mouseEnabled = false;
         m_txtDeclareEnd.visible = false;
         m_fristBomb = m_content["fla_mcFristBomb"];
         m_fristBomb.buttonMode = true;
         m_fristBomb.gotoAndStop(1);
         m_fristBomb.addEventListener("click",ongetMitiClick);
         m_btnRemove = new F_button(m_content["fla_btnRemove"] as SimpleButton);
         m_btnRemove.addEventListener("click",onItemClick1);
         m_btnPlan = new F_button(m_content["fla_btnPlan"] as SimpleButton);
         m_btnPlan.addEventListener("click",onItemClick2);
         m_gridSlake = new F_absGrid(0,m_content["fla_gridSlake"]);
         m_gridSlake.addOrUpdateIconByPropId(30207);
      }
      
      public function update() : void
      {
         m_judge = DailyQuestioningCallback.judge;
         var _loc2_:CatchAGhostData = CatchAGhostControl.getInstance().funcData;
         var _loc1_:int = _loc2_.getAvatarNum(30207);
         m_gridSlake.setForceIconText(_loc1_ + "/1");
         m_slakeNum = _loc1_;
      }
      
      private function ongetMitiClick(param1:MouseEvent) : void
      {
         this.update();
         if(m_judge == 1)
         {
            m_pageComb.update();
            m_pageComb.visible = true;
         }
         else
         {
            DailyQuestioningControl.getInstance().openPanel();
         }
      }
      
      private function onItemClick1(param1:MouseEvent) : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var ev:MouseEvent = param1;
         var confirmRequestExchange:* = function():void
         {
            if(!CommonUtils.checkBagEnoughWithNum(1,0))
            {
               PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
               return;
            }
            CatchAGhostControl.getInstance().requestRemoveBomb(1);
         };
         var _slakeNum:int = m_slakeNum;
         if(_slakeNum)
         {
            _str = "是否使用1个消焰剂拆除炸弹？";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmRequestExchange);
            PromptWindowControl.getInstance().prompt(_prompt);
            this.update();
            return;
         }
         PromptControl.getInstance().autoDestroyText("消焰剂数量不足,请先合成");
      }
      
      private function onItemClick2(param1:MouseEvent) : void
      {
         this.update();
         if(m_judge == 1)
         {
            m_pageComb.update();
            m_pageComb.visible = true;
            return;
         }
         PromptControl.getInstance().autoDestroyText("请先点击炸弹解谜获得配方");
      }
      
      public function openItemClick2() : void
      {
         m_pageComb.update();
         m_pageComb.visible = true;
      }
      
      public function openItemClick3() : void
      {
         m_pageComb.update();
         this.update();
      }
      
      public function closeBomb() : void
      {
         m_txtDeclare.visible = false;
         m_txtDeclareEnd.visible = true;
         m_fristBomb.gotoAndStop(2);
      }
   }
}

