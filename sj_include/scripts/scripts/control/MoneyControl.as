package control
{
   import cfg.Global;
   import data.GameData;
   import event.LocalEvent;
   import utils.FormatUtils;
   
   public class MoneyControl
   {
      
      private static var g_instance:MoneyControl;
      
      public static const TYPE_SYCEE:int = 1;
      
      public static const TYPE_STORE:int = 2;
      
      public static const TYPE_GOLD:int = 3;
      
      public static const TYPE_STAMP:int = 4;
      
      public static const Money_MAX:int = 999999999;
      
      public static const Money_MIN:int = 0;
      
      private var m_sycee:int;
      
      private var m_store:int;
      
      private var m_gold:int;
      
      private var m_stamp:int;
      
      private var m_goldBrick:int;
      
      private var m_exploit:int;
      
      private var m_prestige:int;
      
      private var m_indebt:int;
      
      private var m_totalIndebt:int;
      
      public var indebtLogList:Array = [];
      
      private var m_tael:int;
      
      private var m_chargeGold:int;
      
      public function MoneyControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("error!!");
         }
      }
      
      public static function getInstance() : MoneyControl
      {
         if(!g_instance)
         {
            g_instance = new MoneyControl();
         }
         return g_instance;
      }
      
      public function get indebt() : int
      {
         return this.m_indebt;
      }
      
      public function set indebt(param1:int) : void
      {
         this.m_indebt = param1;
      }
      
      public function get exploit() : int
      {
         return this.m_exploit;
      }
      
      public function set exploit(param1:int) : void
      {
         this.m_exploit = param1;
      }
      
      public function get prestige() : int
      {
         return this.m_prestige;
      }
      
      public function set prestige(param1:int) : void
      {
         this.m_prestige = param1;
      }
      
      public function get totalIndebt() : int
      {
         return this.m_totalIndebt;
      }
      
      public function set totalIndebt(param1:int) : void
      {
         this.m_totalIndebt = param1;
      }
      
      public function get chargeGold() : int
      {
         return this.m_chargeGold;
      }
      
      public function set chargeGold(param1:int) : void
      {
         this.m_chargeGold = param1;
      }
      
      public function set goldBrick(param1:int) : void
      {
         this.m_goldBrick = param1;
      }
      
      public function get goldBrick() : int
      {
         return this.m_goldBrick;
      }
      
      public function validateMoney(param1:int) : int
      {
         if(param1 > Money_MAX || param1 < Money_MIN)
         {
            return -1;
         }
         return param1;
      }
      
      public function get sycee() : int
      {
         return this.m_sycee;
      }
      
      public function set sycee(param1:int) : void
      {
         this.m_sycee = param1;
      }
      
      public function getFormatSycee() : String
      {
         return FormatUtils.formatCountToMoney(this.sycee);
      }
      
      public function get copper() : int
      {
         return this.m_sycee + this.m_store;
      }
      
      public function get gold() : int
      {
         return this.m_gold;
      }
      
      public function set gold(param1:int) : void
      {
         this.m_gold = param1;
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.GOLD_CHANGED));
      }
      
      public function getFormatGold() : String
      {
         return FormatUtils.formatCountToMoney(this.gold);
      }
      
      public function get store() : int
      {
         return this.m_store;
      }
      
      public function set store(param1:int) : void
      {
         this.m_store = param1;
      }
      
      public function getFormatStore() : String
      {
         return FormatUtils.formatCountToMoney(this.store);
      }
      
      public function get stamp() : int
      {
         return this.m_stamp;
      }
      
      public function set stamp(param1:int) : void
      {
         this.m_stamp = param1;
      }
      
      public function getFormatStamp() : String
      {
         return FormatUtils.formatCountToMoney(this.stamp);
      }
      
      public function getMoneyByType(param1:int) : int
      {
         switch(param1)
         {
            case TYPE_STORE:
               return this.m_store;
            case TYPE_SYCEE:
               return this.m_sycee;
            case TYPE_STAMP:
               return this.m_stamp;
            case TYPE_GOLD:
               return this.m_gold;
            default:
               return 0;
         }
      }
      
      public function get catCoin() : int
      {
         return GameData.g_goodsList.getCountByItemId(22036);
      }
      
      public function getFormatcatCoin() : String
      {
         return FormatUtils.formatCountToMoney(GameData.g_goodsList.getCountByItemId(22036));
      }
      
      public function get tael() : int
      {
         return this.m_tael;
      }
      
      public function set tael(param1:int) : void
      {
         this.m_tael = param1;
      }
      
      public function getFormatTael() : String
      {
         return FormatUtils.formatCountToMoney(this.m_tael);
      }
   }
}

