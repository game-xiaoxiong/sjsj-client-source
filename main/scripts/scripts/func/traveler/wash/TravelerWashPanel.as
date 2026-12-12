package func.traveler.wash
{
   import cfg.Global;
   import data.GameData;
   import data.soul.SoulModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import func.traveler.TravelerControll;
   import net.protocol.traveler.TravelerSend;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   
   public class TravelerWashPanel extends F_window
   {
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_attrView:TravelerAttrItem;
      
      private var m_washView:TravelerWashItem;
      
      private var m_btnUse:SimpleButton;
      
      private var m_txtNum:TextField;
      
      private var m_grid:F_absGrid;
      
      private var m_timer:Timer;
      
      public function TravelerWashPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         this.hasMask = true;
         this.m_barType = 2;
         this.moveable = false;
         super.initialize();
         m_resourceList = ["TravelerWashPanel"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("MC_WashPanel") as MovieClip;
         this.initName();
         super.createChildren();
         if(this.isPopUp)
         {
            this.openInit();
         }
      }
      
      private function initName() : void
      {
         m_attrView = new TravelerAttrItem(m_mainView["fla_mcCurrent"] as MovieClip);
         m_washView = new TravelerWashItem(m_mainView["fla_mcWash"] as MovieClip);
         m_btnHelp = m_mainView["fla_helpBtn"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 300;
         m_btnUse = m_mainView["fla_btnUse"];
         m_txtNum = m_mainView["fla_txtNum"];
         m_grid = new F_absGrid(0,m_mainView["fla_mcGrid"]);
         m_grid.addOrUpdateIconByPropId(12229);
         m_btnUse.addEventListener("click",onUse);
      }
      
      public function onUse(param1:MouseEvent) : void
      {
         if(GameData.g_goodsList.getCountByItemId(12229) > 0)
         {
            TravelerSend.sendTravelerWash(4);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("道具数量不足");
         }
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.openInit();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeAllListener();
      }
      
      override public function windowClose() : void
      {
         TravelerControll.instance.closeWashPanel();
      }
      
      private function openInit() : void
      {
         this.addAllListener();
         this.refresh();
      }
      
      private function addAllListener() : void
      {
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
         Global.g_LocalEvents.addEventListener("CHANGE_TRAVELER_WASH",onWashUpdate);
      }
      
      private function removeAllListener() : void
      {
         Global.g_LocalEvents.removeEventListener("updatePackNum",onItemUpdate);
         Global.g_LocalEvents.removeEventListener("CHANGE_TRAVELER_WASH",onWashUpdate);
      }
      
      private function onItemUpdate(param1:LocalEvent) : void
      {
         m_washView.onItemUpdate(null);
      }
      
      private function onWashUpdate(param1:LocalEvent) : void
      {
         m_txtNum.htmlText = "<font color=\'#00ff00\'>" + GameData.g_goodsList.getCountByItemId(12229) + "/1</font>";
         m_attrView.refresh();
         m_washView.refresh();
      }
      
      private function onClickHelp(param1:MouseEvent) : void
      {
      }
      
      public function refreshSaveData() : void
      {
         m_attrView.refresh();
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_tip.tipContent = "1、行者可以多次转职；\n2、每次转职成行者获得不同能力偏向；\n3、行者洗炼次数越多可突破行者能力，最多可突破3次；\n4、行者可洗炼出最高的特殊效果（最多获得2条）\n" + TravelerControll.SKILL_HELP_DESC[3 - SoulModel.getInstance().curShowSoul.ball.iTraveler];
         m_attrView.refresh();
         m_txtNum.htmlText = "<font color=\'#00ff00\'>" + GameData.g_goodsList.getCountByItemId(12229) + "/1</font>";
         m_washView.refresh();
      }
      
      public function refreshLockCount() : void
      {
         m_washView.refreshLockCount();
         m_attrView.refresh();
      }
   }
}

