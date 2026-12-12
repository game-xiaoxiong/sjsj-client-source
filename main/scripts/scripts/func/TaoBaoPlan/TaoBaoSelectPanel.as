package func.TaoBaoPlan
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   
   public class TaoBaoSelectPanel extends CommonWindow
   {
      
      private var m_rewardVec:Vector.<F_absGrid>;
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancle:SimpleButton;
      
      private var m_selectIndex:int;
      
      public function TaoBaoSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         var _loc2_:PropBaseData = null;
         super.abs_initChildrenName();
         m_rewardVec = new Vector.<F_absGrid>();
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            _loc1_ = TaoBaoPlanControl.getInstance().getLotteryBigReward(_loc3_);
            _loc2_ = GameData.g_propList.getProp(_loc1_[0]);
            _loc2_.curHeapNum = _loc1_[1];
            if(_loc1_[0] == 620024 || _loc1_[0] == 620034)
            {
               _loc2_.quality = 6;
               _loc2_.beastAbility = 20;
            }
            m_rewardVec.push(new F_absGrid(0,m_mainView["fla_mcGrid" + _loc3_]));
            m_rewardVec[_loc3_].addEventListener("click",onClick);
            m_rewardVec[_loc3_].addOrUpdateIcon(_loc2_);
            _loc3_++;
         }
         m_btnSure = m_mainView["fla_btnOk"];
         m_btnSure.addEventListener("click",onSure);
         m_btnCancle = m_mainView["fla_btnCancle"];
         m_btnCancle.addEventListener("click",onCancle);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc2_:int = m_rewardVec.indexOf(F_absGrid(param1.currentTarget));
         m_selectIndex = _loc2_ + 1;
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            m_rewardVec[_loc3_].setUnSelectEffect();
            _loc3_++;
         }
         m_rewardVec[_loc2_].setSelectEffect();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         TaoBaoPlanSend.requestWish(m_selectIndex);
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TaoBaoPlanPanel";
         mainViewClass = "SJ_TaoBaoPlan_Select";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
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
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Array = TaoBaoPlanControl.getInstance().m_selectList;
         _loc3_ = 0;
         while(_loc3_ < 8)
         {
            m_rewardVec[_loc3_].content.filters = null;
            m_rewardVec[_loc3_].setUnSelectEffect();
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_] == _loc3_ + 1)
               {
                  m_rewardVec[_loc3_].content.filters = ColorTool.FILTER_GREY_COLOR;
               }
               _loc2_++;
            }
            _loc3_++;
         }
         if(TaoBaoPlanControl.getInstance().m_wish != 0)
         {
            m_rewardVec[TaoBaoPlanControl.getInstance().m_wish - 1].setSelectEffect();
         }
      }
   }
}

