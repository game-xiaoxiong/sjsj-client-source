package func.chuoPaoPao.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class PaoPaoConfigData
   {
      
      private static var instance:PaoPaoConfigData;
      
      public static const SPECIAL_ARR:Array = [30094,30117];
      
      private const XML_NAME:String = "propPaoPaoReward";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      private var m_rewardSpreadArr:Array = [];
      
      private var m_uiIndexArr:Array = [];
      
      public function PaoPaoConfigData()
      {
         var _loc3_:Object = null;
         var _loc4_:PaoPaoConfigDataItem = null;
         var _loc2_:int = 0;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propPaoPaoReward");
         if(!_loc1_)
         {
            throw Error("戳泡泡配置不存在");
         }
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = new PaoPaoConfigDataItem(_loc3_);
               if(_loc4_.prop == null || _loc4_.isSpecial)
               {
                  _loc4_.uiIndex = 0;
               }
               else if(m_uiIndexArr.indexOf(_loc4_.prop.itemId) == -1)
               {
                  _loc4_.uiIndex = m_uiIndexArr.length + 1;
                  m_uiIndexArr.push(_loc4_.prop.itemId);
               }
               else
               {
                  _loc4_.uiIndex = m_uiIndexArr.indexOf(_loc4_.prop.itemId) + 1;
               }
               _loc2_ = 0;
               while(_loc2_ < _loc4_.maxNum)
               {
                  m_rewardSpreadArr.push(_loc4_.id);
                  _loc2_++;
               }
               m_dic[_loc4_.id] = _loc4_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : PaoPaoConfigData
      {
         if(instance == null)
         {
            instance = new PaoPaoConfigData();
            return instance;
         }
         return instance;
      }
      
      public function getRewardIdByUiIndex(param1:int) : int
      {
         return m_uiIndexArr[param1 - 1];
      }
      
      public function getItem(param1:int) : PaoPaoConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as PaoPaoConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
      
      public function getRewardSpreadArr() : Array
      {
         return m_rewardSpreadArr;
      }
   }
}

