package func.dragonVally.ui.dragonValley.dragonMedal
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
   import net.protocol.activity.laborday.LabordaySend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_lottery;
   
   public class MedalLottery
   {
      
      public static const ITEM_NUM:int = 8;
      
      private var m_content:MovieClip;
      
      private var m_btnPray:F_button;
      
      private var m_btnPrayTen:F_button;
      
      private var m_txtBadgeNum:F_label;
      
      private var m_rewardItems:Vector.<F_absGrid>;
      
      private var m_lottery:F_lottery;
      
      private var m_reward:PropBaseData;
      
      private var m_isRotate:Boolean;
      
      private var m_lotteryType:int = 0;
      
      public function MedalLottery(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:F_absGrid = null;
         var _loc4_:PropBaseData = null;
         m_btnPray = new F_button(m_content["fla_btnLottery"] as SimpleButton);
         m_btnPray.addEventListener("click",onPray);
         m_btnPrayTen = new F_button(m_content["fla_btnLottery10"] as SimpleButton);
         m_btnPrayTen.addEventListener("click",onPrayTen);
         m_txtBadgeNum = new F_label(m_content["fla_txtBadgeNum"] as TextField);
         m_rewardItems = new Vector.<F_absGrid>();
         m_lottery = new F_lottery();
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc2_ = m_content["fla_mcItem" + (_loc3_ + 1)] as MovieClip;
            _loc1_ = new F_absGrid(0,_loc2_["fla_mcIcon"] as MovieClip);
            _loc4_ = MedalControl.getInstance().getLotteryById(_loc3_);
            _loc1_.addOrUpdateIcon(_loc4_);
            m_rewardItems.push(_loc1_);
            m_lottery.pushItem(_loc2_);
            if(!_loc4_)
            {
               m_lottery.setLock(_loc3_,true);
            }
            _loc3_++;
         }
      }
      
      private function onPray(param1:MouseEvent) : void
      {
         if(MedalControl.getInstance().orbment_badge_count <= 2)
         {
            PromptControl.getInstance().autoDestroyText("任性徽章不足三个");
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
      
      private function onPrayTen(param1:MouseEvent) : void
      {
         if(MedalControl.getInstance().orbment_badge_count <= 14)
         {
            PromptControl.getInstance().autoDestroyText("任性徽章不足");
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
         rotateStartTen();
      }
      
      private function rotateStart() : void
      {
         MedalControl.getInstance().HIDE_MSG = true;
         LabordaySend.requestLottery(1);
         Global.g_LocalEvents.addEventListener("LOTTERY_RESPONSE",onRotateStop);
         m_btnPray.enabled = false;
         m_btnPrayTen.enabled = false;
         m_lotteryType = 0;
         m_isRotate = true;
         m_lottery.moveStart();
      }
      
      private function onRotateStop(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("LOTTERY_RESPONSE",onRotateStop);
         var _loc2_:int = int(param1.Parameter);
         m_reward = MedalControl.getInstance().getLotteryById(_loc2_);
         m_lottery.addEventListener("complete",onRotateEnd);
         m_lottery.moveStop(_loc2_);
      }
      
      private function onRotateEnd(param1:Event) : void
      {
         var _loc2_:Array = null;
         MedalControl.getInstance().HIDE_MSG = false;
         m_lottery.removeEventListener("complete",onRotateEnd);
         m_isRotate = false;
         m_btnPray.enabled = MedalControl.getInstance().orbment_badge_count >= 0;
         m_btnPrayTen.enabled = MedalControl.getInstance().orbment_badge_count >= 0;
         if(m_reward)
         {
            if(m_lotteryType == 0)
            {
               AchieveRewardControl.getInstance().openOneInfoPanel(m_reward);
            }
            else
            {
               _loc2_ = [];
               _loc2_ = MedalControl.getInstance().m_lotteryArrTen;
               if(_loc2_.length > 1)
               {
                  AchieveRewardControl.getInstance().openInfoPanel(_loc2_);
               }
            }
         }
      }
      
      private function rotateStartTen() : void
      {
         LabordaySend.requestLottery(5);
         m_isRotate = true;
      }
      
      public function refresh() : void
      {
         m_txtBadgeNum.text = "x" + MedalControl.getInstance().orbment_badge_count.toString();
         if(!m_isRotate)
         {
            m_btnPray.enabled = MedalControl.getInstance().orbment_badge_count >= 0;
            m_btnPrayTen.enabled = MedalControl.getInstance().orbment_badge_count >= 0;
         }
      }
   }
}

