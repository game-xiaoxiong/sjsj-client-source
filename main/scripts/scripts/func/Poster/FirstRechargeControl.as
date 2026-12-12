package func.Poster
{
   import cfg.Global;
   import data.ButtonLogCfg;
   import event.LocalEvent;
   import flash.utils.Dictionary;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class FirstRechargeControl
   {
      
      private static var m_instance:FirstRechargeControl;
      
      public var CHARGE_ACTIVITY_TYPE:int;
      
      public var charge_show_tpye:int;
      
      private var m_status:int;
      
      private var m_type:int;
      
      private var m_chargeData:Dictionary;
      
      private var m_panelList:Array;
      
      private var m_twoPanel:ChargeCATwoPanel;
      
      private var m_threePanel:ChargeCAThreePanel;
      
      public function FirstRechargeControl()
      {
         super();
         initData();
      }
      
      public static function getInstance() : FirstRechargeControl
      {
         if(m_instance == null)
         {
            m_instance = new FirstRechargeControl();
         }
         return m_instance;
      }
      
      public function set status(param1:int) : void
      {
         m_status = param1;
      }
      
      public function get type() : int
      {
         return m_type;
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function getRewardDataByIndex(param1:int) : ChargeACData
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc2_:ChargeACData = null;
         if(!m_chargeData[param1])
         {
            _loc3_ = Global.g_ResourcesManager.getResXMLObject("propChargeAC");
            _loc4_ = _loc3_[param1];
            if(!_loc4_)
            {
               return null;
            }
            _loc2_ = new ChargeACData();
            _loc2_.rewardArray = StringUtil.extractStringToArrayInArray(_loc4_["rewardItems"]);
            _loc2_.soulID = _loc4_["soulId"];
            _loc2_.timeLimit = int(StringUtil.extractStringToArray(_loc4_["TimeLimit"])[1]) % 10000;
            _loc2_.researchList = StringUtil.extractStringToIntArray(_loc4_["researchList"]);
            _loc2_.soulIDTwo = StringUtil.extractStringToArrayInArray(_loc4_["BinaryChoice"]);
            m_chargeData[param1] = _loc2_;
         }
         return m_chargeData[param1];
      }
      
      public function updateTime() : void
      {
         var _loc1_:Date = DateManage.getInstance().getCheckedTime();
         this.CHARGE_ACTIVITY_TYPE = _loc1_.fullYearUTC * 100 + _loc1_.monthUTC + 1;
      }
      
      private function initData() : void
      {
         m_chargeData = new Dictionary();
         m_panelList = [];
         this.updateTime();
      }
      
      public function openPanel(param1:int = 1) : Boolean
      {
         var _loc2_:ChargeACPanel = m_panelList[param1];
         if(!_loc2_)
         {
            _loc2_ = new ChargeACPanel(param1);
            m_panelList[param1] = _loc2_;
         }
         m_type = param1;
         if(!_loc2_.isPopUp)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.FirstRecharge]));
            _loc2_.show();
            return true;
         }
         _loc2_.updateActivity();
         return false;
      }
      
      public function updatePanel() : void
      {
         for each(var _loc1_:ChargeACPanel in m_panelList)
         {
            if(_loc1_.isPopUp)
            {
               _loc1_.updateStatus();
            }
         }
      }
      
      public function updateActivity() : void
      {
         for each(var _loc1_:ChargeACPanel in m_panelList)
         {
            if(_loc1_.isPopUp)
            {
               _loc1_.updateActivity();
            }
            if(m_twoPanel)
            {
               if(m_twoPanel.isPopUp)
               {
                  m_twoPanel.updateStatus();
               }
            }
         }
      }
      
      public function openTwoPanel() : void
      {
         if(!m_threePanel)
         {
            m_threePanel = new ChargeCAThreePanel();
         }
         if(!m_threePanel.isPopUp)
         {
            m_threePanel.show();
         }
      }
      
      public function closeTwoPanel() : void
      {
         if(m_threePanel && m_threePanel.isPopUp)
         {
            m_threePanel.hide();
         }
      }
   }
}

