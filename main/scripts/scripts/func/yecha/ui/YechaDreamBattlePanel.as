package func.yecha.ui
{
   import control.gp.GPControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class YechaDreamBattlePanel extends CommonWindow
   {
      
      private var m_btnHardRoom:F_button;
      
      private var m_btnNormalRoom:F_button;
      
      private var m_btnClose:F_button;
      
      private var m_txtHardRest:F_label;
      
      private var m_txtNormalRest:F_label;
      
      public function YechaDreamBattlePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnHardRoom = new F_button(m_mainView["fla_btnHardRoom"]);
         m_btnNormalRoom = new F_button(m_mainView["fla_btnNormalRoom"]);
         m_btnClose = new F_button(m_mainView["fla_btnClose"]);
         m_txtHardRest = new F_label(m_mainView["fla_txtHardRest"]);
         m_txtNormalRest = new F_label(m_mainView["fla_txtNormalRest"]);
         registerEvent();
      }
      
      private function registerEvent() : void
      {
         m_btnHardRoom.addEventListener("click",onClickHardRoom);
         m_btnNormalRoom.addEventListener("click",onClickNormalRoom);
      }
      
      private function onClickHardRoom(param1:MouseEvent) : void
      {
         AdventureModel.getInstance().setGroupId(133);
         AdventureModel.getInstance().setTargetId(133802);
         AdventureMapContorl.ADVENTURE_MAP_TYPE = 5;
         RoomControl.getInstance().openHallPanel(1,true);
         hide();
      }
      
      private function onClickNormalRoom(param1:MouseEvent) : void
      {
         AdventureModel.getInstance().setGroupId(131);
         AdventureModel.getInstance().setTargetId(131902);
         AdventureMapContorl.ADVENTURE_MAP_TYPE = 4;
         RoomControl.getInstance().openHallPanel(1,true);
         hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "YechaDreamBattle";
         mainViewClass = "YechaDreamBattle_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         var _loc4_:int = 133802;
         var _loc1_:AdventureData = AdventureModel.getInstance().getDataById(_loc4_);
         if(!_loc1_ || _loc1_.isLimit != 1)
         {
            m_txtHardRest.visible = false;
            return;
         }
         var _loc2_:int = int(GameData.g_comPassList.getPassComCount(_loc4_));
         var _loc5_:int = 0;
         var _loc3_:int = int(_loc1_.countList[0]);
         if(GPControl.getInstance().myGPData.vipStatus == 1)
         {
            _loc3_ += _loc1_.countList[1];
         }
         _loc5_ = _loc3_ - _loc2_;
         m_txtHardRest.visible = true;
         m_txtHardRest.text = "剩余次数:" + _loc5_ + "次";
         _loc4_ = 131902;
         _loc1_ = AdventureModel.getInstance().getDataById(_loc4_);
         if(!_loc1_ || _loc1_.isLimit != 1)
         {
            m_txtNormalRest.visible = false;
            return;
         }
         _loc2_ = int(GameData.g_comPassList.getPassComCount(_loc4_));
         _loc5_ = 0;
         _loc3_ = int(_loc1_.countList[0]);
         if(GPControl.getInstance().myGPData.vipStatus == 1)
         {
            _loc3_ += _loc1_.countList[1];
         }
         _loc5_ = _loc3_ - _loc2_;
         m_txtNormalRest.visible = true;
         m_txtNormalRest.text = "剩余次数:" + _loc5_ + "次";
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         readyToUpdateWhenMainData();
      }
   }
}

