package func.secretShop
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.secretShop.data.SecretShopData;
   import func.secretShop.data.ShopItem;
   import func.secretShop.protocal.SecretShopSend;
   import func.secretShop.ui.SecretShopGuidePanel;
   import func.secretShop.ui.SecretShopPanel;
   import func.springSoulBack.QuestionBtnControl;
   import module.StaticModule;
   import net.protocol.mall.MallSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class SecretShopControl
   {
      
      private static var g_instance:SecretShopControl;
      
      private var m_guidePanel:SecretShopGuidePanel;
      
      private var m_mainPanel:SecretShopPanel;
      
      private var m_funcData:SecretShopData;
      
      private var m_isOpen:Boolean = true;
      
      private var m_btnMessage:MovieClip;
      
      private var alreadyRequestArea:int = -1;
      
      public function SecretShopControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_guidePanel = new SecretShopGuidePanel();
         m_mainPanel = new SecretShopPanel();
         m_funcData = new SecretShopData();
         countTimeStamp();
      }
      
      public static function getInstance() : SecretShopControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new SecretShopControl();
         return g_instance;
      }
      
      private function countTimeStamp() : void
      {
         m_funcData.AM_Start_TimeStamp = DateManage.getInstance().getTodayTimeStamp(0,0,0);
         m_funcData.AM_End_TimeStamp = DateManage.getInstance().getTodayTimeStamp(0,0,0);
         m_funcData.PM_Start_TimeStamp = DateManage.getInstance().getTodayTimeStamp(0,0,0);
         m_funcData.PM_End_TimeStamp = DateManage.getInstance().getTodayTimeStamp(0,30,0);
         m_funcData.requestStamp.push(DateManage.getInstance().getTodayTimeStamp(12,0,0));
         m_funcData.requestStamp.push(DateManage.getInstance().getTodayTimeStamp(18,0,0));
      }
      
      public function get funcData() : SecretShopData
      {
         return m_funcData;
      }
      
      public function showButton() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            return;
         }
         if(!m_btnMessage)
         {
            m_btnMessage = Global.g_ResourcesManager.getResForDisObj("NewInterface_SecretShop_Btn") as MovieClip;
            m_btnMessage.buttonMode = true;
            QuestionBtnControl.getInstance().pushDispObj(m_btnMessage,openGuidePanel,true);
         }
         else
         {
            QuestionBtnControl.getInstance().pushDispObj(m_btnMessage,openGuidePanel,true);
         }
      }
      
      public function openGuidePanel() : void
      {
         if(staticCFG.currentFightArea != 0)
         {
            PromptControl.getInstance().autoDestroyText("神秘商人进了一批新的货物");
            return;
         }
         if(m_funcData.isOpen)
         {
            m_guidePanel.show();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("还没开市");
         }
      }
      
      public function openMainPanel() : void
      {
         if(m_funcData.isOpen == false)
         {
            m_funcData.isOpen = true;
         }
         requestMainData();
         m_mainPanel.show();
      }
      
      public function requestMainData() : void
      {
         SecretShopSend.request_mysterious_trader_data();
      }
      
      public function requestRefresh() : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc1_:MallData = null;
         var _loc2_:String = null;
         switch(checkCanRefreshStatus())
         {
            case 0:
               if(SecretShopControl.getInstance().checkLeaveTreasure())
               {
                  SecretShopControl.getInstance().justTalk("亲，你还有珍贵商品没买");
               }
               _loc4_ = StringUtil.format("当前拥有：<font color=\'#009900\'>刷新卷轴x{0}</font>\n\n本次刷新需要:<font color=\'#009900\'>刷新卷轴x{1}</font>",m_funcData.scrollNum,m_funcData.staticNeedCount);
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"喵~",4);
               _loc3_.yesLabel = "确认";
               _loc3_.noLabel = "取消";
               _loc3_.yesCallBack = requestRefreshNow;
               break;
            case 1:
               if(SecretShopControl.getInstance().checkLeaveTreasure())
               {
                  SecretShopControl.getInstance().justTalk("亲，你还有珍贵商品没买");
               }
               _loc1_ = MallDataControl.getInstance().getMallDataByIndex(429);
               _loc2_ = m_funcData.currentNeedCount > 0 ? "\'#ff0000\'" : "\'#009900\'";
               _loc4_ = StringUtil.format("当前拥有：<font color=" + _loc2_ + ">刷新卷轴x{0}</font>\n\n本次刷新需要：<font color=\'#009900\'>刷新卷轴x{1}</font>\n\n是否花费<font color=\'#ff0000\'>{2}银两</font>购买{3}个刷新卷轴？",m_funcData.scrollNum,m_funcData.staticNeedCount,_loc1_.price * m_funcData.currentNeedCount,m_funcData.currentNeedCount);
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"喵~",4);
               _loc3_.yesLabel = "购买并使用";
               _loc3_.noLabel = "取消";
               _loc3_.tipContent = "每天中午12点和傍晚6点固定刷新";
               _loc3_.yesCallBack = requestBuyUse;
         }
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function requestBuyUse() : void
      {
         var _loc1_:MallData = MallDataControl.getInstance().getMallDataByIndex(429);
         if(_loc1_.sellState == 3 && MoneyControl.getInstance().gold < _loc1_.price * m_funcData.currentNeedCount)
         {
            StaticModule.hintTextControl.showMsgById(903);
            return;
         }
         ShopControl.getInstance().afterBuyCallback = afterBuy;
         MallSend.buyItem(0,_loc1_.index,m_funcData.currentNeedCount);
      }
      
      private function requestRefreshNow() : void
      {
         SecretShopSend.request_mysterious_trader_refresh();
      }
      
      private function afterBuy() : void
      {
         SecretShopSend.request_mysterious_trader_refresh();
      }
      
      public function requestShopping(param1:int) : void
      {
         SecretShopSend.request_mysterious_trader_buy(param1);
      }
      
      public function receiveSecretShopData(param1:int, param2:int, param3:int, param4:Array, param5:int) : void
      {
         m_funcData.scrollNum = param1;
         m_funcData.freshTime = param3;
         m_funcData.shopItemArr = param4;
         m_funcData.isProtocal = true;
         m_mainPanel.readyToUpdateWhenMainData();
         showSendRefresh(param5);
      }
      
      public function checkLeaveTreasure() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         _loc2_ = 0;
         while(_loc2_ < m_funcData.shopItemArr.length)
         {
            _loc1_ = m_funcData.shopItemArr[_loc2_] as ShopItem;
            if(_loc1_.buyed == false)
            {
               if(_loc1_.configDataItem.isTreasure)
               {
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      private function checkCanRefreshStatus() : int
      {
         if(m_funcData.currentNeedCount <= 0)
         {
            return 0;
         }
         return 1;
      }
      
      public function justTalk(param1:String) : void
      {
         m_mainPanel.justTalk(param1);
      }
      
      private function checkTimeArea() : int
      {
         return 2;
      }
      
      private function checkNeedRequest() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = GameData.me.id % 8 * 1000;
         _loc2_ = 0;
         while(_loc2_ < m_funcData.requestStamp.length)
         {
            if(DateManage.getInstance().getTime().time >= m_funcData.requestStamp[_loc2_] + _loc1_ && DateManage.getInstance().getTime().time <= m_funcData.requestStamp[_loc2_] + _loc1_ + 5000)
            {
               if(_loc2_ > alreadyRequestArea)
               {
                  alreadyRequestArea = _loc2_;
                  return true;
               }
               return false;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function updateTickCount() : void
      {
         requestMainData();
         if(checkTimeArea() > 0)
         {
            if(m_funcData.isOpen == false)
            {
               requestMainData();
               m_funcData.isOpen = true;
            }
            m_mainPanel.readyToUpdateWhenMainData();
         }
         else if(m_funcData.isOpen == true)
         {
            m_funcData.isOpen = false;
            m_mainPanel.readyToUpdateWhenMainData();
         }
      }
      
      public function getTickCountStr() : String
      {
         var _loc1_:int = DateManage.getInstance().getTodayTimeStamp(12,0,0) / 1000;
         var _loc2_:int = DateManage.getInstance().getTodayTimeStamp(18,0,0) / 1000;
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc3_ == _loc1_ || _loc3_ == _loc2_)
         {
            requestMainData();
         }
         if(_loc3_ < _loc1_)
         {
            return CommonUtils.getChangeTimeFormat(_loc1_ - _loc3_,2);
         }
         if(_loc3_ < _loc2_)
         {
            return CommonUtils.getChangeTimeFormat(_loc2_ - _loc3_,2);
         }
         return "明天凌晨1点";
      }
      
      public function updateMainPanel() : void
      {
         if(m_mainPanel)
         {
            m_mainPanel.readyToUpdateWhenMainData();
         }
      }
      
      private function showSendRefresh(param1:int) : void
      {
         var _loc4_:* = null;
         var _loc2_:* = null;
         var _loc3_:* = null;
      }
      
      private function enterBattle() : void
      {
         SecretShopSend.request_refresh();
      }
   }
}

