package func.yecha.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class YechaTittleConfigData
   {
      
      private static var g_instance:YechaTittleConfigData;
      
      private var m_length:int = 0;
      
      private const XML_NAME:String = "propPassTitle";
      
      private var m_dicPassTittle:Dictionary;
      
      private var m_dicTittle:Dictionary;
      
      public function YechaTittleConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc4_:YechaTittleConfigDataItem = null;
         var _loc3_:Dictionary = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_dicPassTittle = new Dictionary();
         m_dicTittle = new Dictionary();
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propPassTitle");
         if(!_loc1_)
         {
            throw Error("夜叉兑换配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc4_ = new YechaTittleConfigDataItem(_loc2_);
               if(m_dicPassTittle[_loc4_.passId] == null)
               {
                  _loc3_ = new Dictionary();
                  m_dicPassTittle[_loc4_.passId] = _loc3_;
               }
               else
               {
                  _loc3_ = m_dicPassTittle[_loc4_.passId];
               }
               _loc3_[_loc4_.score] = _loc4_;
               m_dicTittle[_loc4_.id] = _loc4_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : YechaTittleConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new YechaTittleConfigData();
         return g_instance;
      }
      
      public function getByTittle(param1:int) : YechaTittleConfigDataItem
      {
         return m_dicTittle[param1];
      }
      
      public function getTittle(param1:int, param2:uint) : YechaTittleConfigDataItem
      {
         if(m_dicPassTittle[param1] == null)
         {
            return null;
         }
         return m_dicPassTittle[param1][param2];
      }
   }
}

