package func.chuochuowo.newChuoChuo.data
{
   import flash.utils.Dictionary;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   
   public class ChuoChuoWoData
   {
      
      private var m_avatarGotDic:Dictionary = new Dictionary();
      
      private var m_leaveTime:Array = [];
      
      private var m_GPBuyedMon:int;
      
      private var m_charge:int;
      
      private var m_totalLeaveTime:int;
      
      private var m_timeSpecialExchange:int;
      
      private var m_exchangeTimeDic:Dictionary = new Dictionary();
      
      private var m_leaveTimeSpecialExchange:int;
      
      public function ChuoChuoWoData()
      {
         super();
      }
      
      public function get leaveTimeSpecialExchange() : int
      {
         return m_leaveTimeSpecialExchange;
      }
      
      public function set leaveTimeSpecialExchange(param1:int) : void
      {
         m_leaveTimeSpecialExchange = param1;
      }
      
      public function tenOnKeyCount() : int
      {
         var _loc1_:int = ChuoChuoWoModule.getInstance().currentGunzi;
         return m_leaveTime[_loc1_] >= 10 ? 10 : m_leaveTime[_loc1_];
      }
      
      public function get totalLeaveTime() : int
      {
         return m_leaveTime[0] + m_leaveTime[1];
      }
      
      public function checkLeaveTime(param1:int = 1) : Boolean
      {
         var _loc2_:int = ChuoChuoWoModule.getInstance().currentGunzi;
         if(m_leaveTime[_loc2_] < param1)
         {
            return false;
         }
         return true;
      }
      
      public function getCurrentExchangeTime(param1:int) : int
      {
         if(m_exchangeTimeDic[param1])
         {
            return int(m_exchangeTimeDic[param1]);
         }
         return 0;
      }
      
      public function set exchangeTimeDic(param1:Dictionary) : void
      {
         m_exchangeTimeDic = param1;
      }
      
      public function get avatarGotDic() : Dictionary
      {
         return m_avatarGotDic;
      }
      
      public function set avatarGotDic(param1:Dictionary) : void
      {
         m_avatarGotDic = param1;
      }
      
      public function get timeSpecialExchange() : int
      {
         return m_timeSpecialExchange;
      }
      
      public function set timeSpecialExchange(param1:int) : void
      {
         m_timeSpecialExchange = param1;
      }
      
      public function get payed() : int
      {
         return m_GPBuyedMon;
      }
      
      public function set payed(param1:int) : void
      {
         m_GPBuyedMon = param1;
      }
      
      public function get charge() : int
      {
         return m_charge;
      }
      
      public function set charge(param1:int) : void
      {
         m_charge = param1;
      }
      
      public function get leaveTime() : Array
      {
         return m_leaveTime;
      }
      
      public function set leaveTime(param1:Array) : void
      {
         m_leaveTime = param1;
      }
   }
}

