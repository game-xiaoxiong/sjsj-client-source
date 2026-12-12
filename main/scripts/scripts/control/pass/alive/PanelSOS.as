package control.pass.alive
{
   import cfg.Global;
   import control.TimeManage;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import net.protocol.pass.Send;
   import newFunc.thousandTower.ThousandTowerControl;
   import ui.base.BitmapNumber;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.ResetUIComponent;
   import utils.SWFUtils;
   
   public class PanelSOS extends ResetUIComponent
   {
      
      public const PACKSTR:String = "ui.npcPass.PanelSOS";
      
      private var m_countNum:BitmapNumber;
      
      private var m_remainTimer:int;
      
      public var m_isWaitSOS:Boolean;
      
      private var m_mainView:MovieClip;
      
      private var m_btnBuyGp:F_button;
      
      private var m_btnGpAlive:F_button;
      
      private var m_btn14023:F_button;
      
      private var m_btnMoneyAlive:F_button;
      
      private var m_mallData:MallData;
      
      private var m_female:MovieClip;
      
      private var m_male:MovieClip;
      
      private var m_doKeyDown:Boolean;
      
      private var m_txtTips:F_label;
      
      public function PanelSOS()
      {
         super();
         m_isWaitSOS = false;
         initData();
      }
      
      private function initData() : void
      {
         m_mallData = MallDataControl.getInstance().getMallDataByIndex(1006) as MallData;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["AlivePanel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("fla_alivePanel") as MovieClip;
         addChild(m_mainView);
         m_btnBuyGp = new F_button(m_mainView.fla_btnBuyGp);
         m_btnBuyGp.addEventListener("click",onBtnBuyGPClicked);
         m_btnGpAlive = new F_button(m_mainView.fla_btnGpAlive);
         m_btnGpAlive.addEventListener("click",vipHandler);
         m_btnMoneyAlive = new F_button(m_mainView.fla_btnMoneyAlive);
         m_btnMoneyAlive.addEventListener("click",useReviveHandler);
         m_btn14023 = new F_button(m_mainView.fla_btn14023);
         m_btn14023.addEventListener("click",onBuy14023);
         m_mainView.fla_txtGp.text = GameData.me.vipRevival.toString();
         var _loc1_:int = DataBackpackControl.getInstance().getCountBySubType(14023);
         m_mainView.fla_txtMoney.text = _loc1_.toString();
         m_mainView.fla_txtGp.mouseEnabled = false;
         m_mainView.fla_txtMoney.mouseEnabled = false;
         m_female = m_mainView["fla_mcFemale"];
         m_male = m_mainView["fla_mcMale"];
         m_txtTips = new F_label(m_mainView["fla_txtTips"]);
         if(GameData.me.sex == 1)
         {
            m_female.visible = false;
         }
         else
         {
            m_male.visible = false;
         }
         this.pushMovingObject(this.m_btnBuyGp.button);
         Global.g_LocalEvents.addEventListener("VIP_REVIVAL",handleVIPRevival);
         Global.g_LocalEvents.addEventListener("GAME_POINT_CHANGE",updateVipStatus);
         Global.g_LocalEvents.addEventListener("StatusUpdate",updateVipStatus);
         Global.g_LocalEvents.addEventListener("updatePackNum",update14023Num);
         Global.g_LocalEvents.addEventListener("CLOSE_REVIVAL",closeRevival);
         super.createChildren();
      }
      
      private function closeRevival(param1:LocalEvent) : void
      {
         this.closeSelf();
      }
      
      override protected function onLoadingCompleted() : void
      {
         super.onLoadingCompleted();
         openInit();
      }
      
      override public function show() : void
      {
         super.show();
         if(m_loadCompleted)
         {
            openInit();
         }
      }
      
      private function openInit() : void
      {
         resetTimer();
         m_remainTimer = 10;
         m_doKeyDown = true;
         Global.g_Stage.addEventListener("keyDown",onKeyDown);
         Global.g_Stage.addEventListener("keyUp",onKeyUp);
         addEventListener("click",onGlobalMouseClick);
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
         m_doKeyDown = true;
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         param1.stopPropagation();
         if(!m_doKeyDown)
         {
            return;
         }
         m_doKeyDown = false;
         switch(int(param1.keyCode) - 90)
         {
            case 0:
               if(GameData.me.vipRevival > 0)
               {
                  vipHandler2();
               }
               else
               {
                  _loc2_ = DataBackpackControl.getInstance().getCountBySubType(14023);
                  if(_loc2_ > 0)
                  {
                     useReviveHandler2();
                  }
                  else
                  {
                     this.onBuy14023();
                  }
               }
               return;
            default:
               timeoutHandler();
               return;
         }
      }
      
      private function onGlobalMouseClick(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         timeoutHandler();
      }
      
      private function resetTimer() : void
      {
         if(m_isWaitSOS)
         {
            return;
         }
         var _loc1_:int = DataBackpackControl.getInstance().getCountBySubType(14023);
         m_mainView.fla_txtMoney.text = _loc1_.toString();
         m_isWaitSOS = true;
         TimeManage.getInstance().add(1000,timeoutHandler);
         m_remainTimer = 10;
         renderTime();
         if(GameData.me.canGPRelive)
         {
            m_btnBuyGp.visible = false;
            m_btnGpAlive.visible = true;
            m_mainView.fla_txtGp.visible = true;
         }
         else
         {
            m_btnBuyGp.visible = true;
            m_btnGpAlive.visible = false;
            m_mainView.fla_txtGp.visible = false;
         }
         update14023Num();
         handleVIPRevival(null);
         if(ThousandTowerControl.getInstance().checkThousandTowerIsPop())
         {
            this.m_txtTips.htmlText = "本次挑战只能<font color=\'#ff0000\'>复活一次</font>";
         }
         else
         {
            this.m_txtTips.htmlText = "培养<font color=\'#ff0000\'>武魂</font>提升实力";
         }
      }
      
      private function updateVipStatus(param1:Event) : void
      {
         if(GameData.me.canGPRelive)
         {
            m_btnBuyGp.visible = false;
            m_btnGpAlive.visible = true;
            m_mainView.fla_txtGp.visible = true;
         }
         else
         {
            m_btnBuyGp.visible = true;
            m_btnGpAlive.visible = false;
            m_mainView.fla_txtGp.visible = false;
         }
         handleVIPRevival(null);
      }
      
      private function update14023Num(param1:Event = null) : void
      {
         var _loc2_:int = DataBackpackControl.getInstance().getCountBySubType(14023);
         if(_loc2_ == 0)
         {
            m_btn14023.visible = true;
            m_btnMoneyAlive.visible = false;
         }
         else
         {
            m_btnMoneyAlive.visible = true;
            m_btn14023.visible = false;
            m_mainView.fla_txtMoney.text = _loc2_.toString();
         }
      }
      
      private function onBtnBuyGPClicked(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         PassGPBuyWindow.getInstance().openPanel();
      }
      
      private function handleVIPRevival(param1:LocalEvent) : void
      {
         if(GameData.me.vipRevival <= 0)
         {
            m_btnGpAlive.enabled = false;
         }
         else
         {
            m_btnGpAlive.enabled = true;
         }
         m_mainView.fla_txtGp.text = GameData.me.vipRevival.toString();
      }
      
      override protected function measure() : void
      {
         measuredWidth = m_mainView.width;
         measuredHeight = m_mainView.height;
      }
      
      private function vipHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         vipHandler2();
      }
      
      private function vipHandler2() : void
      {
         if(GameData.me.vipRevival < 1)
         {
            PassGPBuyWindow.getInstance().openPanel();
            return;
         }
         closeSelf();
         Send.sendVIPRevive();
      }
      
      private function exitHandler(param1:MouseEvent) : void
      {
         closeSelf();
         Send.sendChangeGhost();
      }
      
      private function useReviveHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         useReviveHandler2();
      }
      
      private function useReviveHandler2() : void
      {
         var _loc2_:int = DataBackpackControl.getInstance().getCountBySubType(14023);
         if(_loc2_ == 0)
         {
            ShopControl.getInstance().openBuyWindow(m_mallData.prop,2,0,m_mallData,true);
            return;
         }
         var _loc1_:PropBaseData = DataBackpackControl.getInstance().getPropDataBySubType(14023);
         closeSelf();
         Send.sendSSos(_loc1_.index);
      }
      
      private function onBuy14023(param1:MouseEvent = null) : void
      {
         Global.g_Stage.removeEventListener("keyDown",onKeyDown);
         ShopControl.getInstance().openBuyAndUseWindow(m_mallData.prop,2,0,m_mallData,true);
         if(param1)
         {
            param1.stopPropagation();
         }
      }
      
      private function timeoutHandler() : void
      {
         if(m_remainTimer == 0)
         {
            closeSelf();
            Send.sendChangeGhost();
            return;
         }
         m_remainTimer = m_remainTimer - 1;
         renderTime();
      }
      
      private function renderTime() : void
      {
         if(!m_countNum)
         {
            m_countNum = new BitmapNumber("fla_number",35);
            m_countNum.length = 2;
            SWFUtils.replaceDisplayObject(m_mainView.fla_mcTimeOut.fla_mcNumber,m_countNum);
         }
         if(!m_countNum.parent)
         {
            addChild(m_countNum);
         }
         m_countNum.number = m_remainTimer;
      }
      
      public function closeSelf() : void
      {
         hide();
         if(!m_isWaitSOS)
         {
            return;
         }
         m_isWaitSOS = false;
         TimeManage.getInstance().remove(timeoutHandler);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_Stage.removeEventListener("keyDown",onKeyDown);
         Global.g_Stage.removeEventListener("keyUp",onKeyUp);
         removeEventListener("click",onGlobalMouseClick);
         Global.g_LocalEvents.removeEventListener("CLOSE_REVIVAL",closeRevival);
      }
      
      public function invalidateMember() : void
      {
      }
   }
}

