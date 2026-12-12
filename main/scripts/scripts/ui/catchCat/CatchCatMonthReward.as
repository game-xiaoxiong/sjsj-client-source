package ui.catchCat
{
   import control.HintTextControl;
   import control.catchCat.CatchCatModule;
   import control.catchCat.CatchCatMonthRewardData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.catchCat.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class CatchCatMonthReward
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_reward:F_absGrid;
      
      private var m_mcMark:MovieClip;
      
      private var m_btnGetReward:F_button;
      
      private var m_mcHasGet:MovieClip;
      
      public function CatchCatMonthReward(param1:int, param2:MovieClip)
      {
         super();
         this.m_index = param1;
         this.m_content = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_reward = new F_absGrid(this.m_index,m_content["fla_mcItem"] as MovieClip);
         m_mcMark = m_content["fla_mcMark"] as MovieClip;
         m_btnGetReward = new F_button(m_content["fla_btnGetReward"] as SimpleButton);
         m_mcHasGet = m_content["fla_mcHasGet"] as MovieClip;
         this.m_btnGetReward.addEventListener("click",onClick);
         m_reward.addEventListener("click",onClick);
      }
      
      public function refresh() : void
      {
         var _loc2_:CatchCatMonthRewardData = CatchCatModule.getInstance().getMonthRewardByIndex(this.m_index);
         var _loc1_:int = (this.m_index + 1) * 5;
         var _loc4_:CatchCatMonthRewardData = CatchCatModule.getInstance().getMonthRewardByIndex(this.m_index);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc4_.rewardId);
         _loc3_.curHeapNum = _loc4_.rewardCount;
         this.m_reward.addOrUpdateIcon(_loc3_);
         if(CatchCatModule.getInstance().totalScore < _loc1_)
         {
            this.m_mcMark.visible = false;
            m_btnGetReward.enabled = false;
            m_mcHasGet.visible = false;
         }
         else if(_loc2_ && _loc2_.state == 0)
         {
            this.m_mcMark.visible = true;
            m_btnGetReward.enabled = true;
            m_mcHasGet.visible = false;
         }
         else
         {
            this.m_mcMark.visible = false;
            m_btnGetReward.visible = false;
            m_mcHasGet.visible = true;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         CatchCatModule.getInstance().showCatInfoByIndex(-1);
         var _loc3_:CatchCatMonthRewardData = CatchCatModule.getInstance().getMonthRewardByIndex(this.m_index);
         var _loc2_:int = (this.m_index + 1) * 5;
         if(CatchCatModule.getInstance().totalScore < _loc2_)
         {
            HintTextControl.getInstance().showMsgByIdArg(2203,[_loc2_.toString()]);
         }
         else if(_loc3_ && _loc3_.state == 0)
         {
            Send.sendGetMonthlyReward(this.m_index + 1);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("已领取过奖励");
         }
      }
   }
}

