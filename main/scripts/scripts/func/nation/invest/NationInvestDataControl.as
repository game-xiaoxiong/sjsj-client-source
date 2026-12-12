package func.nation.invest
{
   import cfg.Global;
   import event.LocalEvent;
   
   public class NationInvestDataControl
   {
      
      private static var g_instance:NationInvestDataControl;
      
      public var has_invested:Boolean;
      
      public var reward_info:Array;
      
      public var charge_invested:Boolean;
      
      public var total_output:int;
      
      public var total_charge:int;
      
      public var total_get:int;
      
      public var iIs_Old_new:int;
      
      public var iBagStage:int;
      
      public function NationInvestDataControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function getInstance() : NationInvestDataControl
      {
         if(!g_instance)
         {
            g_instance = new NationInvestDataControl();
         }
         return g_instance;
      }
      
      private function initListener() : void
      {
         Global.g_LocalEvents.addEventListener("MAX_SOUL_LEVEL_CHANGE",onMaxSoulLevelChange);
      }
      
      private function onMaxSoulLevelChange(param1:LocalEvent) : void
      {
         NationInvestControl.getInstance().refresh();
      }
      
      private function initData() : void
      {
         reward_info = [];
      }
      
      public function resetNationData() : void
      {
         var _loc1_:int = 0;
         has_invested = false;
         _loc1_ = 0;
         while(_loc1_ <= 10)
         {
            reward_info[_loc1_] = 0;
            _loc1_++;
         }
      }
      
      public function resetChargeData() : void
      {
         charge_invested = false;
         total_output = 0;
         total_charge = 0;
         total_get = 0;
      }
      
      public function allGet() : Boolean
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         for each(_loc2_ in reward_info)
         {
            if(_loc2_ > 0)
            {
               _loc1_++;
            }
         }
         if(_loc1_ >= 10)
         {
            return true;
         }
         return false;
      }
   }
}

