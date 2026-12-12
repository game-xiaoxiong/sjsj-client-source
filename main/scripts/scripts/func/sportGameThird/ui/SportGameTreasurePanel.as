package func.sportGameThird.ui
{
   import control.JumpToModuleControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportActivityData;
   import func.sportGameThird.data.SportGameActivityConfigData;
   import func.sportGameThird.data.SportGameActivityConfigDataItem;
   import func.sportGameThird.protocal.SportSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class SportGameTreasurePanel extends CommonWindow
   {
      
      private var m_data:SportActivityData;
      
      private var m_btnGoVec:Vector.<SimpleButton>;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnTreasure:SimpleButton;
      
      public function SportGameTreasurePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_gridVec = new Vector.<F_absGrid>();
         m_btnGoVec = new Vector.<SimpleButton>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_btnGoVec.push(m_mainView["fla_btnGo" + _loc1_]);
            m_btnGoVec[_loc1_ - 1].addEventListener("click",onGoClick);
            _loc1_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc2_]));
            _loc2_++;
         }
         m_data = SportGameThirdControl.getInstance().dataActivity;
         m_btnTreasure = m_mainView["fla_btnTreasure"];
         m_btnTreasure.addEventListener("click",onMouseClick);
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget)
         {
            case m_btnGoVec[0]:
               SportGameThirdControl.getInstance().openPanel(1,{"PARAM_SELECT_INDEX":1});
               break;
            case m_btnGoVec[1]:
               this.hide();
               KingdomModule.getInstance().openPanel();
               break;
            case m_btnGoVec[2]:
               this.hide();
               JumpToModuleControl.jumpToHunterSoul(10014);
         }
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(m_data.checkTreasureOpen())
         {
            if(CommonUtils.checkBagEnoughWithNum(1,0,0,false))
            {
               SportSend.request_chest_pass_enter();
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请至少预留一个格子再去搜寻宝箱~");
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("还没到开启时间~");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SportGameTreasure";
         mainViewClass = "SportGameTreasure_Mainview_Mc";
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
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc2_:int = 0;
         super.updateWhenShow();
         var _loc1_:SportGameActivityConfigDataItem = SportGameActivityConfigData.getInstance().getItem(2);
         _loc2_ = 0;
         while(_loc2_ < m_gridVec.length)
         {
            if(_loc2_ < _loc1_.propRewardVec.length)
            {
               m_gridVec[_loc2_].addOrUpdateIconByPropId(_loc1_.propRewardVec[_loc2_].itemId);
            }
            _loc2_++;
         }
         if(m_data.checkTreasureOpen())
         {
            m_btnTreasure.filters = [];
         }
         else
         {
            m_btnTreasure.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}

