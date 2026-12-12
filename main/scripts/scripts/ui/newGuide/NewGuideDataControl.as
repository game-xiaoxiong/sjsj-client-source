package ui.newGuide
{
   import cfg.Global;
   import utils.HashMap;
   
   public class NewGuideDataControl
   {
      
      private static var g_instance:NewGuideDataControl;
      
      private var m_dataMap:HashMap;
      
      private var m_orbmentMap:HashMap;
      
      private var m_taskMap:HashMap;
      
      private var m_typeMap:HashMap;
      
      public function NewGuideDataControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("GuideDataControl是单例");
         }
         init();
      }
      
      public static function getInstance() : NewGuideDataControl
      {
         if(!g_instance)
         {
            g_instance = new NewGuideDataControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         var _loc3_:XML = null;
         m_dataMap = new HashMap();
         m_orbmentMap = new HashMap();
         m_taskMap = new HashMap();
         m_typeMap = new HashMap();
         var _loc1_:XML = Global.g_ResourcesManager.getResXML("propGuide");
         if(!_loc1_)
         {
            throw new Error("GuideCfg: propGuide.xml 缺失！！！");
         }
         var _loc2_:XMLList = _loc1_..item;
         for each(_loc3_ in _loc2_)
         {
            this.parseToGuideData(_loc3_);
         }
      }
      
      private function parseToGuideData(param1:XML) : void
      {
         var _loc2_:OneGuideData = new OneGuideData(param1);
         if(_loc2_.index <= 1000)
         {
            this.m_dataMap.put(_loc2_.index,_loc2_);
         }
         else if(_loc2_.index < 1100)
         {
            this.m_orbmentMap.put(_loc2_.index,_loc2_);
         }
         else if(_loc2_.index >= 2000 && _loc2_.index <= 2999)
         {
            this.m_taskMap.put(_loc2_.index,_loc2_);
         }
         else if(_loc2_.index >= 3000 && _loc2_.index <= 4999)
         {
            this.m_typeMap.put(_loc2_.index,_loc2_);
         }
      }
      
      public function getOrbmentData(param1:int) : OneGuideData
      {
         return this.m_orbmentMap.getValue(param1);
      }
      
      public function getGuideData(param1:int) : OneGuideData
      {
         return this.m_dataMap.getValue(param1);
      }
      
      public function getTaskData(param1:int) : OneGuideData
      {
         return this.m_taskMap.getValue(param1);
      }
      
      public function getTypeData(param1:int) : OneGuideData
      {
         return this.m_typeMap.getValue(param1);
      }
      
      public function getClosestGuideData(param1:int) : OneGuideData
      {
         var _loc2_:OneGuideData = null;
         var _loc3_:OneGuideData = null;
         var _loc5_:Array = this.m_dataMap.values();
         var _loc4_:Boolean = false;
         for each(_loc2_ in _loc5_)
         {
            if(_loc2_.index > 1000 && _loc2_.index < 2000)
            {
               return null;
            }
            if(_loc4_ && _loc2_.mark != param1)
            {
               _loc3_ = _loc2_;
               break;
            }
            if(_loc2_.mark > param1)
            {
               _loc3_ = _loc2_;
               break;
            }
            if(_loc2_.mark == param1)
            {
               _loc4_ = true;
            }
         }
         return _loc3_;
      }
   }
}

