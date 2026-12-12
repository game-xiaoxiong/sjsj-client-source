package data.conquer
{
   import cfg.Global;
   import utils.HashMap;
   
   public class ConquerConfig
   {
      
      public static const CONQUER:int = 1;
      
      public static const GHOST:int = 2;
      
      private var conquerMap:HashMap;
      
      private var complete:Boolean;
      
      private var m_objXML:Object;
      
      private var ALLTYPE:int = 3;
      
      public function ConquerConfig()
      {
         super();
         m_objXML = {};
         loadAllXML();
      }
      
      private function loadAllXML() : void
      {
         var _loc5_:XML = null;
         var _loc3_:OneConquerPass = null;
         var _loc6_:int = 0;
         var _loc4_:XML = Global.g_ResourcesManager.getResXML("propPassSoul");
         if(_loc4_ == null)
         {
            throw new Error("propPassSoul不存在！");
         }
         var _loc1_:XMLList = _loc4_..item;
         var _loc2_:int = 1;
         _loc6_ = 1;
         while(_loc6_ <= ALLTYPE)
         {
            _loc2_ = 1;
            conquerMap = new HashMap();
            for each(_loc5_ in _loc1_)
            {
               if(_loc5_.attribute("Type") == _loc6_)
               {
                  _loc3_ = new OneConquerPass(_loc2_);
                  _loc3_.readXML(_loc5_);
                  conquerMap.put(_loc2_,_loc3_);
                  _loc2_++;
               }
            }
            if(_loc2_ != 16)
            {
               throw new Error("类型" + _loc6_ + "的总数目不是15！");
            }
            m_objXML[_loc6_] = conquerMap;
            _loc6_++;
         }
         complete = true;
      }
      
      private function loadXML() : void
      {
         var _loc5_:XML = null;
         var _loc3_:OneConquerPass = null;
         var _loc4_:XML = Global.g_ResourcesManager.getResXML("propPassSoul");
         if(_loc4_ == null)
         {
            throw new Error("propPassSoul不存在！");
         }
         var _loc1_:XMLList = _loc4_..item;
         var _loc2_:int = 1;
         for each(_loc5_ in _loc1_)
         {
            _loc3_ = new OneConquerPass(_loc2_);
            _loc3_.readXML(_loc5_);
            this.conquerMap.put(_loc2_,_loc3_);
            _loc2_++;
         }
         if(_loc2_ != 16)
         {
            throw new Error("过关斩将的总数目不是15！");
         }
         complete = true;
      }
      
      public function getOneConquerPassBYidAndType(param1:int, param2:int) : OneConquerPass
      {
         var _loc3_:HashMap = null;
         if(m_objXML.hasOwnProperty(param2))
         {
            _loc3_ = HashMap(m_objXML[param2]);
            if(_loc3_.containsKey(param1))
            {
               return _loc3_.getValue(param1) as OneConquerPass;
            }
         }
         return null;
      }
   }
}

