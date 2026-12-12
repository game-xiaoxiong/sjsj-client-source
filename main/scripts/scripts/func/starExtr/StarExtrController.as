package func.starExtr
{
   import cfg.Global;
   import control.obstacleMonster.ObstacleMonsterController;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import ui.activity.PromptMsgCanCallBack;
   import utils.ByteArrayUtilsForRead;
   
   public class StarExtrController
   {
      
      private static var m_instance:StarExtrController;
      
      private var m_infoList:Array;
      
      public function StarExtrController()
      {
         super();
         m_infoList = [];
      }
      
      public static function get instance() : StarExtrController
      {
         if(m_instance == null)
         {
            m_instance = new StarExtrController();
         }
         return m_instance;
      }
      
      public function getPassInfoByPassID(param1:int) : ParkourInfo
      {
         if(m_infoList[param1] == undefined)
         {
            m_infoList[param1] = getInfoFromXML(param1);
         }
         return m_infoList[param1];
      }
      
      private function getInfoFromXML(param1:int) : ParkourInfo
      {
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propPassExtraReward");
         for each(var _loc3_:Object in _loc2_)
         {
            if(!(_loc3_ is String))
            {
               if(int(_loc3_["SceneId"]) == param1)
               {
                  return new ParkourInfo(_loc3_);
               }
            }
         }
         return null;
      }
      
      public function onShowReward(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc6_:PromptMsgCanCallBack = null;
         var _loc7_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = "你在副本中共收集到" + ObstacleMonsterController.getInstance().score + "个钻石，可获得";
         _loc6_ = new PromptMsgCanCallBack(_loc8_,"奖励",3);
         _loc5_ = 1;
         while(_loc5_ <= _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = GameData.g_propList.getProp(_loc2_);
            _loc7_.curHeapNum = _loc4_;
            _loc6_.pustProp(_loc7_);
            _loc5_++;
         }
         PromptWindowControl.getInstance().prompt(_loc6_);
      }
   }
}

