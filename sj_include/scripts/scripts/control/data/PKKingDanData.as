package control.data
{
   import cfg.Global;
   
   public class PKKingDanData
   {
      
      private static var m_instance:PKKingDanData;
      
      private var m_objDan:Object;
      
      private var m_objPack:Object;
      
      public var IS_SHOW:Boolean;
      
      public function PKKingDanData()
      {
         super();
         this.m_objDan = Global.g_ResourcesManager.getResXMLObject("propDan");
         this.m_objPack = Global.g_ResourcesManager.getResXMLObject("propDanReward");
      }
      
      public static function get instance() : PKKingDanData
      {
         if(m_instance == null)
         {
            m_instance = new PKKingDanData();
         }
         return m_instance;
      }
      
      private function getDanInfoByIndex(param1:int) : Object
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         for each(_loc3_ in this.m_objDan)
         {
            if(Boolean(_loc3_) && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_.Index);
               if(_loc2_ == param1)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      private function getDanPackInfoByIndex(param1:int) : Object
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         for each(_loc3_ in this.m_objPack)
         {
            if(Boolean(_loc3_) && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_.IDX);
               if(_loc2_ == param1)
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      public function getDanInfo(param1:String, param2:int) : String
      {
         var _loc4_:String = null;
         var _loc3_:Object = this.getDanInfoByIndex(param2);
         if(Boolean(_loc3_))
         {
            return _loc3_[param1];
         }
         return "";
      }
      
      public function getDanPackId(param1:int, param2:int, param3:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:int = param1 * 10000 + param2 * 100 + param3;
         var _loc5_:Object = this.getDanPackInfoByIndex(_loc4_);
         if(Boolean(_loc5_))
         {
            return int(_loc5_["PacksId"]);
         }
         return 0;
      }
      
      public function getDanName(param1:String, param2:int) : String
      {
         if(this.IS_SHOW == false)
         {
            return "";
         }
         var _loc3_:String = this.getDanInfo(param1,param2);
         return "[" + _loc3_ + "]";
      }
      
      public function getWinRate(param1:int, param2:int) : String
      {
         var _loc3_:Object = this.getDanInfoByIndex(param1);
         var _loc4_:String = "";
         var _loc5_:Array = [];
         if(Boolean(_loc3_))
         {
            _loc4_ = _loc3_["WinRate"];
            _loc5_ = _loc4_.split(",");
         }
         return _loc5_[param2];
      }
   }
}

