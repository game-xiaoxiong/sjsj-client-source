package func.barracks.ui
{
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.protocal.GodCampSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class BarracksCommanderReward
   {
      
      private var m_content:MovieClip;
      
      private var m_btnReward:F_button;
      
      private var m_btnVit:F_button;
      
      private var m_btnExp:F_button;
      
      private var m_txtReward:F_label;
      
      private var m_txtVit:F_label;
      
      private var m_txtExp:F_label;
      
      private var m_numReward:int;
      
      private var m_numVit:int;
      
      private var m_numExp:int;
      
      public function BarracksCommanderReward(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc3_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc4_:MovieClip = null;
         var _loc2_:F_itemTip = null;
         _loc4_ = m_content["fla_mcReward1"] as MovieClip;
         _loc3_ = new F_absGrid(0,_loc4_["fla_mcItem1"] as MovieClip);
         _loc1_ = GameData.g_propList.getProp(9);
         _loc3_.addOrUpdateIcon(_loc1_);
         _loc3_ = new F_absGrid(0,_loc4_["fla_mcItem2"] as MovieClip);
         _loc1_ = GameData.g_propList.getProp(7);
         _loc3_.addOrUpdateIcon(_loc1_);
         _loc4_ = m_content["fla_mcReward2"] as MovieClip;
         m_txtVit = new F_label(_loc4_["fla_textVit"] as TextField);
         m_btnVit = new F_button(_loc4_["fla_btnGet"] as SimpleButton);
         m_btnVit.addEventListener("click",onGetVit);
         _loc2_ = new F_itemTip(_loc4_["fla_mcVit"] as MovieClip);
         _loc2_.tipContent = "未领取的活力奖励";
         _loc4_ = m_content["fla_mcReward3"] as MovieClip;
         m_txtExp = new F_label(_loc4_["fla_textExp"] as TextField);
         m_btnExp = new F_button(_loc4_["fla_btnGet"] as SimpleButton);
         m_btnExp.addEventListener("click",onGetExp);
         _loc2_ = new F_itemTip(_loc4_["fla_mcExp"] as MovieClip);
         _loc2_.tipContent = "未领取的能量奖励";
         _loc4_ = m_content["fla_mcReward4"] as MovieClip;
         m_txtReward = new F_label(_loc4_["fla_textReward"] as TextField);
         m_btnReward = new F_button(_loc4_["fla_btnGet"] as SimpleButton);
         m_btnReward.addEventListener("click",onGetReward);
         _loc3_ = new F_absGrid(0,_loc4_["fla_mcItem1"] as MovieClip);
         _loc1_ = GameData.g_propList.getProp(12076);
         _loc3_.addOrUpdateIcon(_loc1_);
      }
      
      private function onGetVit(param1:MouseEvent) : void
      {
         var _loc2_:int = GameData.me.maxVit - GameData.me.nowVit;
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你的活力满了");
         }
         else if(m_numVit > _loc2_)
         {
            GodCampSend.requestCommanderReward(3,_loc2_);
         }
         else
         {
            GodCampSend.requestCommanderReward(3,m_numVit);
         }
      }
      
      private function onGetExp(param1:MouseEvent) : void
      {
         var _loc2_:int = GameData.me.maxExp - GameData.me.nowExp;
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你的能量满了");
         }
         else if(m_numExp > _loc2_)
         {
            GodCampSend.requestCommanderReward(4,_loc2_);
         }
         else
         {
            GodCampSend.requestCommanderReward(4,m_numExp);
         }
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(!DataBackpackControl.getInstance().validateCanPutBySubTypeAndCount(12076,m_numReward))
         {
            PromptControl.getInstance().autoDestroyText("你的背包满了，请整理后再来领取奖励");
         }
         else
         {
            GodCampSend.requestCommanderReward(5,m_numReward);
         }
      }
      
      public function set vit(param1:int) : void
      {
         m_numVit = param1;
         m_txtVit.text = param1.toString();
         if(param1 > 0)
         {
            m_btnVit.enabled = true;
         }
         else
         {
            m_btnVit.enabled = false;
         }
      }
      
      public function set exp(param1:int) : void
      {
         m_numExp = param1;
         m_txtExp.text = param1.toString();
         if(param1 > 0)
         {
            m_btnExp.enabled = true;
         }
         else
         {
            m_btnExp.enabled = false;
         }
      }
      
      public function set reward(param1:int) : void
      {
         m_numReward = param1;
         m_txtReward.text = param1.toString();
         if(param1 > 0)
         {
            m_btnReward.enabled = true;
         }
         else
         {
            m_btnReward.enabled = false;
         }
      }
   }
}

