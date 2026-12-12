package func.dongzhuoExchange.data
{
   import cfg.Global;
   import utils.StringUtil;
   
   public class DongzhuoExchangeData
   {
      
      public static var m_maxPage:int;
      
      private static var g_exchangeArr:Array;
      
      public var exchangeId:int;
      
      public var costArr:Array;
      
      public var rewardId:int;
      
      public var limit:int;
      
      public var newStoryId:int;
      
      public function DongzhuoExchangeData()
      {
         super();
      }
      
      private static function initConfig() : void
      {
         var _loc1_:DongzhuoExchangeData = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propCollectDongzhuoExchange");
         g_exchangeArr = [];
         if(!_loc2_)
         {
            return;
         }
         for each(var _loc3_:Object in _loc2_)
         {
            if(!(_loc3_ is String))
            {
               _loc1_ = new DongzhuoExchangeData();
               _loc1_.exchangeId = _loc3_.ExchangeId;
               _loc1_.costArr = StringUtil.extractStringToArrayInArray(_loc3_.Cost);
               _loc1_.rewardId = _loc3_.RewardId;
               _loc1_.limit = _loc3_.Limit;
               _loc1_.newStoryId = _loc3_.NewStoryId;
               g_exchangeArr.push(_loc1_);
            }
         }
         m_maxPage = g_exchangeArr.length / 7;
         if(g_exchangeArr.length % 7 != 0)
         {
            m_maxPage += 1;
         }
      }
      
      public static function getExchangeDataById(param1:int) : DongzhuoExchangeData
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:DongzhuoExchangeData in g_exchangeArr)
         {
            if(_loc2_.exchangeId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getExchangeDataByIndex(param1:int) : DongzhuoExchangeData
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr[param1];
      }
      
      public static function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr.length;
      }
      
      public static function getMaxPage() : int
      {
         return m_maxPage;
      }
      
      public static function getExchangeList() : Array
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr;
      }
   }
}

