package func.WeekRecharge
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class WeekRrchareControl
   {
      
      private static var m_instance:WeekRrchareControl;
      
      public var charge_show_tpye:int;
      
      public var status:int;
      
      public var limitTime:int;
      
      private var m_chargeData:Dictionary;
      
      private var m_panel:WeekRechargePanel;
      
      public function WeekRrchareControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_chargeData = new Dictionary();
      }
      
      public static function getInstance() : WeekRrchareControl
      {
         if(m_instance == null)
         {
            m_instance = new WeekRrchareControl();
         }
         return m_instance;
      }
      
      public function getRewardDataByIndex(param1:int) : Array
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc2_:Array = null;
         if(!m_chargeData[param1])
         {
            _loc3_ = Global.g_ResourcesManager.getResXMLObject("propWeekChargeAc");
            _loc4_ = _loc3_[param1];
            if(!_loc4_)
            {
               return null;
            }
            _loc2_ = [];
            _loc2_.id = _loc4_["Id"];
            _loc2_.rewardArray = StringUtil.extractStringToArrayInArray(_loc4_["RewardItems"]);
            m_chargeData[param1] = _loc2_;
         }
         return m_chargeData[param1];
      }
      
      public function updatePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateStatus();
         }
      }
      
      public function updateActivity() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateActivity();
         }
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new WeekRechargePanel();
            WeekRechargeSend.sendWeekChargeStatus();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
      }
   }
}

