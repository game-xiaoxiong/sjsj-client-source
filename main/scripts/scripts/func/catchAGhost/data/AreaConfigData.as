package func.catchAGhost.data
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   import ui.prompt.PromptControl;
   
   public class AreaConfigData
   {
      
      private static var g_instance:AreaConfigData;
      
      private const XML_NAME:String = "propCatchGhostArea";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      public function AreaConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:AreaConfigDataItem = null;
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propCatchGhostArea");
         if(!_loc1_)
         {
            throw Error("捉鬼区域配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = new AreaConfigDataItem(_loc2_);
               m_dic[_loc3_.areaId] = _loc3_;
               m_length = m_length + 1;
            }
         }
      }
      
      public static function getInstance() : AreaConfigData
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new AreaConfigData();
         return g_instance;
      }
      
      public function getItem(param1:int) : AreaConfigDataItem
      {
         if(!m_dic[param1])
         {
            return null;
         }
         return m_dic[param1] as AreaConfigDataItem;
      }
      
      public function getDicLength() : int
      {
         return m_length;
      }
      
      public function getRandReward(param1:int, param2:int) : PropBaseData
      {
         try
         {
            return getItem(param1).randRewardVec[param2];
         }
         catch(error:Error)
         {
            PromptControl.getInstance().debugText("报错 " + param1 + "," + param2,1);
            var _loc5_:* = null;
         }
         return _loc5_;
      }
   }
}

