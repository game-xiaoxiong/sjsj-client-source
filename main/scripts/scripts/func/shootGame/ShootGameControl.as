package func.shootGame
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import func.rewardBubble.RewardBubbleControl;
   import func.shootGame.data.ShootGameConfigData;
   import func.shootGame.data.ShootGameConfigDataItem;
   import func.shootGame.data.ShootGameData;
   import func.shootGame.protocal.ShootGameSend;
   import func.shootGame.ui.ShootGameBuyPanel;
   import func.shootGame.ui.ShootGameExchangePanel;
   import func.shootGame.ui.ShootGameHelpPanel;
   import func.shootGame.ui.ShootGamePanel;
   import func.shootGame.ui.ShootGameShopPanel;
   import net.protocol.chat.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class ShootGameControl
   {
      
      private static var g_instance:ShootGameControl;
      
      public static const PANEL_MAIN:int = 1;
      
      public static const PANEL_BUY:int = 2;
      
      public static const SEX:int = 6;
      
      public static const CLOTH_HEAD:int = 21;
      
      public static const CLOTH_BODY:int = 22;
      
      public static const CLOTH_WEAPON:int = 23;
      
      public static const CLOTH_BACK:int = 24;
      
      public static const CLOTH_FACE:int = 41;
      
      public static const CLOTH_TROUSERS:int = 42;
      
      public static const CLOTH_SHOES:int = 43;
      
      public static const CLOTH_BACKGROUND:int = 44;
      
      public static const ANIMATION_AIM:String = "ShootGame_Animation_Aim";
      
      public static const ANIMATION_TALK:String = "ShootGame_Animation_Talk";
      
      public static const HEAD_INDEX_ARR:Array = [1,2,3,4,5,6,7,8,9,10,11,12];
      
      private var m_currentHeadIndex:Array;
      
      private var m_funcData:ShootGameData;
      
      private var m_panelDic:Dictionary;
      
      public var HIDE_MSG:Boolean = false;
      
      private var m_shootExchangePanel:ShootGameExchangePanel;
      
      private var m_shootShopPanel:ShootGameShopPanel;
      
      private var m_shootHelpPanel:ShootGameHelpPanel;
      
      public var rankList:Array = [];
      
      private var m_animationDic:Dictionary;
      
      public var requestType:int = 1;
      
      public var rewardList:Array = [];
      
      public var rateData:Array;
      
      public var m_exchangeArr:Array = [];
      
      private var g_exchangeArr:Array;
      
      public function ShootGameControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_animationDic = new Dictionary();
         m_funcData = new ShootGameData();
         m_currentHeadIndex = HEAD_INDEX_ARR.concat();
         this.initCFG();
         this.initConfig();
      }
      
      public static function getInstance() : ShootGameControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new ShootGameControl();
         return g_instance;
      }
      
      public function get currentHeadIndex() : Array
      {
         return m_currentHeadIndex;
      }
      
      public function get funcData() : ShootGameData
      {
         return m_funcData;
      }
      
      public function getPanel(param1:int) : CommonWindow
      {
         if(m_panelDic == null)
         {
            m_panelDic = new Dictionary();
         }
         if(m_panelDic[param1] == null)
         {
            switch(param1 - 1)
            {
               case 0:
                  m_panelDic[param1] = new ShootGamePanel();
                  break;
               default:
                  m_panelDic[param1] = new ShootGameBuyPanel();
            }
         }
         return m_panelDic[param1];
      }
      
      public function openPanel(param1:int = 1) : void
      {
         getPanel(param1).show();
         ShootGameSend.request_shoot_data();
         ShootGameSend.request_shoot_reward_record();
      }
      
      public function updatePanel(param1:int) : void
      {
         getPanel(param1).readyToUpdateWhenMainData();
      }
      
      public function openShootExchangePanel(param1:int, param2:int, param3:Array, param4:Array, param5:int, param6:int) : void
      {
         if(!m_shootExchangePanel)
         {
            m_shootExchangePanel = new ShootGameExchangePanel();
         }
         m_shootExchangePanel.setData(param1,param2,param3,param4,param5,param6);
         if(!m_shootExchangePanel.isPopUp)
         {
            m_shootExchangePanel.show();
         }
      }
      
      public function openShopPanel() : void
      {
         if(!m_shootShopPanel)
         {
            m_shootShopPanel = new ShootGameShopPanel();
         }
         if(!m_shootShopPanel.isPopUp)
         {
            m_shootShopPanel.show();
         }
         m_shootShopPanel.update();
      }
      
      public function updateShootShopPanel() : void
      {
         if(m_shootShopPanel)
         {
            m_shootShopPanel.update();
         }
      }
      
      public function openHelpPanel() : void
      {
         if(!m_shootHelpPanel)
         {
            m_shootHelpPanel = new ShootGameHelpPanel();
         }
         if(!m_shootHelpPanel.isPopUp)
         {
            m_shootHelpPanel.show();
         }
         m_shootHelpPanel.update();
      }
      
      public function getAnimation(param1:String) : MovieClip
      {
         if(m_animationDic[param1] == null)
         {
            m_animationDic[param1] = Global.g_ResourcesManager.getResForDisObj(param1) as MovieClip;
         }
         return m_animationDic[param1] as MovieClip;
      }
      
      public function checkCanShoot() : int
      {
         if(m_funcData.freeTimeLeave || m_funcData.myTicket > 0)
         {
            if(CommonUtils.checkBagEnoughWithNum(1,0))
            {
               return 0;
            }
            return 1;
         }
         return 2;
      }
      
      public function shoot(param1:int) : void
      {
         ShootGameControl.getInstance().HIDE_MSG = true;
         var _loc2_:int = m_funcData.freeTimeLeave > 0 ? 1 : 2;
         ShootGameSend.request_shoot_ret(_loc2_,param1);
      }
      
      public function shootWithTen(param1:int) : void
      {
         ShootGameControl.getInstance().HIDE_MSG = true;
         var _loc2_:int = 2;
         ShootGameSend.request_shoot_ret(_loc2_,param1);
      }
      
      public function afterShootSuccess(param1:int) : void
      {
         var _loc2_:ChatGoods = null;
         var _loc5_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc6_:ShootGameConfigDataItem = null;
         var _loc4_:PropBaseData = null;
         if(param1 != 0)
         {
            if(param1 == 1)
            {
               _loc5_ = "恭喜你获得了【金鞠王】奖杯";
               _loc3_ = new PromptMsgCanCallBack(_loc5_,"系统提示",3);
               _loc3_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc3_);
               _loc2_ = new ChatGoods();
               Send.sendTextMsgItems(9,4062,_loc2_);
            }
            _loc6_ = ShootGameConfigData.getInstance().getItem(param1);
            _loc4_ = _loc6_.rewardList[0];
            RewardBubbleControl.getInstance().addBubble(_loc4_.itemId,_loc4_.curHeapNum,null,1);
            if(param1 == 2 || _loc4_.itemId == 12058)
            {
               _loc2_ = new ChatGoods();
               _loc2_.putStr(1,_loc4_.name);
               Send.sendTextMsgItems(9,4061,_loc2_);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("成功踢出，但啥都没有");
         }
         ShootGameSend.request_shoot_reward_record();
         if(m_currentHeadIndex.length <= 9)
         {
            recoverAllHead();
         }
      }
      
      public function recoverAllHead() : void
      {
         m_currentHeadIndex = HEAD_INDEX_ARR.concat();
         updatePanel(1);
      }
      
      public function afterShootFail() : void
      {
         recoverAllHead();
      }
      
      private function initCFG() : void
      {
         var _loc2_:Object = null;
         this.rateData = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propShoot");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.rateData.push(_loc2_);
            }
         }
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_exchangeArr)
         {
            return m_exchangeArr[param1];
         }
         return 0;
      }
      
      public function getResNum(param1:int) : int
      {
         if(!m_resArr)
         {
            return 0;
         }
         if(m_resArr[param1])
         {
            return m_resArr[param1];
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propShootExchange");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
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
               _loc3_ = int(_loc2_["ExchangeId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getExchangeData(param1:int) : Object
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr[param1];
      }
      
      public function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr.length;
      }
   }
}

