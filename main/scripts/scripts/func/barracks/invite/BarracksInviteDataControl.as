package func.barracks.invite
{
   import data.PlayerData;
   import utils.DateManage;
   
   public class BarracksInviteDataControl
   {
      
      private static var m_instance:BarracksInviteDataControl;
      
      public static const INVITE_LIST_COUNT:int = 10;
      
      private var m_playerVec:Vector.<PlayerData>;
      
      private var m_nextRefreshTime:int;
      
      public function BarracksInviteDataControl()
      {
         super();
         if(m_instance)
         {
            throw Error("BarracksInviteDataControl是单例");
         }
      }
      
      public static function getInstance() : BarracksInviteDataControl
      {
         if(!m_instance)
         {
            m_instance = new BarracksInviteDataControl();
         }
         return m_instance;
      }
      
      public function getPlayerByIndex(param1:int) : PlayerData
      {
         if(m_playerVec && m_playerVec.length > param1)
         {
            return this.m_playerVec[param1];
         }
         return null;
      }
      
      public function refreshVec(param1:Vector.<PlayerData>) : void
      {
         var _loc3_:Vector.<PlayerData> = undefined;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(param1.length > 10)
         {
            _loc3_ = new Vector.<PlayerData>();
            _loc4_ = int(param1.length);
            _loc2_ = 0;
            while(_loc4_ - _loc2_ > 0 && 10 - _loc3_.length > 0)
            {
               if(Math.random() < (10 - _loc3_.length) / (_loc4_ - _loc2_))
               {
                  _loc3_.push(param1[_loc2_]);
               }
               _loc2_++;
            }
            this.m_playerVec = _loc3_;
         }
         else
         {
            this.m_playerVec = param1;
         }
         BarracksInviteModule.getInstance().refresh(2);
      }
      
      public function set nextRefreshTime(param1:int) : void
      {
         this.m_nextRefreshTime = param1;
      }
      
      public function get nextRefreshDelay() : int
      {
         return this.m_nextRefreshTime - DateManage.getInstance().getTime().getTime() / 1000;
      }
   }
}

