package func.zhenZhangLiao
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.ThirteenHours.ChangleItem;
   import func.ThirteenHours.ThirteenHoursControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class ZhenZhangLiaoTaskPanel extends CommonWindow
   {
      
      private var m_mcProgress:MovieClip;
      
      private var m_starList:Vector.<MovieClip>;
      
      private var m_fireList:Vector.<MovieClip>;
      
      private var m_redPointList:Vector.<MovieClip>;
      
      private var m_btnSignReward:SimpleButton;
      
      private var m_gridSignReward:F_absGrid;
      
      private var m_mcHad:MovieClip;
      
      private var m_taskList:Vector.<ChangleItem>;
      
      private var m_signCount:int = 0;
      
      public function ZhenZhangLiaoTaskPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_starList = new Vector.<MovieClip>();
         m_fireList = new Vector.<MovieClip>();
         m_redPointList = new Vector.<MovieClip>();
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            m_starList.push(m_mainView["fla_mcStar" + _loc4_]);
            m_starList[_loc4_].gotoAndStop(1);
            m_starList[_loc4_].addEventListener("click",onSignReward1);
            m_fireList.push(m_mainView["fla_mcFire" + _loc4_]);
            m_fireList[_loc4_].gotoAndStop(1);
            m_redPointList.push(m_mainView["fla_mSignRedPoint" + _loc4_]);
            m_redPointList[_loc4_].visible = false;
            _loc4_++;
         }
         m_gridSignReward = new F_absGrid(0,m_mainView["fla_gridGetReward"]);
         var _loc2_:Object = ThirteenHoursControl.getInstance().getAutumnHarvestFruitDataById(1);
         var _loc5_:Array = StringUtil.extractStringToArray(_loc2_["SignReward"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(_loc5_[0]);
         m_gridSignReward.addOrUpdateIcon(_loc1_);
         m_btnSignReward = m_mainView["fla_btnGetReward"];
         m_btnSignReward.addEventListener("click",onSignReward);
         m_mcHad = m_mainView["fla_mcHad"];
         m_mcHad.visible = false;
         m_taskList = new Vector.<ChangleItem>();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_taskList.push(new ChangleItem(m_mainView["fla_mcChangle" + (_loc3_ + 1)],_loc3_ + 1));
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_mcProgress.gotoAndStop(1);
         m_signCount = ThirteenHoursControl.getInstance().m_signCount;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_taskList[_loc1_].update();
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            m_starList[_loc2_].gotoAndStop(1);
            m_fireList[_loc2_].gotoAndStop(1);
            if(m_signCount >= _loc2_ + 1)
            {
               m_starList[_loc2_].gotoAndStop(2);
               m_fireList[_loc2_].gotoAndStop(2);
            }
            m_redPointList[_loc2_].visible = false;
            _loc2_++;
         }
         if(m_signCount < 7)
         {
            m_redPointList[m_signCount].visible = ThirteenHoursControl.getInstance().m_canSignToday;
         }
         m_mcHad.visible = ThirteenHoursControl.getInstance().m_signReward;
         m_btnSignReward.visible = !ThirteenHoursControl.getInstance().m_signReward;
         if(ThirteenHoursControl.getInstance().m_signCount >= 7)
         {
            m_btnSignReward.filters = null;
         }
         else
         {
            m_btnSignReward.filters = ColorTool.FILTER_GREY_COLOR;
         }
         m_mcProgress.gotoAndStop(int(m_signCount * 10));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ZhenZhangLiao";
         mainViewClass = "SJ_ZhenZhangLiao_Progress";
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
      
      private function onSignReward1(param1:MouseEvent) : void
      {
         var _loc2_:int = m_starList.indexOf(MovieClip(param1.currentTarget));
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(_loc2_ + 1);
      }
      
      private function onSignReward(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requestAutumnHarvestSignReward(8);
      }
   }
}

