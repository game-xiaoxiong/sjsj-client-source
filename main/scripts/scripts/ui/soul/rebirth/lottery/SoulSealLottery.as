package ui.soul.rebirth.lottery
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.MallMainViewControl;
   import func.secretShop.SecretShopControl;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SoulSealLottery
   {
      
      private static const LOTTERY_ONE:int = 1;
      
      private static const LOTTERY_FIVE:int = 5;
      
      private static const SEAL_LOTTERY_ITEM:int = 530011;
      
      private static const SEAL_LOTTERY_COUNT:Array = [10,10,20,30,40,50,60,70,80,90,100,150,150];
      
      private var m_content:MovieClip;
      
      private var m_rewards:SoulSealLotteryRewards;
      
      private var m_btnStart:F_button;
      
      private var m_txtLottery:F_label;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_numLottery:int;
      
      private var m_txtFree:F_label;
      
      private var m_btnFive:F_button;
      
      private var m_kGrid:F_absGrid;
      
      private var m_prop:PropBaseData;
      
      private var m_own:int;
      
      private var m_btnFree:F_button;
      
      public function SoulSealLottery(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_rewards = new SoulSealLotteryRewards(m_content["fla_mcRewards"] as MovieClip);
         m_btnStart = new F_button(m_content["fla_btnStart"] as SimpleButton);
         m_btnStart.addEventListener("click",onStart);
         m_btnFive = new F_button(m_content["fla_btnFive"] as SimpleButton);
         m_btnFive.addEventListener("click",onFiveStart);
         m_btnFree = new F_button(m_content["fla_btnFree"] as SimpleButton);
         this.m_btnFree.visible = false;
         m_btnFree.addEventListener("click",onFree);
         m_txtFree = new F_label(m_content["fla_txtFreeCount"] as TextField);
         m_txtFree.visible = false;
         m_txtLottery = new F_label(m_content["fla_txtLotteryCount"] as TextField);
         m_btnHelp = m_content["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1.转生盘抽奖每天免费抽奖1次，每天0点恢复免费次数\n2.每天抽奖总次数随GP等级提升，GP1为10次，GP10为100次\n3.转生盘抽奖1次消耗1个舍利子\n4.转生盘抽奖物品概率公示\n封印珠：1.2%\n令牌：10%\n孟婆糕：2.5%\n鬼花酿：86.3%\n如果一直没有抽出封印珠，则第10次开始每次增加10%概率，如果第14次还没出则第15次必出，抽出封印珠则次数从新计算";
         m_kGrid = new F_absGrid(1,m_content["fla_mcItem"]);
         m_prop = GameData.g_propList.getProp(530011);
         m_kGrid.addOrUpdateIcon(m_prop,6,true);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         var _loc2_:Array = null;
         if(SoulControl.getInstance().checkLotteryIsOpen())
         {
            m_own = DataBackpackControl.getInstance().getCountBySubType(530011);
            m_prop.curHeapNum = m_own;
            m_kGrid.addOrUpdateIcon(m_prop,6,true);
            m_kGrid.content.filters = null;
            if(m_own == 0)
            {
               m_kGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "item":m_prop.id + "|" + m_prop.name,
               "ownCount":m_own
            });
            ReportLogUtils.send(_loc2_,"sheLiZiItem");
         }
      }
      
      private function onFiveStart(param1:MouseEvent) : void
      {
         if(SoulControl.getInstance().todayLotteryCount < 5)
         {
            PromptControl.getInstance().autoDestroyText("今日剩余次数不足5次");
            return;
         }
         if(m_own < 5)
         {
            showPrompt(5 - m_own);
            return;
         }
         SoulControl.getInstance().freeLottery = false;
         Send.sendSoulSealLottery(5);
      }
      
      private function onFree(param1:MouseEvent) : void
      {
         if(SoulControl.getInstance().freeLotteryCount == 0)
         {
            PromptControl.getInstance().autoDestroyText("今日免费次数不足");
            return;
         }
         SoulControl.getInstance().freeLottery = true;
         startRotate();
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         if(SoulControl.getInstance().todayLotteryCount <= 0)
         {
            PromptControl.getInstance().autoDestroyText("今日剩余次数不足");
            return;
         }
         if(m_own <= 0)
         {
            showPrompt(1);
            return;
         }
         SoulControl.getInstance().freeLottery = false;
         startRotate();
      }
      
      private function showPrompt(param1:int) : void
      {
         var _loc3_:String = "道具不足,需要" + m_prop.name;
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4);
         m_prop.curHeapNum = param1;
         _loc2_.pustProp(m_prop);
         _loc2_.yesLabel = "商城购买";
         _loc2_.noLabel = "神秘商人";
         _loc2_.yesCallBack = openMall;
         _loc2_.noCallBack = openSecretShop;
         _loc2_.closeCallBack = onPromptClose;
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onPromptClose() : void
      {
      }
      
      private function openMall() : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
      }
      
      private function openSecretShop() : void
      {
         SecretShopControl.getInstance().openMainPanel();
      }
      
      private function startRotate() : void
      {
         m_rewards.moveStart();
         m_rewards.addEventListener("complete",onMovieComplete);
         setBtnStatus(false);
         SoulControl.getInstance().delayUpdate = true;
         Send.sendSoulSealLottery(1);
      }
      
      private function setBtnStatus(param1:Boolean) : void
      {
         m_btnStart.enabled = param1;
         m_btnFive.enabled = param1;
         m_btnFree.enabled = param1;
      }
      
      private function onMovieComplete(param1:Event) : void
      {
         setBtnStatus(true);
      }
      
      private function stopRotate() : void
      {
         var _loc1_:int = -1;
         if(SoulControl.getInstance().lotteryList.length > 0)
         {
            _loc1_ = int(SoulControl.getInstance().lotteryList[0]);
         }
         m_rewards.moveStop(_loc1_);
      }
      
      public function Update() : void
      {
         onItemUpdate(null);
         updateLotteryInfo();
         setBtnStatus(true);
      }
      
      public function updateLotteryResult() : void
      {
         m_rewards.resetCount();
         if(SoulControl.getInstance().lotteryList.length == 5)
         {
            m_rewards.showFiveReward();
         }
         else
         {
            stopRotate();
         }
      }
      
      public function updateLotteryInfo() : void
      {
         m_txtLottery.text = SoulControl.getInstance().todayLotteryCount + "/" + SEAL_LOTTERY_COUNT[GPControl.getInstance().myGPData.vipLevel];
         m_txtFree.text = String(SoulControl.getInstance().freeLotteryCount);
         this.m_btnFree.visible = SoulControl.getInstance().freeLotteryCount > 0;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

