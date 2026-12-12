package func.treasureCat
{
   import addiction.AddictionCheck;
   import cfg.Global;
   import control.MoneyControl;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.mall.MallSend;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class TreasureCatPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_txtDisCountPrice:TextField;
      
      private var m_txtGold:TextField;
      
      private var m_txtCurrentDis:TextField;
      
      private var m_txtNextDis:TextField;
      
      private var m_txtNeedGold:TextField;
      
      private var m_btnFinish:SimpleButton;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_txtDate:TextField;
      
      private var m_itemList:Vector.<ShopItem>;
      
      private var m_list:Array;
      
      private var m_good:Array;
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_txtPageNum:TextField;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 8;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_redPointCounts:TextField;
      
      private var m_btnReset:SimpleButton;
      
      private var m_mcTalk:MovieClip;
      
      private var m_txtTalk:TextField;
      
      private var m_mcJianTou:MovieClip;
      
      private var allSell:int = 0;
      
      public function TreasureCatPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         super.abs_initChildrenName();
         m_tip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "<font color=\'#00FF00\'> 风猫小贴士：</font>\n<font color=\'#FFFF00\'>※</font>根据添加入珍品匣的物品总元宝数，可享有一定折扣\n<font color=\'#FFFF00\'>※</font>在珍品匣中结算时，需一次性支付足够元宝\n<font color=\'#FFFF00\'>※</font>成功购买后无法回退\n<font color=\'#FFFF00\'>※</font>不同元宝数量对应的折扣比例如下:\n\n51~200（<font color=\'#FFFF00\'>95%</font>）\n201~500（<font color=\'#FFFF00\'>90%</font>）\n501~1000（<font color=\'#FFFF00\'>85%</font>）\n1001~2000（<font color=\'#FFFF00\'>80%</font>）\n2001~3500（<font color=\'#FFFF00\'>75%</font>）\n3501~6000（<font color=\'#FFFF00\'>70%</font>）\n6001~全部（<font color=\'#FFFF00\'>65%</font>）";
         m_txtDisCountPrice = m_mainView["fla_txtDiscountPrice"];
         m_txtGold = m_mainView["fla_txtGold"];
         m_txtCurrentDis = m_mainView["fla_txtCurrentDiscount"];
         m_txtNextDis = m_mainView["fla_txtNextDiscount"];
         m_txtNeedGold = m_mainView["fla_txtNeedGold"];
         m_btnFinish = m_mainView["fla_btnFinishSelectBuy"];
         m_btnFinish.addEventListener("click",onFinish);
         m_btnCharge = m_mainView["fla_btnCharge"];
         m_btnCharge.addEventListener("click",onCharge);
         m_mcRedPoint = m_mainView["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_redPointCounts = m_mcRedPoint["fla_txtRedPointCounts"];
         m_redPointCounts.text = "0";
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(68);
         var _loc7_:String = _loc1_["Param1"];
         var _loc4_:Array = _loc7_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtDate = m_mainView["fla_txtDate"];
         m_txtDate.text = _loc2_[0] + "." + _loc2_[1] + " - " + _loc3_[0] + "." + _loc3_[1];
         m_itemList = new Vector.<ShopItem>();
         _loc5_ = 1;
         while(_loc5_ <= 8)
         {
            m_itemList.push(new ShopItem(m_mainView["fla_mcChuoExchange" + _loc5_] as MovieClip,_loc5_));
            _loc5_++;
         }
         var _loc6_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc6_["fla_btnPrePage"];
         m_btnNextPage = _loc6_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         m_txtPageNum = _loc6_["fla_textPageNum"];
         m_txtPageNum.text = "0/0";
         m_btnReset = m_mainView["fla_btnReset"];
         m_btnReset.addEventListener("click",onResetShop);
         m_btnReset.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcTalk = m_mainView["fla_mcSay"];
         m_mcJianTou = m_mcTalk["fla_mcJianTou"];
         m_mcJianTou.visible = false;
         m_txtTalk = m_mcTalk["fla_txtTalk"];
         m_txtTalk.text = "";
      }
      
      private function onResetShop(param1:MouseEvent) : void
      {
         TreasureCatSend.requestReset();
      }
      
      private function onFinish(param1:MouseEvent) : void
      {
         TreasureCatControl.getInstance().openSelectPanel();
      }
      
      private function onCharge(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_Mall]));
         AddictionCheck.showPayViewCheck();
         MallSend.sendMallChargeClick(0);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TreasureCat";
         mainViewClass = "TreasureCatPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
         this.refreshView();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_list = TreasureCatControl.getInstance().exchangeData;
         m_good = TreasureCatControl.getInstance().m_goodList;
         var _loc1_:int = int(m_list.length);
         this.m_maxPage = 0;
         if(_loc1_ % this.m_pageSize == 0)
         {
            this.m_maxPage = _loc1_ / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
         }
         if(this.m_maxPage == 0)
         {
            this.m_curPage = 0;
         }
         m_txtGold.text = MoneyControl.getInstance().getFormatGold();
         m_txtDisCountPrice.text = TreasureCatControl.getInstance().totalPrice;
         if(TreasureCatControl.getInstance().originalTotalPrice < 51)
         {
            m_txtCurrentDis.text = "暂无";
         }
         else
         {
            m_txtCurrentDis.text = TreasureCatControl.getInstance().currentDiscount + "%";
         }
         m_txtNextDis.text = TreasureCatControl.getInstance().nextDiscount + "%";
         m_txtNeedGold.text = TreasureCatControl.getInstance().needAddGold;
         m_mcRedPoint.visible = TreasureCatControl.getInstance().goodTotalNums > 0;
         if(TreasureCatControl.getInstance().goodTotalNums > 99)
         {
            m_redPointCounts.text = "99";
         }
         else
         {
            m_redPointCounts.text = TreasureCatControl.getInstance().goodTotalNums;
         }
         this.say();
         this.refreshPage();
      }
      
      private function refreshView() : void
      {
         var _loc5_:ShopItem = null;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc4_ = 0;
         while(_loc4_ < this.m_pageSize)
         {
            _loc5_ = m_itemList[_loc4_];
            _loc1_ = m_list[_loc4_ + _loc3_];
            if(m_good != null)
            {
               _loc2_ = int(m_good[_loc4_ + 1 + _loc3_]);
            }
            _loc5_.setData(_loc1_,_loc2_);
            _loc4_++;
         }
      }
      
      public function clearSelect() : void
      {
      }
      
      private function say() : void
      {
         var _loc1_:int = TreasureCatControl.getInstance().m_costCurrentTurn;
         allSell = 6688 - _loc1_;
         if(TreasureCatControl.getInstance().m_resetStatus)
         {
            m_mcTalk.visible = false;
            m_btnReset.visible = false;
         }
         else if(allSell > 0)
         {
            m_txtTalk.text = "再消费" + allSell + "元宝可进行重置咯~";
            m_mcJianTou.visible = false;
            m_btnReset.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_txtTalk.text = "珍宝匣商品可进行重置~";
            m_mcJianTou.visible = true;
            m_btnReset.filters = null;
         }
      }
      
      private function ifAllSell() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = [];
         if(m_good != null)
         {
            _loc3_ = 0;
            while(_loc3_ < m_list.length)
            {
               _loc2_ = m_list[_loc3_];
               if(int(_loc2_["Limit"]) > m_good[int(_loc2_["Id"])])
               {
                  _loc1_.push(int(_loc2_["Id"]));
               }
               _loc3_++;
            }
         }
         if(_loc1_.length <= 0 && TreasureCatControl.getInstance().goodTotalNums <= 0)
         {
            return true;
         }
         return false;
      }
   }
}

