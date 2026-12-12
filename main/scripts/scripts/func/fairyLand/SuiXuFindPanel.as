package func.fairyLand
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class SuiXuFindPanel extends CommonWindow
   {
      
      private var m_tip:F_itemTip;
      
      private var m_passItemVec:Vector.<SuiXuFindItem>;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnGet:SimpleButton;
      
      private var m_mcHad:MovieClip;
      
      public function SuiXuFindPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 420;
         m_mainView.y = 335;
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>岁序寻踪活动规则：</font>\n<font color=\'#00FF00\'>1.</font>副本在指定的时间开放挑战，每次挑战消耗活力*3。\n<font color=\'#00FF00\'>2.</font>首次成功挑战副本，即可获得首通奖励.\n<font color=\'#00FF00\'>3.</font>成功通关所有副本后，还可额外领取寻踪秘宝大奖！小武将记得在通关后手动领取噢~";
         m_passItemVec = new Vector.<SuiXuFindItem>();
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            m_passItemVec.push(new SuiXuFindItem(m_mainView["fla_mcPass" + _loc3_],_loc3_ + 1));
            _loc3_++;
         }
         var _loc1_:Object = FairyLandControl.getInstance().getAdventureDataById(1);
         var _loc2_:Array = CommonUtils.readRewardArrFromXML(_loc1_["Reward2"]);
         m_gridVec = new Vector.<F_absGrid>();
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc4_]));
            m_gridVec[_loc4_ - 1].addOrUpdateIcon(_loc2_[_loc4_ - 1]);
            _loc4_++;
         }
         m_btnGet = m_mainView["fla_btnGet"];
         m_btnGet.addEventListener("click",onGetReward);
         m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
         m_mcHad = m_mainView["fla_mcGeted"];
         m_mcHad.visible = false;
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         FairyLandSend.requestReward(0);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Array = FairyLandControl.getInstance().m_adventureList;
         var _loc2_:int = 0;
         if(_loc1_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < 10)
            {
               m_passItemVec[_loc3_].update();
               if(_loc1_[_loc3_][1] == 1)
               {
                  _loc2_ += 1;
               }
               _loc3_++;
            }
         }
         m_mcHad.visible = FairyLandControl.getInstance().m_bigReward;
         if(_loc2_ >= 10)
         {
            m_btnGet.filters = null;
            m_btnGet.visible = !FairyLandControl.getInstance().m_bigReward;
         }
         else
         {
            m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnGet.visible = true;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SuiXuFindPanel";
         mainViewClass = "SJ_SuiXuFind_Main";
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
   }
}

