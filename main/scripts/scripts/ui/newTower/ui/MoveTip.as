package ui.newTower.ui
{
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonSubUI;
   import ui.newTower.data.NewTowerConfigData;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.StringUtil;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class MoveTip extends CommonSubUI
   {
      
      private var m_mcKuang:MovieClip;
      
      private var m_mcMask:MovieClip;
      
      private var m_txtFloor:F_label;
      
      private var m_mcShadow:MovieClip;
      
      private var m_gridVec:Vector.<F_absGrid> = new Vector.<F_absGrid>();
      
      public function MoveTip(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_mcKuang = m_content["fla_mcKuang"];
         m_mcMask = m_content["fla_mcMask"];
         m_txtFloor = new F_label(m_mcKuang["fla_txtBigFloor"]);
         m_txtFloor.bold = true;
         m_mcShadow = m_content["fla_mcShadow"];
         _loc4_ = 1;
         while(_loc4_ <= 2)
         {
            m_gridVec.push(new F_absGrid(_loc4_,m_mcKuang["fla_mcItemGrid" + _loc4_]));
            _loc4_++;
         }
         m_content.alpha = 0;
         m_content.visible = false;
      }
      
      public function show(param1:int, param2:Number, param3:Number) : void
      {
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         m_mcKuang.x = param2;
         m_mcKuang.y = param3;
         m_mcMask.x = param2;
         m_mcMask.y = param3;
         m_mcShadow.x = param2;
         m_mcShadow.y = param3;
         m_txtFloor.text = StringUtil.format("{0}重楼",CommonUtils.getChineseNumStr(param1));
         var _loc4_:Vector.<PropBaseData> = NewTowerConfigData.getInstance().getLayerDataItem(param1 * 10).bigRewardVec;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            m_gridVec[_loc5_].visible = true;
            m_gridVec[_loc5_].addOrUpdateIcon(_loc4_[_loc5_]);
            _loc5_++;
         }
         _loc6_ = _loc5_;
         while(_loc6_ < 2)
         {
            m_gridVec[_loc6_].visible = false;
            _loc6_++;
         }
         TweenUtil.tweenTo(m_content,0.3,{"alpha":1});
         m_content.visible = true;
      }
      
      public function hide() : void
      {
         m_content.alpha = 0;
         m_content.visible = false;
      }
   }
}

