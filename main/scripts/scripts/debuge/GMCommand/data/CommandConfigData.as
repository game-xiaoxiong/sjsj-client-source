package debuge.GMCommand.data
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class CommandConfigData
   {
      
      private static var instance:CommandConfigData;
      
      private const XML_NAME:String = "GmCommand";
      
      private var m_commandDic:Dictionary = new Dictionary();
      
      private var m_typeDic:Dictionary = new Dictionary();
      
      private var m_typeVec:Vector.<String> = new Vector.<String>();
      
      private var m_length:int = 0;
      
      private var m_charDic:Dictionary = new Dictionary();
      
      private var m_typeLength:int = 0;
      
      public function CommandConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:CommandConfigDataItem = null;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("GmCommand");
         if(!_loc1_)
         {
            throw Error("GM指令配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String) && int(_loc2_["ID"] != 0))
            {
               _loc3_ = new CommandConfigDataItem(_loc2_);
               m_commandDic[_loc3_.id] = _loc3_;
               pushItemByType("默认",_loc3_);
               pushItemByType(_loc3_.type,_loc3_);
               createCharDic(_loc3_);
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : CommandConfigData
      {
         if(instance == null)
         {
            instance = new CommandConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get typeVec() : Vector.<String>
      {
         return m_typeVec;
      }
      
      public function set IdToCommandDic(param1:Dictionary) : void
      {
         m_commandDic = param1;
      }
      
      public function getSearchResult(param1:String) : Vector.<CommandConfigDataItem>
      {
         var _loc3_:Vector.<CommandConfigDataItem> = undefined;
         var _loc2_:int = 0;
         if(param1 == "")
         {
            return getTypeItem("默认");
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = getSearchResultStep(param1.charAt(_loc2_),_loc3_);
            _loc2_++;
         }
         return _loc3_;
      }
      
      private function getSearchResultStep(param1:String, param2:Vector.<CommandConfigDataItem> = null) : Vector.<CommandConfigDataItem>
      {
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc3_:Vector.<CommandConfigDataItem> = m_charDic[param1];
         if(_loc3_ == null)
         {
            return null;
         }
         if(param2 == null || param2.length == 0)
         {
            _loc4_ = _loc3_;
         }
         else
         {
            _loc4_ = new Vector.<CommandConfigDataItem>();
            _loc5_ = 0;
            while(_loc5_ < param2.length)
            {
               if(_loc3_.indexOf(param2[_loc5_]) != -1)
               {
                  _loc4_.push(param2[_loc5_]);
               }
               _loc5_++;
            }
         }
         return _loc4_;
      }
      
      private function createCharDic(param1:CommandConfigDataItem) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.title.length)
         {
            if(m_charDic[param1.title.charAt(_loc2_)] == null)
            {
               m_charDic[param1.title.charAt(_loc2_)] = new Vector.<CommandConfigDataItem>();
               m_charDic[param1.title.charAt(_loc2_)].push(param1);
            }
            else
            {
               m_charDic[param1.title.charAt(_loc2_)].push(param1);
            }
            _loc2_++;
         }
      }
      
      private function pushItemByType(param1:String, param2:CommandConfigDataItem) : void
      {
         if(m_typeDic[param1] == null)
         {
            m_typeLength = m_typeLength + 1;
            m_typeDic[param1] = new Vector.<CommandConfigDataItem>();
            m_typeDic[param1].push(param2);
            m_typeVec.push(param1);
         }
         else
         {
            m_typeDic[param1].push(param2);
         }
      }
      
      public function getTypeLength() : int
      {
         return m_typeLength;
      }
      
      public function getCommandItem(param1:int) : CommandConfigDataItem
      {
         return m_commandDic[param1] as CommandConfigDataItem;
      }
      
      public function getTypeItem(param1:String) : Vector.<CommandConfigDataItem>
      {
         return m_typeDic[param1];
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

