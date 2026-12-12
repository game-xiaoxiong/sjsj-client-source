package control.translateAttrCommon
{
   import cfg.Global;
   import control.translateAttr.TranslateAttrConfigDataItem;
   import data.CatchSoulData;
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   import flash.utils.Dictionary;
   
   public class TranslateAttrComConfigData
   {
      
      private static var g_instance:TranslateAttrComConfigData;
      
      private const XML_NAME:String = "propSoulTransfer";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_dic1:Dictionary = new Dictionary();
      
      private var m_dic2:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function TranslateAttrComConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:TranslateAttrConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propSoulTransfer");
         if(!_loc1_)
         {
            throw Error("转移珠配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new TranslateAttrConfigDataItem(_loc2_);
               if(m_dic[_loc3_.soulId] == null)
               {
                  m_dic[_loc3_.soulId] = [];
               }
               m_dic[_loc3_.soulId].push(_loc3_);
               if(m_dic1[_loc3_.resItem] == null)
               {
                  m_dic1[_loc3_.resItem] = [];
               }
               m_dic1[_loc3_.resItem].push(_loc3_);
               if(m_dic2[_loc3_.resItem] == null)
               {
                  m_dic2[_loc3_.resItem] = [];
               }
               m_dic2[_loc3_.resItem].push(_loc3_.allSoul);
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : TranslateAttrComConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new TranslateAttrComConfigData();
         return g_instance;
      }
      
      public function getSoulItem(param1:int, param2:int) : TranslateAttrConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1][param2 - 1] as TranslateAttrConfigDataItem;
      }
      
      public function getID(param1:int) : TranslateAttrConfigDataItem
      {
         if(!m_dic1[param1][0])
         {
            return null;
         }
         return m_dic1[param1][0] as TranslateAttrConfigDataItem;
      }
      
      public function getAllSoulArr(param1:int) : Array
      {
         var _loc2_:SoulSlotXmlData = null;
         if(!m_dic2[param1][0])
         {
            return null;
         }
         var _loc3_:Array = CatchSoulData.getInstance().getSoulIdList();
         var _loc4_:Array = [];
         for each(var _loc5_:int in _loc3_)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(_loc5_);
            if(_loc2_ && _loc2_.soulType <= 2 || _loc5_ == 10501)
            {
               _loc4_.push(_loc5_);
            }
         }
         return _loc4_;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
   }
}

