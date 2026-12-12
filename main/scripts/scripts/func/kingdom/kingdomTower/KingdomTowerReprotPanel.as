package func.kingdom.kingdomTower
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.TowerBuildingData;
   import ui.commonComponent.CommonWindow;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class KingdomTowerReprotPanel extends CommonWindow
   {
      
      private var m_txtContent1:TextField;
      
      private var m_txtContent2:TextField;
      
      private var m_txtOutline:TextField;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_mcTitle:MovieClip;
      
      public function KingdomTowerReprotPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtContent1 = m_mainView["fla_txtContent1"];
         m_txtContent2 = m_mainView["fla_txtContent2"];
         m_txtOutline = m_mainView["fla_txtOutline"];
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         m_btnConfirm.addEventListener("click",onConfirmClick);
         m_mcTitle = m_mainView["fla_mcTitle"];
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "KingdomWorldEvent";
         mainViewClass = "KingdomWorldEvent_Report_Mc";
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc11_:String = null;
         var _loc13_:String = null;
         var _loc2_:PropBaseData = null;
         var _loc18_:KingdomTowerConfigDataItem = null;
         super.updateWhenShow();
         var _loc16_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         var _loc7_:KingdomTowerConfigDataItem = KingdomTowerConfigData.getInstance().getTodayEvent();
         var _loc17_:KingdomTowerConfigDataItem = KingdomTowerConfigData.getInstance().getItem(_loc16_.reportId);
         var _loc8_:String = _loc16_.durationReduction + "%";
         var _loc9_:String = _loc16_.arrowReduction.toString();
         var _loc10_:String = _loc16_.defenseResult == 0 ? "没有得到锻炼" : "得到了锻炼";
         var _loc12_:String = _loc16_.defenseResult == 0 ? "" : "获得战利品：神军石x1";
         var _loc1_:String = "";
         for(var _loc15_ in _loc16_.soulExpDic)
         {
            _loc13_ = _loc15_ as String;
            _loc2_ = GameData.g_goodsList.getItem(_loc13_);
            if(_loc2_)
            {
               _loc1_ += StringUtil.format("<p>{0}\t获得经验：\t{1}</p>",_loc2_.name,_loc16_.soulExpDic[_loc15_].toString());
            }
            else
            {
               _loc1_ = "";
            }
         }
         var _loc3_:String = "";
         var _loc5_:String = "";
         if(_loc7_.id - _loc16_.reportId > 1)
         {
            _loc18_ = KingdomTowerConfigData.getInstance().getItem(_loc7_.id - 1);
            if(_loc18_)
            {
               _loc11_ = _loc18_.desc;
               _loc3_ += StringUtil.format("<p>{1} {0} 进攻我们的城池！</p>",_loc11_,CommonUtils.getChangeTimeFormat(_loc18_.startTimeStamp,3));
               _loc3_ += StringUtil.format("<p>{0} 城主没有临阵指挥，士兵直接投降</p>",GameData.me.name);
               _loc3_ += StringUtil.format("<p>这次事件城内武魂没有得到任何经验</p>");
               _loc16_.defenseResult = 0;
            }
         }
         else
         {
            if(_loc17_)
            {
               _loc11_ = _loc17_.desc;
            }
            _loc3_ += StringUtil.format("<p>{1} {0} 进攻我们的城池！</p>",_loc11_,CommonUtils.getChangeTimeFormat(_loc17_.startTimeStamp,3));
            _loc3_ += StringUtil.format("<p>城墙耐久消耗：{0}</p>",_loc8_);
            _loc3_ += StringUtil.format("<p>箭塔弓箭消耗：{0}</p>",_loc9_);
            _loc5_ += StringUtil.format("<p>{1}</p><p>这次事件城内武魂{0}</p>",_loc10_,_loc12_);
            _loc5_ = _loc5_ + _loc1_;
         }
         m_txtContent1.htmlText = _loc3_;
         m_txtContent2.htmlText = _loc5_;
         var _loc4_:String = "成功抵挡住了这次攻击，主公快去加固建筑，抵挡下一次攻击。";
         var _loc14_:String = "我们没有抵挡住攻击，武魂都身心疲惫，没有得到锻炼。";
         var _loc19_:String = _loc16_.defenseResult == 0 ? _loc14_ : _loc4_;
         var _loc6_:String = _loc16_.defenseResult == 0 ? "#ff0000" : "#00ff00";
         m_txtOutline.htmlText = "<font color=\'" + _loc6_ + "\'>" + _loc19_ + "</font>";
         m_mcTitle.gotoAndStop(_loc16_.defenseResult + 1);
      }
   }
}

