package func.kongmingLatern
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.anniversary2.Anniversary2Controller;
   import func.kongmingLatern.data.KongmingAllData;
   import func.kongmingLatern.data.KongmingWishData;
   import func.kongmingLatern.panel.KongmingLaternPanel;
   import func.kongmingLatern.panel.choose.KongmingLaternChoosePanel;
   import func.kongmingLatern.protocal.KongmingCallback;
   import func.kongmingLatern.protocal.KongmingSend;
   import net.protocol.chat.Send;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class KongmingLaternControl
   {
      
      private static var g_instance:KongmingLaternControl;
      
      private var m_panel:KongmingLaternPanel;
      
      private var m_choosePanel:KongmingLaternChoosePanel;
      
      private var m_config:Array;
      
      private var m_configById:Array;
      
      private var m_config2ById:Array;
      
      private var m_allData:KongmingAllData;
      
      public function KongmingLaternControl()
      {
         super();
         m_allData = new KongmingAllData();
         KongmingCallback.initRegesters();
         KongmingSend.requestAllData();
      }
      
      public static function getInstance() : KongmingLaternControl
      {
         if(!g_instance)
         {
            g_instance = new KongmingLaternControl();
         }
         return g_instance;
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         if(!m_panel)
         {
            m_panel = new KongmingLaternPanel(param1);
         }
      }
      
      public function refreshCurPage() : void
      {
         if(m_panel)
         {
            m_panel.refresh();
         }
      }
      
      public function addInit() : void
      {
         if(m_panel)
         {
            m_panel.addInit();
            KongmingSend.requestAllData();
         }
      }
      
      public function removeInit() : void
      {
         if(m_panel)
         {
            m_panel.removeInit();
         }
      }
      
      public function openToPage(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.openToPage(param1);
         }
      }
      
      public function openChoosePanel(param1:int) : void
      {
         if(!m_choosePanel)
         {
            m_choosePanel = new KongmingLaternChoosePanel();
         }
         m_choosePanel.openToType(param1);
         PopUpControl.centerPopUp(m_choosePanel);
      }
      
      public function closeChoosePanel() : void
      {
         if(m_choosePanel)
         {
            m_choosePanel.hide();
         }
      }
      
      public function openKongmingLaternPage() : void
      {
         Anniversary2Controller.instance.openToPage(2);
      }
      
      public function closeKongmingLaternPage() : void
      {
      }
      
      private function initConfig() : void
      {
         var _loc2_:KongmingWishData = null;
         m_config = [];
         m_configById = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propKongmingLatern");
         for each(var _loc3_:Object in _loc1_)
         {
            if(!(_loc3_ is String))
            {
               _loc2_ = new KongmingWishData();
               _loc2_.wishId = _loc3_.WishId;
               _loc2_.itemList = StringUtil.extractStringToArrayInArray(_loc3_.Reward);
               _loc2_.maxCount = _loc3_.MaxCount;
               _loc2_.priority = _loc3_.Priority;
               _loc2_.type = _loc3_.Type;
               m_configById[_loc2_.wishId] = _loc2_;
               if(!m_config[_loc2_.type])
               {
                  m_config[_loc2_.type] = [];
               }
               m_config[_loc2_.type].push(_loc2_);
            }
         }
         for each(var _loc4_:Array in m_config)
         {
            _loc4_.sortOn("priority",16);
         }
      }
      
      public function getWishDataById(param1:int) : KongmingWishData
      {
         if(!m_configById)
         {
            this.initConfig();
         }
         return m_configById[param1];
      }
      
      public function getWishDataGroup(param1:int) : Array
      {
         if(!m_config)
         {
            this.initConfig();
         }
         return m_config[param1];
      }
      
      private function initConfig2() : void
      {
         var _loc2_:KongmingWishData = null;
         m_config2ById = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propKongmingLaternB");
         for each(var _loc3_:Object in _loc1_)
         {
            if(!(_loc3_ is String))
            {
               _loc2_ = new KongmingWishData();
               _loc2_.wishId = _loc3_.WishId;
               _loc2_.itemList = StringUtil.extractStringToArrayInArray(_loc3_.Reward);
               _loc2_.maxCount = _loc3_.MaxCount;
               _loc2_.priority = _loc3_.Priority;
               _loc2_.type = _loc3_.Type;
               m_config2ById[_loc2_.wishId] = _loc2_;
            }
         }
      }
      
      public function getWishData2ById(param1:int) : KongmingWishData
      {
         if(!m_config2ById)
         {
            this.initConfig2();
         }
         return m_config2ById[param1];
      }
      
      public function get allData() : KongmingAllData
      {
         return m_allData;
      }
      
      public function chooseItem(param1:KongmingWishData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         m_allData.chooseData = param1;
         if(m_allData.fireCount >= 1 && CommonUtils.checkBagEnoughWithId([[30151,1]],false))
         {
            _loc4_ = DateManage.getInstance().getTime().time / 1000;
            if(_loc4_ >= m_allData.nextWishTimeStamp)
            {
               _loc3_ = "是否要用1个许愿牌去许愿？";
               _loc2_ = new PromptMsgCanCallBack(_loc3_,"猫猫神的指引",3,flyALatern);
               _loc2_.yesLabel = "去许愿";
               _loc2_.tipContent = "当前拥有许愿牌数：" + m_allData.fireCount;
               PromptWindowControl.getInstance().prompt(_loc2_);
            }
         }
         this.closeChoosePanel();
         this.refreshCurPage();
      }
      
      private function flyALatern() : void
      {
         KongmingSend.flyALatern(m_allData.chooseData.wishId);
      }
      
      public function getRewardSuccess() : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:ChatGoods = null;
         PromptControl.getInstance().autoDestroyText("领取成功");
         var _loc1_:KongmingWishData = this.getWishDataById(m_allData.lastRealActWishId);
         if(_loc1_)
         {
            _loc3_ = GameData.g_propList.getProp(_loc1_.itemList[0][0]);
            _loc2_ = new ChatGoods();
            _loc2_.putPlayer(1,GameData.me);
            _loc2_.putStr(2,_loc3_.name);
            Send.sendTextMsgItems(9,4041,_loc2_);
         }
      }
   }
}

