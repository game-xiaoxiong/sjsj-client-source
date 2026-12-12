package func.horoscope
{
   import cfg.Global;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class HoroscopeControl
   {
      
      private static var m_instance:HoroscopeControl;
      
      private var m_panel:HoroscopePanel;
      
      private var m_getPanel:HoroscopeGetPanel;
      
      public var isOpen:Boolean = false;
      
      public var m_showTip:Boolean = false;
      
      public var m_cardIdList:Array = [];
      
      public var m_exchangeList:Array = [];
      
      public var m_rewardList:Array = [];
      
      public var m_sandGlassNum:int;
      
      public var m_eyeNum:int;
      
      public var m_lotteryCount:int;
      
      public var m_loginDay:int;
      
      public var m_loginReward:int;
      
      public var m_highestRewardCount:int;
      
      public var m_discount1:int;
      
      public var m_discount5:int;
      
      public var rewardData:Array;
      
      public function HoroscopeControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
      }
      
      public static function getInstance() : HoroscopeControl
      {
         if(!m_instance)
         {
            m_instance = new HoroscopeControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new HoroscopePanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            m_showTip = false;
         }
         HoroscopeSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function startAnimation() : void
      {
         if(m_panel)
         {
            m_panel.startAnimation();
         }
      }
      
      public function openGetPanel() : void
      {
         if(!m_getPanel)
         {
            m_getPanel = new HoroscopeGetPanel();
         }
         if(!m_getPanel.isPopUp)
         {
            m_getPanel.show();
         }
         m_getPanel.update();
      }
      
      public function updateGetPanel() : void
      {
         if(m_getPanel)
         {
            m_getPanel.update();
         }
      }
      
      public function closeCard() : void
      {
         if(m_panel)
         {
            m_panel.closeCard();
         }
      }
      
      public function requestLottery(param1:int) : Boolean
      {
         if(param1 == 1)
         {
            if(this.m_sandGlassNum < 1)
            {
               PromptControl.getInstance().autoDestroyText("星辰沙漏不足");
               return false;
            }
         }
         if(param1 == 5)
         {
            if(this.m_sandGlassNum < 5)
            {
               PromptControl.getInstance().autoDestroyText("星辰沙漏不足");
               return false;
            }
         }
         HoroscopeSend.requestCardLottery(param1);
         return true;
      }
      
      public function receiveData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int) : void
      {
         var _loc9_:Array = null;
         m_sandGlassNum = param1;
         m_eyeNum = param2;
         if(m_lotteryCount != param3)
         {
            _loc9_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "lotteryCount":param3
            });
            ReportLogUtils.send(_loc9_,"receiveHoroscope");
         }
         m_lotteryCount = param3;
         m_loginDay = param4;
         m_loginReward = param5;
         m_highestRewardCount = param6;
         m_discount1 = param7;
         m_discount5 = param8;
         this.updatePanel();
      }
      
      public function getReward() : void
      {
         var _loc2_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         _loc2_ = 0;
         while(_loc2_ < this.m_cardIdList.length)
         {
            for each(_xml in rewardData)
            {
               if(_xml && !(_xml is String))
               {
                  _loc5_ = int(_xml["Id"]);
                  if(m_cardIdList[_loc2_] == _loc5_)
                  {
                     _loc7_ = ToNumberArray(_xml["Reward"]);
                     _loc6_ = GameData.g_propList.getProp(int(_loc7_[0]));
                     _loc6_.curHeapNum = int(_loc7_[1]);
                     _loc1_.push(_loc6_);
                  }
               }
            }
            _loc2_++;
         }
         var _loc8_:String = "恭喜获得以下奖励";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc8_,"系统提示",4,confirmClickCancel);
         _loc3_.yesLabel = "确认";
         _loc3_.noCallBack = closeTipPanel;
         _loc3_.closeCallBack = closeTipPanel;
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_.pustProp(_loc1_[_loc4_]);
            _loc4_++;
         }
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function confirmClickCancel() : void
      {
         this.closeCard();
      }
      
      private function closeTipPanel() : void
      {
         this.closeCard();
      }
      
      private function initCFG() : void
      {
         var _loc2_:Object = null;
         this.rewardData = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAstrologyLottery");
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               this.rewardData.push(_loc2_);
            }
         }
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc5_:int = 0;
         if(param1.length <= 0)
         {
            return [];
         }
         var _loc3_:Array = param1.split(param2);
         var _loc4_:Array = [];
         while(_loc5_ < _loc3_.length)
         {
            _loc4_.push(Number(_loc3_[_loc5_]));
            _loc5_++;
         }
         return _loc4_;
      }
   }
}

