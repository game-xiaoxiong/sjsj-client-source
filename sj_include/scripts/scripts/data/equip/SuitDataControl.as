package data.equip
{
   import cfg.Global;
   import cfg.constCFG;
   import data.ActionData;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class SuitDataControl
   {
      
      private static var m_instance:SuitDataControl;
      
      private var m_list:Dictionary;
      
      private var m_xmlClothesConfig:Object;
      
      public function SuitDataControl()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : SuitDataControl
      {
         if(!m_instance)
         {
            m_instance = new SuitDataControl();
         }
         return m_instance;
      }
      
      public function getData(param1:int, param2:int, param3:int) : ActSuitData
      {
         var _loc4_:ActSuitData = this.m_list[this.getSuitID(param1,param2,param3)];
         if(!_loc4_)
         {
            _loc4_ = this.m_list[this.getSuitID(0,param2,param3)];
         }
         return _loc4_;
      }
      
      public function getNameFrameData(param1:int) : ActionData
      {
         var _loc2_:ActionData = null;
         if(param1 == 1)
         {
            _loc2_ = this.m_list[21];
         }
         else
         {
            _loc2_ = this.m_list[22];
         }
         return _loc2_.clone();
      }
      
      public function getResName(param1:int) : String
      {
         if(this.m_list[param1] is ActSuitData)
         {
            return (this.m_list[param1] as ActSuitData).m_cName;
         }
         return "";
      }
      
      private function getSuitID(param1:int, param2:int, param3:int) : int
      {
         if(param1 > 0)
         {
            return param1;
         }
         switch(param2)
         {
            case constCFG.IK2_CLOTHETC_HEAD:
               return 3 + param3 * 10;
            case constCFG.IK2_CLOTH_FACE:
               return 2 + param3 * 10;
            case constCFG.IK2_CLOTHETC_BODY:
               return 4 + param3 * 10;
            case constCFG.IK2_CLOTH_TROUSERS:
               return 5 + param3 * 10;
            case constCFG.IK2_CLOTH_SHOES:
               return 6 + param3 * 10;
            default:
               return 0;
         }
      }
      
      private function init() : void
      {
         this.m_list = new Dictionary();
         this.initData();
         this.initClosthesConfig();
      }
      
      private function initData() : void
      {
         var _loc4_:ActSuitData = null;
         var _loc1_:XML = null;
         var _loc2_:XML = null;
         var _loc3_:XMLList = null;
         _loc1_ = Global.g_ResourcesManager.getResXML("propSuit");
         _loc3_ = _loc1_..item;
         for each(_loc2_ in _loc3_)
         {
            _loc4_ = new ActSuitData();
            _loc4_.m_id = _loc2_.@id;
            _loc4_.m_rid = _loc4_.m_id;
            _loc4_.m_cName = _loc2_.@cName;
            _loc4_.m_fNum = _loc2_.@fNum;
            _loc4_.m_width = _loc2_.@witdh;
            _loc4_.m_startFrame = 0;
            _loc4_.setHiddenParts(_loc2_.@hiddenParts);
            _loc4_.m_x = int(_loc2_.@x);
            _loc4_.m_y = int(_loc2_.@y);
            _loc4_.m_dIval = StringUtil.extractStringToArray(_loc2_.@dIval);
            _loc4_.m_scaleX = int(_loc2_.@scale_X);
            this.m_list[_loc4_.m_id] = _loc4_;
         }
      }
      
      private function initClosthesConfig() : void
      {
         this.m_xmlClothesConfig = Global.g_ResourcesManager.getResXMLObject("propClothesConfig");
      }
      
      public function getClosthesCellNum() : int
      {
         var _loc1_:int = 0;
         var _loc2_:Object = null;
         for each(_loc2_ in this.m_xmlClothesConfig)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public function getClosthesXMLByID(param1:int) : Object
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         for each(_loc3_ in this.m_xmlClothesConfig)
         {
            if(Boolean(_loc3_) && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_.Id);
               if(_loc2_ == param1)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function getClosthesValueByKey(param1:int, param2:String) : String
      {
         var _loc3_:Object = this.getClosthesXMLByID(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
   }
}

