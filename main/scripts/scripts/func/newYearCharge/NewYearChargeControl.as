package func.newYearCharge
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   
   public class NewYearChargeControl
   {
      
      private static var m_instance:NewYearChargeControl;
      
      private var m_panel:NewYearCharge;
      
      public var m_totalCharge:int;
      
      public var m_isOpen:int;
      
      public var m_signDay:int;
      
      public var m_endTime:int;
      
      public var m_signList:Array = [];
      
      public var g_exchangeArr:Array;
      
      public function NewYearChargeControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initConfig();
      }
      
      public static function getInstance() : NewYearChargeControl
      {
         if(!m_instance)
         {
            m_instance = new NewYearChargeControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new NewYearCharge();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         NewYearChargeSend.requestAllData();
      }
      
      public function updatePanel() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
         this.updateRedPoint();
      }
      
      public function updateRedPoint() : void
      {
         var _loc1_:int = 0;
         if(this.m_isOpen)
         {
            _loc1_ = this.m_signDay - this.m_signList.length;
         }
         SpecialRewardControl.getInstance().updateCount(134,_loc1_);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propChargeGift");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getDataById(param1:int) : Object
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
               _loc3_ = int(_loc2_["Day"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
   }
}

