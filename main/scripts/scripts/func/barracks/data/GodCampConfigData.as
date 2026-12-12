package func.barracks.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class GodCampConfigData
   {
      
      private static var g_instance:GodCampConfigData;
      
      public static const MEMBER_WEEK_LOGIN_DAYS:int = 1;
      
      public static const MEMBER_LAST_WEEK_LOGIN_DAYS:int = 2;
      
      public static const MEMBER_MAX_SOUL_LV:int = 3;
      
      public static const MEMBER_LINE_ID:int = 4;
      
      public static const MEMBER_ENTER_TIMESTAMP:int = 5;
      
      public static const MEMBER_UPDATE_TIMESTAMP:int = 6;
      
      public static const POS_NAME_ARR:Array = ["军营长","副营长","队长","成员"];
      
      public static const POS_COLOR:Array = [16711935,65535,65280,16777215];
      
      private const XML_NAME:String = "propBarracksMemberCount";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function GodCampConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:GodCampConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propBarracksMemberCount");
         if(!_loc1_)
         {
            throw Error("神军营职位人数配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new GodCampConfigDataItem(_loc2_);
               m_dic[_loc3_.level] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : GodCampConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new GodCampConfigData();
         return g_instance;
      }
      
      public function getPosCountByLevel(param1:int) : GodCampConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as GodCampConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

