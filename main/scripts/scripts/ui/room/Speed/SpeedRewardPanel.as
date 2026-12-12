package ui.room.Speed
{
   import cfg.Global;
   import cfg.constCFG;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import uiComponent.window.F_window;
   
   public class SpeedRewardPanel extends F_window
   {
      
      private var m_vecRewardItems:Vector.<SpeedRewardItem>;
      
      public function SpeedRewardPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SpeedOtherRes"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         updateData();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_SpeedReward_Mc") as MovieClip;
         m_vecRewardItems = new Vector.<SpeedRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_vecRewardItems.push(new SpeedRewardItem(m_mainView["fla_mcReward" + _loc1_]));
            _loc1_++;
         }
         super.createChildren();
         updateData();
      }
      
      private function updateData() : void
      {
         var _loc3_:Array = null;
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
         {
            _loc3_ = SpeedRewardControl.getInstance().getrewardArrByType(1);
         }
         else
         {
            _loc3_ = SpeedRewardControl.getInstance().getrewardArrByType(0);
         }
         var _loc4_:int = 1;
         for each(var _loc5_:SpeedRewardItem in m_vecRewardItems)
         {
            _loc5_.updateData(null);
            for each(var _loc2_:SpeedRewardItemData in _loc3_)
            {
               if(_loc2_.id == _loc4_)
               {
                  _loc5_.updateData(_loc2_);
               }
            }
            _loc4_++;
         }
      }
   }
}

