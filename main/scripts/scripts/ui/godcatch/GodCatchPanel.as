package ui.godcatch
{
   import animation.ITween;
   import cfg.Global;
   import control.MoneyControl;
   import control.TweenControl;
   import control.data.DataSoulPalace;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.godcatch.GodCatchSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.godSelected.GodSelectedControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class GodCatchPanel extends F_window implements ITween
   {
      
      private var m_freeGodView:GodSmallView;
      
      private var m_allGodView:GodSmallView;
      
      private var m_SoulView:F_soulFrame;
      
      private var m_curObject:Object;
      
      private var m_enter:F_button;
      
      private var m_name:F_label;
      
      private var m_huntSoul:F_button;
      
      private var m_tokenNeed:int;
      
      private var m_txtGoldNum:F_label;
      
      private var m_iGoldNum:int;
      
      private var m_iItemConsume:int;
      
      private var m_txtConsume:F_label;
      
      private var m_psychicView:GodCatchPsychic;
      
      private var m_isFree:Boolean;
      
      private var m_vecItems:Vector.<F_absGrid>;
      
      private var m_txtTime:F_label;
      
      private var m_godListView:GodListView;
      
      private var m_btnInstruction:F_button;
      
      private var m_btnHandBook:F_button;
      
      private var m_btnShop:F_button;
      
      private var m_txtCostSliver:F_label;
      
      private var m_txtOwnSliver:F_label;
      
      private var m_btnAdd:F_button;
      
      public function GodCatchPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["WeaponGhostCatch"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Catch") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeData();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         m_SoulView = new F_soulFrame(m_mainView["fla_bmp_model"] as MovieClip,false);
         m_enter = new F_button(m_mainView["fla_btnBegin"]);
         m_name = new F_label(m_mainView["fla_text_soulName"]);
         m_huntSoul = new F_button(m_mainView["fla_btnHunterSoul"]);
         m_txtGoldNum = new F_label(m_mainView["fla_txtGoldNum"]);
         m_txtGoldNum.text = "";
         m_txtCostSliver = new F_label(m_mainView["fla_txtCost"]);
         m_txtCostSliver.text = "";
         m_txtOwnSliver = new F_label(m_mainView["fla_txtOwn"]);
         m_txtOwnSliver.text = "";
         m_btnAdd = new F_button(m_mainView["fla_btnAdd"]);
         m_psychicView = new GodCatchPsychic(m_mainView["fla_mcPsychic"]);
         m_godListView = new GodListView(m_mainView["fla_mcpatchItems"]);
         m_txtConsume = new F_label(m_mainView["fla_txtConsumeNum"]);
         m_vecItems = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_vecItems.push(new F_absGrid(_loc1_,m_mainView["fla_mcItem" + _loc1_]));
            _loc2_ = GameData.g_propList.getProp(1);
            _loc2_.curHeapNum = 1;
            m_vecItems[_loc1_].addOrUpdateIcon(_loc2_);
            _loc1_++;
         }
         m_txtTime = new F_label(m_mainView["fla_txtTime"]);
         m_txtTime.text = "";
         m_btnInstruction = new F_button(m_mainView["fla_btnShowDes"]);
         m_btnHandBook = new F_button(m_mainView["fla_btnDict"]);
         m_btnShop = new F_button(m_mainView["fla_btnShop"]);
         updateData();
         m_freeGodView = new GodSmallView(m_mainView["fla_mcFreeGodlView"],1,1,8,false);
         m_freeGodView.openInit();
         m_freeGodView.updateGrids(null);
         m_allGodView = new GodSmallView(m_mainView["fla_mcAllGodlView"],5,3,8);
         m_allGodView.openInit();
         m_allGodView.updateGrids(null);
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function removeData() : void
      {
         GodCatchControl.instance.getGodCatchPanel().removeEventListener("GodWeaponChange",updateModule);
         m_huntSoul.removeEventListener("click",onSearchGod);
         m_enter.removeEventListener("click",onEnterCatchMap);
         m_btnInstruction.removeEventListener("click",onInstruction);
         m_btnHandBook.removeEventListener("click",onDict);
         m_btnShop.removeEventListener("click",onShop);
         if(m_psychicView)
         {
            m_psychicView.setPsychicNum(0);
         }
         TweenControl.getInstance().removeTween(this);
      }
      
      private function updateData() : void
      {
         if(m_allGodView)
         {
            m_allGodView.openInit();
            m_freeGodView.openInit();
         }
         GodCatchControl.instance.getGodCatchPanel().addEventListener("GodWeaponChange",updateModule);
         m_huntSoul.addEventListener("click",onSearchGod);
         m_enter.addEventListener("click",onEnterCatchMap);
         m_btnInstruction.addEventListener("click",onInstruction);
         m_btnHandBook.addEventListener("click",onDict);
         m_btnShop.addEventListener("click",onShop);
         m_btnAdd.addEventListener("click",onAdd);
         updateModule();
         TweenControl.getInstance().addTween(this);
         m_txtOwnSliver.text = MoneyControl.getInstance().getFormatTael();
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         m_txtOwnSliver.text = MoneyControl.getInstance().getFormatTael();
      }
      
      public function updateModule(param1:GodCatchEvent = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:* = null;
         if(param1)
         {
            m_curObject = param1.data;
         }
         if(m_SoulView == null)
         {
            return;
         }
         if(GodCatchControl.instance.isFreeSoulView)
         {
            if(m_freeGodView)
            {
               m_freeGodView.onDestroySelected();
            }
         }
         else if(m_allGodView)
         {
            m_allGodView.onDestroySelected();
         }
         if(!m_curObject)
         {
            m_enter.enabled = false;
            m_SoulView.visible = false;
            m_name.text = "";
            m_txtCostSliver.text = "";
            m_psychicView.setPsychicNum(GodCatchControl.instance.getPowerNum());
            m_txtConsume.text = GodCatchControl.instance.iConsume.toString();
            return;
         }
         m_enter.enabled = true;
         var _loc5_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(m_curObject.itemId);
         if(!_loc5_)
         {
            return;
         }
         m_SoulView.resetSoul(m_curObject.itemId);
         m_tokenNeed = m_curObject.OutOfPrint;
         m_name.text = m_curObject.GodName;
         m_isFree = m_curObject.isFree;
         m_iGoldNum = m_curObject.Gold;
         m_iItemConsume = m_curObject.Silver;
         var _loc2_:CatchGodData = GodCatchControl.instance.getCatchGodDataBySoulId(int(m_curObject.itemId));
         m_txtCostSliver.text = _loc2_ ? _loc2_.Silver.toString() : m_iItemConsume.toString();
         if(m_isFree)
         {
            m_txtGoldNum.text = "免费";
            m_vecItems[0].visible = false;
         }
         else
         {
            m_txtGoldNum.text = m_iItemConsume.toString();
            m_vecItems[0].visible = true;
         }
         GodCatchControl.instance.iMapId = int(m_curObject.SenceID);
         GodCatchControl.instance.iSeletedSoulId = int(m_curObject.itemId);
         m_psychicView.setPsychicNum(GodCatchControl.instance.getPowerNum());
         m_txtConsume.text = GodCatchControl.instance.iConsume.toString();
         if(m_godListView)
         {
            m_godListView.onUpdateIcon();
            m_godListView.updatePatchNum(m_curObject.GodList);
         }
      }
      
      private function onClickHuntBtn(param1:MouseEvent = null) : void
      {
         if(GodCatchControl.instance.isSendMsg)
         {
            return;
         }
         if(m_curObject == null)
         {
            return;
         }
         if(m_tokenNeed > 0)
         {
            GodCatchControl.instance.onShowTips("该武魂已经绝版");
            return;
         }
         this.hide();
         DataSoulPalace.getInstance().openCatchSoul(m_curObject.itemId);
         ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
      }
      
      private function onEnterCatchMap(param1:MouseEvent = null) : void
      {
         onSendMsg(true);
      }
      
      private function onSendMsg(param1:Boolean = false) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_psychicView == null)
         {
            return;
         }
         if(m_psychicView.getPsyChicNum() <= 0)
         {
            GodCatchControl.instance.onShowTips("你现在的灵力不足，不能捕捉");
            return;
         }
         var _loc3_:int = int(m_curObject.itemId);
         var _loc4_:Array = GameData.g_goodsList.getAllItemsByItemId(_loc3_);
         if(_loc4_.length <= 0)
         {
            _loc2_ = new PromptMsgCanCallBack("你还没该武魂哦","提示",2,onClickHuntBtn);
            _loc2_.yesLabel = "马上就去";
            _loc2_.isSingle = false;
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         GodCatchControl.instance.isSendMsg = true;
         if(param1)
         {
            GodCatchSend.requestEnterCatch(GodCatchControl.instance.iSeletedSoulId,3);
         }
         else
         {
            GodCatchSend.requestEnterCatch(GodCatchControl.instance.iSeletedSoulId,1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_godListView)
         {
            m_godListView.refresh(param1);
         }
         if(m_psychicView)
         {
            m_psychicView.setPsychicNum(GodCatchControl.instance.getPowerNum());
         }
         if(m_txtTime)
         {
            _loc2_ = GodCatchControl.instance.getPowerTime();
            m_txtTime.text = DateManage.getInstance().getChangeTimeFormat(_loc2_);
         }
      }
      
      public function isShowAppraisalPanel() : void
      {
         var _loc1_:Vector.<AppraisalGodData> = undefined;
         if(m_godListView)
         {
            if(m_godListView.hasItemToAppraisal())
            {
               _loc1_ = m_godListView.getItemToAppraisal();
               GodCatchControl.instance.vecAppraisalData = _loc1_;
               GodCatchControl.instance.onOpenAppraisal();
            }
         }
      }
      
      private function onInstruction(param1:MouseEvent) : void
      {
         GodCatchControl.instance.onOpenInstructionPanel();
      }
      
      private function onSearchGod(param1:MouseEvent = null) : void
      {
         GodSelectedControl.getInstance().openPanelSynth();
      }
      
      private function onDict(param1:MouseEvent) : void
      {
         GodCatchControl.instance.openHandBook();
      }
      
      private function onShop(param1:MouseEvent) : void
      {
         GodCatchControl.instance.openShop();
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(809);
         ShopControl.getInstance().openBuyAndUseWindowByMallId(809,true);
      }
   }
}

