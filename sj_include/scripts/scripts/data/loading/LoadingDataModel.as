package data.loading
{
   import control.data.DataSoulAvatarControl;
   import data.GameData;
   import data.PlayerData;
   
   public class LoadingDataModel
   {
      
      private static var m_instance:LoadingDataModel;
      
      private var m_slotDataList:Vector.<LoadingSlotData>;
      
      public function LoadingDataModel()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : LoadingDataModel
      {
         if(!m_instance)
         {
            m_instance = new LoadingDataModel();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         this.m_slotDataList = new Vector.<LoadingSlotData>();
      }
      
      public function pushLoadingSoul(param1:Vector.<PlayerData>) : void
      {
         var _loc3_:LoadingSlotData = null;
         this.m_slotDataList = new Vector.<LoadingSlotData>();
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = new LoadingSlotData();
            _loc3_.soulId = param1[_loc2_].soulID;
            _loc3_.level = param1[_loc2_].level;
            _loc3_.avatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_.soulId);
            _loc3_.playerData = param1[_loc2_];
            this.m_slotDataList.push(_loc3_);
            _loc2_++;
         }
      }
      
      public function updateOtherSoulId(param1:int = 0, param2:int = 0) : void
      {
         this.m_slotDataList = new Vector.<LoadingSlotData>();
         var _loc3_:LoadingSlotData = new LoadingSlotData();
         _loc3_.soulId = GameData.me.soulID;
         _loc3_.level = GameData.me.level;
         _loc3_.avatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_.soulId);
         _loc3_.playerData = GameData.me;
         this.m_slotDataList.push(_loc3_);
         _loc3_ = new LoadingSlotData();
         _loc3_.soulId = param1;
         _loc3_.level = param2;
         _loc3_.avatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_.soulId);
         this.m_slotDataList.push(_loc3_);
      }
      
      public function getSlotList() : Vector.<LoadingSlotData>
      {
         return this.m_slotDataList;
      }
      
      public function clearSlotList() : void
      {
         this.m_slotDataList = new Vector.<LoadingSlotData>();
      }
      
      public function getOtherSoulId() : int
      {
         if(Boolean(this.m_slotDataList) && this.m_slotDataList.length >= 2)
         {
            return this.m_slotDataList[1].soulId;
         }
         return 0;
      }
   }
}

