package newFunc.soulSolvingActivity
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.gp.GPControl;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.hellSevenGod.HellSevenGodSend;
   import newFunc.hellSevenGod.HellSeventGodControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_lottery;
   
   public class soulSolvingLotteryItems
   {
      
      public static const ITEM_NUM:int = 4;
      
      private var m_index:int;
      
      protected var m_content:MovieClip;
      
      private var m_txtBoxNum:F_label;
      
      private var m_mcBox:MovieClip;
      
      private var m_btnPray:F_button;
      
      private var m_rewardItems:Vector.<F_absGrid>;
      
      private var m_lottery:F_lottery;
      
      private var m_reward:PropBaseData;
      
      private var m_isRotate:Boolean;
      
      public function soulSolvingLotteryItems(param1:MovieClip, param2:int)
      {
         super();
         this.m_index = param2;
         this.m_content = param1;
         this.initItem();
      }
      
      private function initItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:F_absGrid = null;
         var _loc4_:PropBaseData = null;
         m_rewardItems = new Vector.<F_absGrid>();
         m_lottery = new F_lottery();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = m_content["fla_mcItem" + (_loc3_ + 1)] as MovieClip;
            _loc1_ = new F_absGrid(0,_loc2_["fla_mcIcon"] as MovieClip);
            _loc4_ = HellSeventGodControl.getInstance().getLotteryById(_loc3_ + (m_index - 1) * 4);
            _loc1_.addOrUpdateIcon(_loc4_);
            m_rewardItems.push(_loc1_);
            m_lottery.pushItem(_loc2_);
            if(!_loc4_)
            {
               m_lottery.setLock(_loc3_,true);
            }
            _loc3_++;
         }
         m_txtBoxNum = new F_label(m_content["fla_textBoxNum"] as TextField);
         m_mcBox = m_content["fla_mcBox"];
         m_mcBox.gotoAndStop(m_index);
         m_btnPray = new F_button(m_content["fla_btnLottery"] as SimpleButton);
         m_btnPray.addEventListener("click",onPray);
      }
      
      private function onPray(param1:MouseEvent) : void
      {
         if(HellSeventGodControl.getInstance().lotteryList[m_index - 1] <= 0)
         {
            PromptControl.getInstance().autoDestroyText("次数不足");
            return;
         }
         if(DataBackpackControl.getInstance().getEmptyStationCount() < 1)
         {
            if(GPControl.getInstance().myGPData.vipLevel >= 5)
            {
               HintTextControl.getInstance().showMsgById(2506);
            }
            else
            {
               HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
            }
            return;
         }
         rotateStart();
      }
      
      private function rotateStart() : void
      {
         var _loc1_:int = 0;
         HellSeventGodControl.getInstance().HIDE_MSG = true;
         switch(m_index - 1)
         {
            case 0:
               _loc1_ = 30258;
               break;
            case 1:
               _loc1_ = 30259;
               break;
            case 2:
               _loc1_ = 30260;
         }
         HellSevenGodSend.requestLottery(_loc1_);
         Global.g_LocalEvents.addEventListener("LOTTERY_RESPONSE_SOULSOLVING",onRotateStop);
         m_btnPray.enabled = false;
         m_isRotate = true;
         m_lottery.moveStart();
      }
      
      private function onRotateStop(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("LOTTERY_RESPONSE_SOULSOLVING",onRotateStop);
         var _loc2_:int = int(param1.Parameter);
         m_reward = HellSeventGodControl.getInstance().getLotteryById(_loc2_);
         m_lottery.addEventListener("complete",onRotateEnd);
         m_lottery.moveStop(_loc2_ - (m_index - 1) * 4);
      }
      
      private function onRotateEnd(param1:Event) : void
      {
         m_lottery.removeEventListener("complete",onRotateEnd);
         m_isRotate = false;
         m_btnPray.enabled = HellSeventGodControl.getInstance().lotteryList[m_index - 1] > 0;
         if(m_reward)
         {
            AchieveRewardControl.getInstance().openOneInfoPanel(m_reward);
         }
         HellSeventGodControl.getInstance().HIDE_MSG = false;
      }
      
      public function refresh() : void
      {
         m_txtBoxNum.text = "x" + HellSeventGodControl.getInstance().lotteryList[m_index - 1];
         if(!m_isRotate)
         {
            m_btnPray.enabled = HellSeventGodControl.getInstance().lotteryList[m_index - 1] >= 0;
         }
      }
   }
}

