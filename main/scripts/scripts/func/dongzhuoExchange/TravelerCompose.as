package func.dongzhuoExchange
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.traveler.TravelerControll;
   import net.protocol.traveler.TravelerSend;
   import ui.mainUI.base.F_gridSoulWithBtn;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import ui.soul.base.QuickBuySlot;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   
   public class TravelerCompose
   {
      
      private const EXCAHNGE_NUM_1:int = 99;
      
      private const EXCAHNGE_NUM_2:int = 199;
      
      private const EXCAHNGE_NUM_3:int = 499;
      
      private var m_mcView:MovieClip;
      
      private var m_btnGo:F_button;
      
      private var m_soulSlots:Vector.<F_gridSoulWithBtn>;
      
      private var m_curSoulSlot:F_gridSoulWithBtn;
      
      private var m_curSoulData:SoulSlotData;
      
      private var m_showSoluSlot:F_gridSoulWithBtn;
      
      private var m_buySlot1:QuickBuySlot;
      
      private var m_buySlot2:QuickBuySlot;
      
      private var m_buySlot3:QuickBuySlot;
      
      private var m_vecTxts:Vector.<F_label>;
      
      private var m_btnExchange0:F_button;
      
      private var m_btnExchange1:F_button;
      
      private var m_btnExchange2:F_button;
      
      private var m_btnBag:F_button;
      
      private var m_btnBuy:F_button;
      
      private var m_mcSign:MovieClip;
      
      private var m_txtSign:F_label;
      
      public function TravelerCompose(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         var _loc1_:F_gridSoulWithBtn = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc8_:F_absGrid = null;
         var _loc7_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         m_btnGo = new F_button(m_mcView["fla_btnGo"]);
         m_btnBuy = new F_button(m_mcView["fla_btnBuy"]);
         m_soulSlots = new Vector.<F_gridSoulWithBtn>();
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            _loc3_ = "fla_mcSoulSlot" + _loc4_.toString();
            _loc1_ = new F_gridSoulWithBtn(m_mcView[_loc3_],false);
            _loc1_.withQuality = true;
            _loc1_.m_slotId = _loc4_;
            _loc1_.addEventListener("click",onSoulGridClick);
            m_soulSlots.push(_loc1_);
            _loc4_++;
         }
         var _loc6_:int = 12181;
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            _loc8_ = new F_absGrid(_loc4_,m_mcView["fla_mcGrid" + _loc4_]);
            if(_loc4_ == 0 || _loc4_ == 3 || _loc4_ == 4)
            {
               _loc2_ = _loc6_;
            }
            if(_loc4_ == 1)
            {
               _loc2_ = 12182;
            }
            if(_loc4_ == 2)
            {
               _loc2_ = 12215;
            }
            if(_loc4_ == 5)
            {
               _loc2_ = 12183;
            }
            _loc7_ = GameData.g_propList.getProp(_loc2_);
            _loc7_.curHeapNum = 1;
            _loc8_.addOrUpdateIcon(_loc7_);
            _loc4_++;
         }
         m_showSoluSlot = new F_gridSoulWithBtn(m_mcView["fla_mcSoulSlot"],false);
         _loc1_.withQuality = false;
         _loc1_.m_slotId = 0;
         m_vecTxts = new Vector.<F_label>();
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            m_vecTxts.push(new F_label(m_mcView["fla_txtNum" + _loc5_]));
            m_vecTxts[_loc5_].text = "";
            _loc5_++;
         }
         m_vecTxts[2].text = "/99";
         m_vecTxts[3].text = "/199";
         m_vecTxts[5].text = "/499";
         m_buySlot1 = new QuickBuySlot(m_mcView["fla_mcBuyItem1"],449,onShowTravel);
         m_buySlot2 = new QuickBuySlot(m_mcView["fla_mcBuyItem2"],609,onShowTravel);
         m_buySlot3 = new QuickBuySlot(m_mcView["fla_mcBuyItem3"],450,onShowTravel);
         m_btnExchange0 = new F_button(m_mcView["fla_btnExchange0"]);
         m_btnExchange1 = new F_button(m_mcView["fla_btnExchange1"]);
         m_btnExchange2 = new F_button(m_mcView["fla_btnExchange2"]);
         m_mcSign = m_mcView["fla_mcSign"];
         m_mcSign.stop();
         m_btnBag = new F_button(m_mcView["fla_btnBag"]);
         m_btnBag.visible = false;
         m_txtSign = new F_label(m_mcView["fla_txtSign"]);
      }
      
      private function onShowTravel(param1:int) : void
      {
         TravelerControll.instance.onRequestChangeTravel(param1,m_curSoulData.ball);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_mcView.visible = param1;
         if(param1)
         {
            m_btnGo.addEventListener("click",onClick);
            m_btnBuy.addEventListener("click",onBuyClick);
            updateSoulSlot();
            m_btnExchange0.addEventListener("click",onExchange0);
            m_btnExchange1.addEventListener("click",onExchange1);
            m_btnExchange2.addEventListener("click",onExchange2);
            Global.g_LocalEvents.addEventListener("updatePackNum",updateData);
            Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",updateData);
            Global.g_LocalEvents.addEventListener("RECEIVE_BACKPACK_BASIC_INFO",updateData);
         }
         else
         {
            m_btnGo.removeEventListener("click",onClick);
            m_btnBuy.removeEventListener("click",onBuyClick);
            m_btnExchange0.removeEventListener("click",onExchange0);
            m_btnExchange1.removeEventListener("click",onExchange1);
            m_btnExchange2.removeEventListener("click",onExchange2);
            Global.g_LocalEvents.removeEventListener("updatePackNum",updateData);
            Global.g_LocalEvents.removeEventListener("SOUL_LIST_CHANGED",updateData);
            Global.g_LocalEvents.removeEventListener("RECEIVE_BACKPACK_BASIC_INFO",updateData);
         }
      }
      
      private function updateData(param1:LocalEvent) : void
      {
         updateSoulSlot();
      }
      
      private function onClick(param1:Event) : void
      {
         TravelerActivity.getInstance().hide();
         SportGameThirdControl.getInstance().openPanel(5);
      }
      
      private function onBuyClick(param1:Event) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataById(12181);
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      private function onExchange0(param1:Event) : void
      {
         var _loc2_:int = int(GameData.g_goodsList.getCountByItemId(12182));
         if(_loc2_ == 0)
         {
            if(!CommonUtils.checkBagEnoughWithNum(1,0))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("背包格子不够，整理背包再来哦");
               return;
            }
         }
         TravelerSend.requestExchange(1);
      }
      
      private function onExchange1(param1:Event) : void
      {
         var _loc2_:int = int(GameData.g_goodsList.getCountByItemId(12215));
         if(_loc2_ == 0)
         {
            if(!CommonUtils.checkBagEnoughWithNum(1,0))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("背包格子不够，整理背包再来哦");
               return;
            }
         }
         TravelerSend.requestExchange(3);
      }
      
      private function onExchange2(param1:Event) : void
      {
         var _loc2_:int = int(GameData.g_goodsList.getCountByItemId(12183));
         if(_loc2_ == 0)
         {
            if(!CommonUtils.checkBagEnoughWithNum(1,0))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("背包格子不够，整理背包再来哦");
               return;
            }
         }
         TravelerSend.requestExchange(2);
      }
      
      private function updateSoulSlot() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_gridSoulWithBtn = null;
         var _loc3_:SoulSlotData = null;
         if(m_mcView == null)
         {
            return;
         }
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = SoulModel.getInstance().getSoul(_loc2_);
            _loc1_ = m_soulSlots[_loc2_ - 1];
            _loc1_.update(_loc3_);
            if(m_curSoulData == null && _loc3_ != null)
            {
               _loc1_.dispatchEvent(new MouseEvent("click"));
            }
            _loc2_++;
         }
         m_buySlot1.update();
         m_buySlot2.update();
         m_buySlot3.update();
         var _loc4_:int = int(GameData.g_goodsList.getCountByItemId(12181));
         if(_loc4_ >= 99)
         {
            m_vecTxts[0].htmlText = "<font color=\'#00FF00\'>" + _loc4_ + "</font>";
            m_btnExchange0.enabled = true;
         }
         else
         {
            m_vecTxts[0].htmlText = "<font color=\'#FF0000\'>" + _loc4_ + "</font>";
            m_btnExchange0.enabled = false;
         }
         if(_loc4_ >= 199)
         {
            m_vecTxts[1].htmlText = "<font color=\'#00FF00\'>" + _loc4_ + "</font>";
            m_btnExchange1.enabled = true;
         }
         else
         {
            m_vecTxts[1].htmlText = "<font color=\'#FF0000\'>" + _loc4_ + "</font>";
            m_btnExchange1.enabled = false;
         }
         if(_loc4_ >= 499)
         {
            m_vecTxts[4].htmlText = "<font color=\'#00FF00\'>" + _loc4_ + "</font>";
            m_btnExchange2.enabled = true;
         }
         else
         {
            m_vecTxts[4].htmlText = "<font color=\'#FF0000\'>" + _loc4_ + "</font>";
            m_btnExchange2.enabled = false;
         }
         updateCurSoul();
      }
      
      private function onSoulGridClick(param1:MouseEvent) : void
      {
         if(m_curSoulSlot)
         {
            m_curSoulSlot.selected = false;
         }
         m_curSoulSlot = param1.currentTarget as F_gridSoulWithBtn;
         if(m_curSoulSlot.m_isEmpty)
         {
            return;
         }
         m_curSoulData = m_curSoulSlot.getData();
         m_curSoulSlot.selected = true;
         updateCurSoul();
      }
      
      private function updateCurSoul() : void
      {
         if(m_curSoulData == null)
         {
            return;
         }
         m_showSoluSlot.update(m_curSoulData);
         if(m_curSoulData.ball == null)
         {
            return;
         }
         var _loc1_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(m_curSoulData.ball.itemId);
         if(_loc1_.iWalkerOpen != 1)
         {
            m_mcSign.gotoAndStop(4);
            m_txtSign.text = "未开启";
            return;
         }
         m_mcSign.gotoAndStop(m_curSoulData.ball.iTraveler);
         switch(int(m_curSoulData.ball.iTraveler))
         {
            case 0:
            case 1:
               m_txtSign.text = "平和者";
               break;
            case 2:
               m_txtSign.text = "守护者";
               break;
            case 3:
               m_txtSign.text = "放逐者";
         }
      }
      
      private function onSelecteBag(param1:MouseEvent) : void
      {
         TravelerControll.instance.travaler(0,onSelectedSoul);
      }
      
      private function onSelectedSoul(param1:PropBaseData) : void
      {
         if(m_curSoulSlot)
         {
            m_curSoulSlot.selected = false;
         }
         var _loc2_:SoulSlotData = new SoulSlotData();
         _loc2_.ball = param1;
         _loc2_.itemId = param1.itemId;
         m_curSoulData = _loc2_;
         updateCurSoul();
      }
   }
}

