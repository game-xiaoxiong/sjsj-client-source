package func.theRevenant
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.skill.HitTestCampManage;
   import func.desperatePass.DesperatePassControl;
   import func.desperatePass.DesperatePassSend;
   import func.luckySoul.protocal.LuckySoulSend;
   import func.theRevenant.help.TheRevenantHelp;
   import func.theRevenant.help.TheRevenantItemData;
   import func.theRevenant.share.TheRevenantShare;
   import func.theRevenant.shop.TheRevenantExchangePanel;
   import func.theRevenant.shop.TheRevenantShop;
   import newFunc.iceCreamParty.IceCreamPartyControl;
   import newFunc.iceCreamParty.IceCreamPartySend;
   import ui.topButton.TopButtonControl;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class TheRevenantControl implements ITween
   {
      
      private static var m_instance:TheRevenantControl;
      
      public var m_helpItemList:Vector.<TheRevenantItemData>;
      
      public var m_helpState:int = 1;
      
      public var statusEndTime:int;
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      private var m_panel:TheRevenantPanel;
      
      private var m_shopPanel:TheRevenantShop;
      
      private var m_shopEvent:String;
      
      private var m_sharePanel:TheRevenantShare;
      
      public var _selectId:int = 0;
      
      private var m_helpPanel:TheRevenantHelp;
      
      private var m_exchangePanel:TheRevenantExchangePanel;
      
      public var m_materialList:Array = [];
      
      public var m_exchangeList:Array = [];
      
      public var m_FindList:Array = [];
      
      public var m_shareFriendList:Array = [];
      
      public var m_shareMyList:Array = [];
      
      public var m_rankList:Array = [];
      
      public var m_friendList:Array = [];
      
      public var m_fightCount:int;
      
      public var m_fightOtherCount:int;
      
      public var m_currentBossData:Array = [];
      
      public var m_myRankScore:int;
      
      public var m_myWinCount:int;
      
      public var m_urProtect:int;
      
      private var m_deltaTime:int = 0;
      
      public var m_passTotalTime:int;
      
      public var g_exchangeArr:Array;
      
      public var g_bossArr:Array;
      
      public function TheRevenantControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw "单例";
         }
         this.initBossConfig();
      }
      
      public static function getInstance() : TheRevenantControl
      {
         if(!m_instance)
         {
            m_instance = new TheRevenantControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new TheRevenantPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         TheRevenantSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(3 - this.m_fightCount > 0)
         {
            if(this.m_currentBossData.length > 0 && this.m_currentBossData[0] != 0)
            {
               _loc2_ = 1;
            }
         }
         else
         {
            _loc2_ = 0;
         }
         if(3 - m_fightOtherCount > 0)
         {
            if(this.m_FindList.length > 0)
            {
               if(this.m_FindList.length > 3 - m_fightOtherCount)
               {
                  _loc1_ = 3 - this.m_fightOtherCount;
               }
               else
               {
                  _loc1_ = int(this.m_FindList.length);
               }
            }
         }
         else
         {
            _loc1_ = 0;
         }
         _loc3_ = _loc2_ + _loc1_;
      }
      
      public function closePanel() : void
      {
         if(m_panel)
         {
            m_panel.hide();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function openShopPanel(param1:String) : void
      {
         this.initConfig(param1);
         if(m_shopPanel && m_shopEvent != param1)
         {
            m_shopPanel.hide();
            m_shopPanel = null;
         }
         if(!m_shopPanel)
         {
            m_shopPanel = new TheRevenantShop();
         }
         m_shopEvent = param1;
         this.getResourceByEvent(param1);
         if(!m_shopPanel.isPopUp)
         {
            m_shopPanel.show();
         }
         this.getRequestSendDataByEvent(param1);
      }
      
      private function getResourceByEvent(param1:String) : void
      {
         switch(param1)
         {
            case "WILD_HUNTER":
               m_shopPanel.setResource("TheRevenantPanel","SJ_TheRevenantPanel_Shop",param1,23065);
               break;
            case "DESPERATE_PASS":
               m_shopPanel.setResource("DesperatePassPanel","SJ_DesperatePass_Shop",param1,23094);
               break;
            case "LOTTERY":
               m_shopPanel.setResource("SeaPickBottle","SJ_SeaPickBottleExchange_Shop",param1,23171);
               break;
            case "MONOPOLY":
               m_shopPanel.setResource("IceCreamPartyPanel","IceCreamPartyPanel_Shop",param1,23189);
         }
      }
      
      private function getRequestSendDataByEvent(param1:String) : void
      {
         switch(param1)
         {
            case "WILD_HUNTER":
               TheRevenantSend.requestAllData();
               break;
            case "DESPERATE_PASS":
               DesperatePassSend.requestAllData();
               break;
            case "MONOPOLY":
               IceCreamPartySend.requestMonopolyData();
         }
      }
      
      public function getRequestSendByEvent(param1:String, param2:int, param3:int) : void
      {
         switch(param1)
         {
            case "WILD_HUNTER":
               TheRevenantSend.requestExchange(param2,param3);
               break;
            case "DESPERATE_PASS":
               DesperatePassSend.requestExchangeById(param2,param3);
               break;
            case "LOTTERY":
               LuckySoulSend.requestExchange(param2,param3);
               break;
            case "MONOPOLY":
               IceCreamPartySend.requestMonopolyExch(param2,param3);
         }
      }
      
      public function updateShop(param1:int) : void
      {
         if(m_shopPanel)
         {
            m_shopPanel.setData(param1);
         }
      }
      
      public function getEventExchangeList(param1:String) : Array
      {
         var _loc2_:Array = [];
         switch(param1)
         {
            case "WILD_HUNTER":
               _loc2_ = TheRevenantControl.getInstance().m_exchangeList;
               break;
            case "DESPERATE_PASS":
               _loc2_ = DesperatePassControl.getInstance().m_exchangeList;
               break;
            case "LOTTERY":
               _loc2_ = LuckySoulControl.getInstance().m_exchangeList;
               break;
            case "MONOPOLY":
               _loc2_ = IceCreamPartyControl.getInstance().m_exchangeList;
         }
         return _loc2_;
      }
      
      public function openSharePanel() : void
      {
         if(!m_sharePanel)
         {
            m_sharePanel = new TheRevenantShare();
         }
         if(!m_sharePanel.isPopUp)
         {
            m_sharePanel.show();
         }
         TheRevenantSend.requestFriendListData();
      }
      
      public function updateShare() : void
      {
         if(m_sharePanel)
         {
            m_sharePanel.update();
         }
      }
      
      public function setSelectId(param1:int) : void
      {
         _selectId = param1;
         this.updateShare();
      }
      
      public function openHelpPanel() : void
      {
         if(!m_helpPanel)
         {
            m_helpPanel = new TheRevenantHelp();
         }
         if(!m_helpPanel.isPopUp)
         {
            m_helpPanel.show();
         }
         TheRevenantSend.requestHelpData();
      }
      
      public function updateHelp() : void
      {
         if(m_helpPanel)
         {
            m_helpPanel.update();
         }
      }
      
      public function openExchangeTheRevenantPanel(param1:String, param2:Object, param3:int) : void
      {
         if(!m_exchangePanel)
         {
            m_exchangePanel = new TheRevenantExchangePanel();
         }
         m_exchangePanel.setData(param1,param2,param3);
         if(!m_exchangePanel.isPopUp)
         {
            m_exchangePanel.show();
         }
      }
      
      public function getEventMaterialOwn(param1:String) : int
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case "WILD_HUNTER":
               _loc2_ = this.getMaterialNum(3);
               break;
            case "DESPERATE_PASS":
               _loc2_ = DesperatePassControl.getInstance().m_materialCount;
               break;
            case "LOTTERY":
               _loc2_ = int(LuckySoulControl.getInstance().m_materialNum);
               break;
            case "MONOPOLY":
               _loc2_ = IceCreamPartyControl.getInstance().m_cakeNum;
         }
         return _loc2_;
      }
      
      public function parseToTheRevenantHelpItem(param1:int = 1) : void
      {
         var _loc2_:TheRevenantItemData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         m_helpItemList = new Vector.<TheRevenantItemData>();
         if(param1 == 1)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_shareFriendList.length)
            {
               _loc2_ = new TheRevenantItemData();
               _loc2_.bossId = m_shareFriendList[_loc3_][0];
               _loc2_.playerName = m_shareFriendList[_loc3_][1];
               _loc2_.dmg = m_shareFriendList[_loc3_][2];
               _loc2_.runTime = m_shareFriendList[_loc3_][3];
               _loc2_.score = m_shareFriendList[_loc3_][4];
               _loc2_.state = m_shareFriendList[_loc3_][5];
               m_helpItemList.push(_loc2_);
               _loc3_++;
            }
         }
         if(param1 == 2)
         {
            _loc3_ = 0;
            while(_loc3_ < this.m_shareMyList.length)
            {
               _loc2_ = new TheRevenantItemData();
               _loc2_.bossId = m_shareMyList[_loc3_][0];
               _loc2_.playerName = m_shareMyList[_loc3_][1];
               _loc2_.dmg = m_shareMyList[_loc3_][2];
               _loc2_.runTime = m_shareMyList[_loc3_][3];
               _loc2_.score = m_shareMyList[_loc3_][4];
               _loc2_.state = m_shareMyList[_loc3_][5];
               m_helpItemList.push(_loc2_);
               _loc3_++;
            }
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc8_:Boolean = false;
         m_deltaTime += param1;
         frameCount = frameCount + 1;
         if(!HitTestCampManage.getCompanionMap(1))
         {
            return;
         }
         frameTime += 33;
         if(frameTime >= 1000 || !needWait)
         {
            frameTime = 0;
            if(m_deltaTime >= 1000)
            {
               _loc9_ = DateManage.getInstance().getTime().time / 1000;
               if(m_currentBossData != null)
               {
                  _loc6_ = int(m_currentBossData[3]);
                  _loc2_ = _loc6_ > 0 && _loc6_ > _loc9_;
                  if(_loc6_ > 0 && _loc6_ - _loc9_ <= 0)
                  {
                     TheRevenantSend.requestAllData();
                  }
               }
               _loc5_ = 0;
               while(_loc5_ < this.m_FindList.length)
               {
                  _loc4_ = int(this.m_FindList[_loc5_][4]);
                  _loc7_ = _loc4_ - _loc9_;
                  if(_loc7_ <= 0)
                  {
                     _loc3_ = true;
                  }
                  _loc5_++;
               }
               if(this.m_panel && this.m_panel.isPopUp && (_loc2_ || !_loc3_))
               {
                  this.m_panel.update();
               }
               if(this.m_panel && this.m_panel.isPopUp && _loc3_)
               {
                  TheRevenantSend.requestAllData();
               }
               if(this.m_helpPanel && this.m_helpPanel.isPopUp && _loc8_)
               {
                  this.m_helpPanel.update();
               }
               m_deltaTime = 0;
            }
         }
      }
      
      public function sortFriendList() : void
      {
         this.m_friendList.sort(compareTask);
         this.updateShare();
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         var _loc4_:int = this.checkStatus(param1);
         var _loc3_:int = this.checkStatus(param2);
         if(_loc4_ == _loc3_)
         {
            return param2[1] - param1[1];
         }
         return _loc4_ - _loc3_;
      }
      
      public function checkStatus(param1:Array) : int
      {
         var _loc2_:int = 0;
         if(param1[5] == 1)
         {
            _loc2_ = 2;
         }
         else if(param1[4] == 1)
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = 1;
         }
         return _loc2_;
      }
      
      private function initConfig(param1:String) : void
      {
         var _loc2_:Object = null;
         switch(param1)
         {
            case "WILD_HUNTER":
               _loc2_ = Global.g_ResourcesManager.getResXMLObject("propWildHunterExch");
               break;
            case "DESPERATE_PASS":
               _loc2_ = Global.g_ResourcesManager.getResXMLObject("propDesperatePassExch");
               break;
            case "LOTTERY":
               _loc2_ = Global.g_ResourcesManager.getResXMLObject("propLotteryExch");
               break;
            case "MONOPOLY":
               _loc2_ = Global.g_ResourcesManager.getResXMLObject("propMonopolyExch");
         }
         g_exchangeArr = [];
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               g_exchangeArr.push(_loc3_);
            }
         }
      }
      
      public function getExchangeDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function initBossConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWildHunterBoss");
         g_bossArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_bossArr.push(_loc2_);
            }
         }
      }
      
      public function getBossDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_bossArr)
         {
            initBossConfig();
         }
         for each(var _loc2_:Object in g_bossArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return undefined;
      }
      
      public function getMaterialNum(param1:int) : int
      {
         var _loc5_:int = 0;
         var _loc2_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("WILD_HUNTER");
         var _loc4_:Array = StringUtil.extractStringToNumberArray(_loc2_["Param2"]);
         var _loc3_:Array = this.m_materialList;
         if(_loc3_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               if(_loc3_[_loc5_][0] == _loc4_[param1 - 1])
               {
                  return int(_loc3_[_loc5_][1]);
               }
               _loc5_++;
            }
         }
         return 0;
      }
   }
}

