package func.Poster
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import net.protocol.charge.Send;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class ChargeCAThreePanel extends CommonWindow
   {
      
      private var m_mcBg:MovieClip;
      
      private var m_btnReward:F_button;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_selectFilter:GlowFilter;
      
      private var m_index:int = 0;
      
      private var selectSlotId:int;
      
      public function ChargeCAThreePanel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         hasMask = true;
         m_barType = 2;
         resourceName = "FirstRecharge";
         mainViewClass = "SJ_FirstRecharge_Mc_Two";
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mcBg = m_mainView["fla_mcBg"];
         m_btnReward = new F_button(m_mainView["fla_btnReward"] as SimpleButton);
         m_btnReward.addEventListener("click",onReward);
         m_gunziVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_gunziVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            m_gunziVec[_loc1_].buttonMode = true;
            m_gunziVec[_loc1_].addEventListener("click",onGridClick);
            _loc1_++;
         }
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         this.update();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gunziVec.indexOf(F_absGrid(param1.currentTarget));
         m_index = _loc2_;
         this.update();
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         Send.sendGetChargeGift(FirstRechargeControl.getInstance().charge_show_tpye,selectSlotId);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_gunziVec[_loc3_].content.filters = [];
            _loc3_++;
         }
         m_gunziVec[m_index].content.filters = [m_selectFilter];
         var _loc2_:int = FirstRechargeControl.getInstance().charge_show_tpye;
         var _loc1_:ChargeACData = FirstRechargeControl.getInstance().getRewardDataByIndex(_loc2_);
         if(_loc2_ >= 202410)
         {
            m_mcBg.gotoAndStop(2);
            m_gunziVec[2].visible = true;
         }
         else
         {
            m_mcBg.gotoAndStop(1);
            m_gunziVec[2].visible = false;
         }
         var _loc5_:Array = _loc1_.soulIDTwo[0];
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            m_gunziVec[_loc4_].addOrUpdateIconByPropId(_loc5_[_loc4_]);
            _loc4_++;
         }
         selectSlotId = _loc5_[m_index];
      }
   }
}

