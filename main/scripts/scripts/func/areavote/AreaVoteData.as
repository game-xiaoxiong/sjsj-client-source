package func.areavote
{
   import cfg.Global;
   import data.GameData;
   import utils.DateManage;
   
   public class AreaVoteData
   {
      
      private static var m_instance:AreaVoteData;
      
      private var m_xmlInfo:Object;
      
      private var m_iVoteNum:int;
      
      private var m_iVoteAreaNum:Array = [];
      
      public function AreaVoteData()
      {
         super();
         m_xmlInfo = Global.g_ResourcesManager.getResXMLObject("propAreaVote");
      }
      
      public static function get instance() : AreaVoteData
      {
         if(m_instance == null)
         {
            m_instance = new AreaVoteData();
         }
         return m_instance;
      }
      
      public function setVoteData(param1:int, param2:Array) : void
      {
         m_iVoteNum = param1;
         m_iVoteAreaNum = param2;
         AreaVoteControll.instance.onUpdateData();
      }
      
      public function get iVoteNum() : int
      {
         return m_iVoteNum;
      }
      
      public function getiVoteAreaNumByIndex(param1:int) : int
      {
         if(param1 > m_iVoteAreaNum.length)
         {
            return 0;
         }
         return m_iVoteAreaNum[param1];
      }
      
      public function getPrinSay() : String
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc5_:Date = null;
         var _loc1_:int = int(GameData.me.country);
         if(_loc1_ == 0)
         {
            _loc1_ = 4;
         }
         for each(var _loc3_:Object in m_xmlInfo)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc4_ = int(_loc3_.Contry);
               if(_loc4_ == _loc1_)
               {
                  _loc2_ = String(_loc3_.YMD);
                  _loc5_ = DateManage.getInstance().getDateByStr(_loc2_);
                  if(DateManage.getInstance().getPassedDayByTime(_loc5_.getTime()) == 0)
                  {
                     return String(_loc3_.Des);
                  }
               }
            }
         }
         return "";
      }
   }
}

