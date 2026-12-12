package control.data
{
   import cfg.Global;
   import data.SoulAvatarData;
   import utils.HashMap;
   
   public class DataSoulAvatarControl
   {
      
      private static var g_instance:DataSoulAvatarControl;
      
      private var m_avataDataMap:HashMap;
      
      public function DataSoulAvatarControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("DataSoulAvataControl 是 单例");
         }
         this.init();
      }
      
      public static function getInstance() : DataSoulAvatarControl
      {
         if(g_instance == null)
         {
            g_instance = new DataSoulAvatarControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_avataDataMap = new HashMap();
         this.initSoulAvataCFG();
      }
      
      private function initSoulAvataCFG() : void
      {
         var _loc3_:XML = null;
         var _loc4_:SoulAvatarData = null;
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propAvatarResource");
         if(_loc1_ == null)
         {
            throw new Error("propAvatarResource不存在！");
         }
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new SoulAvatarData();
            _loc4_.readXML(_loc3_);
            this.m_avataDataMap.put(_loc4_.index,_loc4_);
         }
      }
      
      public function getSoulAvata(param1:int) : SoulAvatarData
      {
         return this.m_avataDataMap.getValue(param1);
      }
      
      public function getWeaponAvatar(param1:int) : String
      {
         var _loc2_:SoulAvatarData = this.m_avataDataMap.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.weaponAvatar;
         }
         return "";
      }
      
      public function getBattleAvatar(param1:int) : String
      {
         var _loc2_:SoulAvatarData = this.m_avataDataMap.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.battleAvatar;
         }
         return "";
      }
      
      public function getAvatarName(param1:int) : String
      {
         var _loc2_:SoulAvatarData = this.m_avataDataMap.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.avatarName;
         }
         return "";
      }
      
      public function getGiantName(param1:int) : String
      {
         var _loc2_:SoulAvatarData = this.m_avataDataMap.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.gaineName;
         }
         return "";
      }
      
      public function getZhanguiAvatar(param1:int) : String
      {
         var _loc2_:SoulAvatarData = this.m_avataDataMap.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.zhanguiAvatar;
         }
         return "";
      }
      
      public function getBodyName(param1:int) : String
      {
         var _loc2_:SoulAvatarData = this.m_avataDataMap.getValue(param1);
         if(Boolean(_loc2_))
         {
            return _loc2_.bodyName;
         }
         return "";
      }
   }
}

