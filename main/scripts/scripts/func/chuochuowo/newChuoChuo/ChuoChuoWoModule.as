package func.chuochuowo.newChuoChuo
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigData;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoWoData;
   import func.chuochuowo.newChuoChuo.ui.ChuoChuoWoExchangePanel;
   import func.chuochuowo.newChuoChuo.ui.ChuoChuoWoPanel;
   import func.chuochuowo.newChuoChuo.ui.KaiTongGpPanel;
   import func.chuochuowo.newChuoChuo.ui.ThreeToOnePanel;
   import func.mallActivity.MallActivityControl;
   import func.mallActivity.MallMainViewControl;
   import func.secretShop.SecretShopControl;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import net.protocol.chuochuowo.CallbackReceiver;
   import net.protocol.chuochuowo.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   
   public class ChuoChuoWoModule
   {
      
      private static var g_instance:ChuoChuoWoModule;
      
      public static const AVATAR_ENBALE_NUM:int = 4;
      
      public static const PER_COST:int = 800;
      
      private var m_funcData:ChuoChuoWoData;
      
      private var m_panel:ChuoChuoWoPanel;
      
      private var requestScratchLock:Boolean = false;
      
      private var m_currentChuoChuoUIId:int;
      
      private var m_scratchAvatarIdQueue:Array = [];
      
      private var m_exchangePanel:ChuoChuoWoExchangePanel;
      
      private var m_threeToOnePanel:ThreeToOnePanel;
      
      private var m_kaiTongGpPanel:KaiTongGpPanel;
      
      private var m_currentGunzi:int;
      
      public var m_tenClick:Boolean;
      
      private var m_discountItem:int;
      
      private var m_discountCount:int = 0;
      
      private var m_exchangeArr:Array = [];
      
      private var m_avatarIconIdDic:Dictionary = new Dictionary();
      
      private var m_soulHeadArr:Array;
      
      private var m_isWithoutServer:Boolean;
      
      private var m_avatarPosDic:Dictionary = new Dictionary();
      
      private var m_currentProp:PropBaseData;
      
      private var m_copyGotArr:Array;
      
      private var avatarId:int;
      
      public var isFalseCoupon:Boolean = false;
      
      public function ChuoChuoWoModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         CallbackReceiver.initRegisters();
         this.m_funcData = new ChuoChuoWoData();
         m_panel = new ChuoChuoWoPanel();
         m_exchangePanel = new ChuoChuoWoExchangePanel();
         m_threeToOnePanel = new ThreeToOnePanel();
      }
      
      public static function getInstance() : ChuoChuoWoModule
      {
         if(!g_instance)
         {
            g_instance = new ChuoChuoWoModule();
         }
         return g_instance;
      }
      
      public function set exchangeArr(param1:Array) : void
      {
         m_exchangeArr = param1;
      }
      
      public function get exchangeArr() : Array
      {
         return m_exchangeArr;
      }
      
      public function set discountItem(param1:int) : void
      {
         m_discountItem = param1;
      }
      
      public function get discountItem() : int
      {
         return m_discountItem;
      }
      
      public function set discountCount(param1:int) : void
      {
         m_discountCount = param1;
      }
      
      public function get discountCount() : int
      {
         return m_discountCount;
      }
      
      public function get currentGunzi() : int
      {
         return m_currentGunzi;
      }
      
      public function set currentGunzi(param1:int) : void
      {
         m_currentGunzi = param1;
         if(this.m_panel)
         {
            this.m_panel.setGunzi(m_currentGunzi);
         }
      }
      
      public function get funcData() : ChuoChuoWoData
      {
         return m_funcData;
      }
      
      public function getIconId(param1:int) : int
      {
         return ChuoChuoWoCfg.ICON_ARR[param1 - 1];
      }
      
      public function checkConditionMatch(param1:int, param2:Array) : Boolean
      {
         return ChuoChuoConfigData.getInstance().getDataItem(param1).exchangeCondition.checkIsMatch(param2);
      }
      
      public function getConditionAvatarNum(param1:int) : int
      {
         return ChuoChuoConfigData.getInstance().getDataItem(param1).exchangeCondition.avatarNum;
      }
      
      public function playGameWithoutServer() : void
      {
         m_isWithoutServer = true;
         this.openPanel();
      }
      
      public function openPanel() : void
      {
         this.requestChuoChuoWoData();
         if(!m_panel)
         {
            m_panel = new ChuoChuoWoPanel();
         }
         this.m_panel.show();
         this.onTimeOut();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function pushAvatarPos(param1:int, param2:Point) : void
      {
         m_avatarPosDic[param1] = param2;
      }
      
      public function requestChuoChuoWoData() : void
      {
         Send.requestScratchData();
      }
      
      public function receiveChuoChuoWoData(param1:int, param2:int, param3:int, param4:Array, param5:Dictionary, param6:Dictionary) : void
      {
         this.m_funcData.payed = param1;
         this.m_funcData.charge = param2;
         this.m_funcData.timeSpecialExchange = param3 / 800;
         this.m_funcData.leaveTime = param4;
         this.m_funcData.avatarGotDic = param5;
         this.m_funcData.exchangeTimeDic = param6;
         this.m_funcData.leaveTimeSpecialExchange = param1 / 800 - param3 / 800;
         if(m_panel)
         {
            this.m_panel.readyToUpdateWhenMainData();
         }
         SecretShopControl.getInstance().updateMainPanel();
         MallActivityControl.getInstance().refresh();
      }
      
      public function guangBoMessage(param1:int) : void
      {
         var _loc2_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = 3701;
               break;
            case 1:
               _loc2_ = 3702;
               break;
            case 2:
               _loc2_ = 3703;
               break;
            case 3:
               _loc2_ = 3704;
         }
      }
      
      public function receiveScratchSoul(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         switch(param1)
         {
            case 0:
               PromptControl.getInstance().debugText("成功摇铃");
               _loc3_ = m_scratchAvatarIdQueue.shift();
               m_panel.afterChuoChuo(_loc3_,param2);
               break;
            case 1:
               PromptControl.getInstance().debugText("剩余次数不够了");
               break;
            case 2:
               PromptControl.getInstance().debugText("摇铃数到最大值了");
         }
      }
      
      public function requestScratchSoul(param1:Array) : void
      {
         m_scratchAvatarIdQueue = param1;
         if(m_isWithoutServer)
         {
            this.receiveScratchSoul(0,1 + int(ChuoChuoWoCfg.ICON_ARR.length * Math.random()));
         }
         else
         {
            Send.requesetScratchSoul(m_currentGunzi + 1,param1.length);
         }
      }
      
      public function requestTreasure(param1:int = 1) : void
      {
         Send.requesetScratchSoul(param1);
      }
      
      private function onTimeOut() : void
      {
         requestScratchLock = false;
      }
      
      public function requestExchangeSpecial(param1:int) : void
      {
         Send.requesetScratchSunce(param1);
      }
      
      public function requestScratchExchange(param1:int, param2:Array, param3:int = 0, param4:PropBaseData = null) : void
      {
         m_currentProp = param4;
         Send.requesetScratchExchange(param1,param2,param3,m_discountItem);
      }
      
      public function getHolderNum(param1:int) : int
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            return m_exchangePanel.getHolderNum(param1);
         }
         return 0;
      }
      
      public function getEndPoint(param1:int) : Point
      {
         return m_avatarPosDic[param1] as Point;
      }
      
      public function getAvatarNum(param1:int) : int
      {
         if(m_funcData.avatarGotDic[param1])
         {
            return m_funcData.avatarGotDic[param1];
         }
         return 0;
      }
      
      public function getTempAvatarNum(param1:int) : int
      {
         if(m_copyGotArr[param1])
         {
            return int(m_copyGotArr[param1]);
         }
         return 0;
      }
      
      public function setTempAvatarNum(param1:int, param2:int) : void
      {
         if(param2 == 0 && getTempAvatarNum(param1) == 1 || param2 == 1 && getTempAvatarNum(param1) == 0)
         {
            m_copyGotArr[param1] = param2;
            updateTheTempGotGrid(param1);
         }
         updateExchangeBtn();
      }
      
      public function updateExchangeBtn() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.updateBtn();
         }
      }
      
      public function getCurrentAvatarNumCanGet() : int
      {
         var _loc4_:int = m_funcData.timeSpecialExchange;
         var _loc1_:int = m_funcData.charge / 800;
         var _loc2_:int = 4 - _loc4_;
         var _loc5_:int = _loc1_ - _loc4_;
         return _loc5_ < _loc2_ ? _loc5_ : _loc2_;
      }
      
      public function isHaveRedPoint() : Boolean
      {
         var _loc2_:int = m_funcData.timeSpecialExchange;
         var _loc1_:int = m_funcData.charge / 800;
         if(_loc1_ > _loc2_ && _loc2_ < 4)
         {
            return true;
         }
         return false;
      }
      
      public function wantLiuShanAvatar() : void
      {
         var _loc6_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc4_:int = ChuoChuoWoModule.getInstance().funcData.timeSpecialExchange;
         var _loc2_:int = ChuoChuoWoModule.getInstance().funcData.charge;
         var _loc1_:int = 4 - _loc4_;
         var _loc3_:int = getCurrentAvatarNumCanGet();
         if(_loc2_ < 800 || _loc1_ != 0 && _loc3_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("充值可获得圣诞树");
            openGpKaiTongPanel();
         }
         else if(_loc1_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("你已经领完四个圣诞树了");
         }
         else
         {
            _loc6_ = "确认领取圣诞树 " + _loc3_ + " 个？";
            _loc5_ = new PromptMsgCanCallBack(_loc6_,"提示",4);
            _loc5_.yesLabel = "确认";
            _loc5_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc5_);
            _loc5_.yesCallBack = onYes;
         }
      }
      
      public function openGpKaiTongPanel() : void
      {
         var _loc1_:int = ChuoChuoWoModule.getInstance().funcData.timeSpecialExchange;
         if(!m_kaiTongGpPanel)
         {
            m_kaiTongGpPanel = new KaiTongGpPanel();
         }
         this.m_kaiTongGpPanel.show();
         this.m_kaiTongGpPanel.move(360,140);
      }
      
      private function onYes() : void
      {
         var _loc1_:int = getCurrentAvatarNumCanGet();
         requestLiushan(_loc1_);
      }
      
      public function requestLiushan(param1:int) : void
      {
         Send.requesetScratchSunce(param1);
      }
      
      public function lockStatus(param1:Boolean = false) : void
      {
         requestScratchLock = param1;
      }
      
      public function getTenOnKeyCount() : int
      {
         return m_funcData.tenOnKeyCount();
      }
      
      public function checkCanChuo(param1:int = 1) : Boolean
      {
         if(requestScratchLock)
         {
            PromptControl.getInstance().autoDestroyText("开得太快了");
            return false;
         }
         if(m_funcData.checkLeaveTime(param1) == false)
         {
            return false;
         }
         return true;
      }
      
      public function liushanSuccess() : void
      {
         updateTheGotGrid(1);
      }
      
      public function updateTheGotGrid(param1:int = -1) : void
      {
         var _loc2_:int = 0;
         if(m_panel && m_panel.isPopUp)
         {
            if(param1 == -1)
            {
               _loc2_ = 1;
               while(_loc2_ <= ChuoChuoWoCfg.ICON_ARR.length)
               {
                  m_panel.updateShineGrid(_loc2_);
                  _loc2_++;
               }
            }
            else
            {
               m_panel.updateShineGrid(param1);
            }
         }
      }
      
      public function getResetItemBitmap(param1:int) : ResetBitmap
      {
         var _loc2_:ResetBitmap = new ResetBitmap(GameData.g_propList.getProp(param1).icon);
         _loc2_.x = 12;
         _loc2_.y = 10;
         return _loc2_;
      }
      
      public function getResetBitmap(param1:int, param2:int = 0, param3:int = 0) : ResetBitmap
      {
         var _loc5_:int = int(ChuoChuoWoCfg.ICON_ARR[param1 - 1]);
         var _loc6_:String = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc5_);
         var _loc4_:ResetBitmap = new ResetBitmap(_loc6_);
         _loc4_.x = param2;
         _loc4_.y = param3;
         return _loc4_;
      }
      
      public function checkGunziEnable(param1:int = -1) : Boolean
      {
         if(param1 == -1)
         {
            param1 = m_currentGunzi;
         }
         if(m_funcData.leaveTime[param1] > 0)
         {
            return true;
         }
         return false;
      }
      
      public function copyGotAvatarArr() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = 1;
         while(_loc1_ <= 10)
         {
            if(m_funcData.avatarGotDic[_loc1_])
            {
               _loc2_[_loc1_] = m_funcData.avatarGotDic[_loc1_];
            }
            else
            {
               _loc2_[_loc1_] = 0;
            }
            _loc1_++;
         }
         m_copyGotArr = _loc2_;
         return m_copyGotArr;
      }
      
      public function alertPanel() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(m_funcData.checkLeaveTime() == false)
         {
            if(m_currentGunzi == 0)
            {
               _loc2_ = "当前次数不足";
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4,onShop);
               _loc1_.yesLabel = "商城逛逛";
               _loc1_.noLabel = "取消";
               _loc1_.tipContent = "每消费30元宝可获得1个金锤子";
            }
            else
            {
               _loc2_ = "当前次数不足";
               _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4,gotoPass);
               _loc1_.yesLabel = "现在就去";
               _loc1_.noLabel = "取消";
               _loc1_.tipContent = "可在【双相归一】活动中获得银锤子";
            }
            PromptWindowControl.getInstance().prompt(_loc1_);
            return false;
         }
         return true;
      }
      
      private function gotoPass() : void
      {
         ZhenZhangLiaoControl.getInstance().openPanelByPage(3);
         ChuoChuoWoModule.getInstance().closePanel();
      }
      
      private function onShop() : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      public function openExchangePanel(param1:int) : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new ChuoChuoWoExchangePanel();
         }
         this.m_exchangePanel.exchangeId = param1;
         this.m_exchangePanel.show();
      }
      
      public function getExchangeId() : int
      {
         if(this.m_exchangePanel)
         {
            return this.m_exchangePanel.exchangeId;
         }
         return 0;
      }
      
      public function setExchangeAvatar(param1:int, param2:int = 0) : void
      {
         avatarId = param1;
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.setExchangeAvatar(param1,param2);
         }
         if(avatarId > 10)
         {
            isFalseCoupon = true;
         }
      }
      
      public function updateTheTempGotGrid(param1:int = -1) : void
      {
         var _loc2_:int = 0;
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            if(param1 == -1)
            {
               _loc2_ = 1;
               while(_loc2_ <= ChuoChuoWoCfg.ICON_ARR.length)
               {
                  m_exchangePanel.updateTempGotGrid(_loc2_);
                  _loc2_++;
               }
            }
            else
            {
               m_exchangePanel.updateTempGotGrid(param1);
            }
         }
      }
      
      public function openThreeToOnePanel() : void
      {
         if(!m_threeToOnePanel)
         {
            m_threeToOnePanel = new ThreeToOnePanel();
         }
         this.m_threeToOnePanel.show();
      }
      
      public function afterSelect(param1:int, param2:PropBaseData) : void
      {
         requestScratchExchange(2,[1,1,1],param1,param2);
      }
      
      public function exchangeSuccess() : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         updateTheGotGrid();
         copyGotAvatarArr();
         var _loc1_:int = m_exchangePanel.exchangeId;
         _loc2_ = ChuoChuoConfigData.getInstance().getDataItem(_loc1_).prop.name;
         _loc3_ = int(ChuoChuoConfigData.getInstance().getDataItem(_loc1_).prop.curHeapNum);
         if(_loc3_ <= 0)
         {
            _loc3_ = 1;
         }
         PromptControl.getInstance().autoDestroyText("恭喜你获得 ：" + _loc2_ + " x" + _loc3_);
         guangBoMessage(m_exchangePanel.exchangeId);
         updateTheTempGotGrid();
         updateExchangeBtn();
         updateExchangeAvatar();
      }
      
      private function updateExchangeAvatar() : void
      {
         if(m_exchangePanel && m_exchangePanel.isPopUp)
         {
            m_exchangePanel.updateExchangeAvatar();
         }
      }
      
      public function closeThreeToOne() : void
      {
         if(m_threeToOnePanel && m_threeToOnePanel.isPopUp)
         {
            m_threeToOnePanel.hide();
         }
      }
      
      public function chooseOtherGunzi() : void
      {
         currentGunzi = 1 - currentGunzi;
         this.m_panel.setGunzi(m_currentGunzi);
      }
   }
}

