package func.catchAGhost.ui
{
   import control.prompt.PromptWindowControl;
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class BombDangerPage3
   {
      
      private var m_content:MovieClip;
      
      private var m_txtNeedlock:F_label;
      
      private var m_mcWaitlock:MovieClip;
      
      private var m_mcActivity:MovieClip;
      
      private var m_btn1:F_button;
      
      private var m_btn2:F_button;
      
      private var m_btnBoss:F_button;
      
      private var m_btnGetBoss:F_button;
      
      private var m_gridRune:F_absGrid;
      
      private var m_runeNum:int;
      
      private var m_finalStoryPass:int;
      
      private var m_alert:Boolean = false;
      
      public function BombDangerPage3(param1:MovieClip)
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
         m_txtNeedlock = new F_label(m_content["fla_txtNeedlock"]);
         m_mcWaitlock = m_content["fla_mcWaitlock"];
         m_btn1 = new F_button(m_content["fla_btnChallenge"] as SimpleButton);
         m_btn1.addEventListener("click",onItemClick1);
         m_btn2 = new F_button(m_content["fla_btnRevup"] as SimpleButton);
         m_btn2.addEventListener("click",onItemClick2);
         m_btnBoss = new F_button(m_content["fla_btnBoss"] as SimpleButton);
         m_btnBoss.addEventListener("click",onItemClick1);
         m_btnBoss.visible = false;
         m_btnGetBoss = new F_button(m_content["fla_btnGetBoss"] as SimpleButton);
         m_btnGetBoss.addEventListener("click",onItemClick4);
         m_btnGetBoss.visible = false;
         m_gridRune = new F_absGrid(0,m_content["fla_gridRune"]);
         m_gridRune.addOrUpdateIconByPropId(30215);
         m_mcActivity = m_content["fla_mcZhenfa"];
         m_mcActivity.gotoAndStop(1);
      }
      
      public function update() : void
      {
         if(CacheData.getInstance().getCache("NEWSTORY_SIMAZHAO_ThirdPage") != 2)
         {
            NewStoryModule.getInstance().startStory(300751);
            CacheData.getInstance().setCache("NEWSTORY_SIMAZHAO_ThirdPage",2);
         }
         var _loc2_:int = CatchAGhostControl.getInstance().m_floorNum;
         var _loc3_:int = 7 - _loc2_;
         m_txtNeedlock.text = _loc3_.toString() + "/7";
         m_finalStoryPass = CatchAGhostControl.getInstance().m_final;
         var _loc1_:CatchAGhostData = CatchAGhostControl.getInstance().funcData;
         m_runeNum = _loc1_.getAvatarNum(30215);
         m_gridRune.setForceIconText(this.m_runeNum + "/1");
         m_mcActivity.gotoAndStop(1 + _loc2_);
         if(_loc2_ == 7)
         {
            this.updatePassAll();
            this.updateStoryFinal();
         }
         if(m_finalStoryPass == 1)
         {
            m_btnGetBoss.visible = true;
            m_btnBoss.visible = false;
         }
      }
      
      public function updatePassAll() : void
      {
         m_mcActivity.gotoAndStop(9);
         m_btnBoss.visible = true;
         m_btn1.visible = false;
         m_btn2.visible = false;
         m_txtNeedlock.visible = false;
         m_mcWaitlock.visible = false;
         m_gridRune.visible = false;
      }
      
      public function getReward() : void
      {
         m_btnGetBoss.visible = false;
      }
      
      private function onItemClick1(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().requestPassId();
         this.update();
      }
      
      private function onItemClick2(param1:MouseEvent) : void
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
            CatchAGhostControl.getInstance().requestUseRune();
         };
         if(!m_alert)
         {
            if(!m_runeNum)
            {
               PromptControl.getInstance().autoDestroyText("疾燕符资源不足,可前往商城进行购买");
               return;
            }
            _str = "是否使用1个疾燕符跳过当前阵法？（不会消耗今日挑战阵法次数）";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmRequestExchange);
            _prompt.checkLabel = "本次登录不再提示";
            _prompt.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            if(!m_runeNum)
            {
               PromptControl.getInstance().autoDestroyText("疾燕符资源不足,可前往商城进行购买");
               return;
            }
            CatchAGhostControl.getInstance().requestUseRune();
         }
      }
      
      private function onItemClick4(param1:MouseEvent) : void
      {
         CatchAGhostControl.getInstance().requestgetBigReward();
      }
      
      public function updateStoryFinal() : void
      {
         if(CacheData.getInstance().getCache("NEWSTORY_SIMAZHAO_ThirdPageEND") != 2)
         {
            NewStoryModule.getInstance().startStory(300761);
            CacheData.getInstance().setCache("NEWSTORY_SIMAZHAO_ThirdPageEND",2);
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
   }
}

