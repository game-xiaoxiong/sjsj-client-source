package ui.mainUI.tigerTreasureBox.data
{
   import cfg.Global;
   
   public class TigerMachineConfigData
   {
      
      private static var instance:TigerMachineConfigData;
      
      private const XML_NAME:String = "propTigerMachineAvatar";
      
      private var m_arr:Array = [];
      
      public function TigerMachineConfigData()
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         super();
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propTigerMachineAvatar");
         if(!_loc1_)
         {
            throw Error("老虎机头像配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["SoulId"]);
               m_arr.push(_loc3_);
            }
         }
      }
      
      public static function getInstance() : TigerMachineConfigData
      {
         if(instance == null)
         {
            instance = new TigerMachineConfigData();
            return instance;
         }
         return instance;
      }
      
      public function get arr() : Array
      {
         return m_arr;
      }
   }
}

