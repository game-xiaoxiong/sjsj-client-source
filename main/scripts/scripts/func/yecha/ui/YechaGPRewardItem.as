package func.yecha.ui
{
   import control.translateAttr.TranslateAttrControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.yecha.YechaControl;
   import func.yecha.data.YechaData;
   import func.yecha.data.YechaGPRewardConfigData;
   import func.yecha.data.YechaGPRewardConfigDataItem;
   import func.yecha.protocal.YechaExchangeSend;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   import wx.core.UIComponent;
   
   public class YechaGPRewardItem extends CommonSubUI
   {
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnReward:SimpleButton;
      
      private var m_btnUse:SimpleButton;
      
      private var m_mcEd:MovieClip;
      
      public function YechaGPRewardItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_btnReward = m_content["fla_btn"];
         m_btnReward.addEventListener("click",onMouseClick);
         m_btnUse = m_content["fla_btnUse"];
         m_mcEd = m_content["fla_mcEd"];
         m_mcEd.mouseChildren = false;
         m_mcEd.mouseEnabled = false;
         m_btnUse.addEventListener("click",onUseClick);
      }
      
      private function onUseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_uiIndex - 1;
         TranslateAttrControl.getInstance().openPanel(_loc2_);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:YechaData = YechaControl.getInstance().funcData;
         var _loc3_:YechaGPRewardConfigDataItem = YechaGPRewardConfigData.getInstance().getItem(m_uiIndex);
         if(m_uiIndex == 1)
         {
            if(_loc2_.gpMonth - _loc2_.rewardedMonth <= 0)
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("开通GP将会继续赠送夜明珠");
               return;
            }
            if(CommonUtils.checkBagEnoughWithPropVec(_loc3_.rewardVec))
            {
               YechaExchangeSend.request_yecha_gp_reward(m_uiIndex);
            }
         }
         else if(_loc3_.month <= _loc2_.gpMonth)
         {
            if(CommonUtils.checkBagEnoughWithPropVec(_loc3_.rewardVec))
            {
               YechaExchangeSend.request_yecha_gp_reward(m_uiIndex);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活动期间开通GP月数不足");
         }
      }
      
      override public function abs_update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         super.abs_update();
         var _loc4_:PropBaseData = GameData.g_propList.getProp(18109);
         var _loc5_:YechaGPRewardConfigDataItem = YechaGPRewardConfigData.getInstance().getItem(m_uiIndex);
         if(_loc5_.rewardVec.length > 1)
         {
            m_gridVec[0].x = -13;
            m_gridVec[1].x = 28;
            m_gridVec[1].visible = true;
         }
         else
         {
            m_gridVec[0].x = 7;
            m_gridVec[1].visible = false;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc5_.rewardVec.length)
         {
            m_gridVec[_loc3_].addOrUpdateIcon(_loc5_.rewardVec[_loc3_]);
            _loc3_++;
         }
         m_btnUse.visible = false;
         m_mcEd.visible = false;
         m_btnReward.visible = false;
         m_mcEd.visible = false;
         var _loc2_:YechaData = YechaControl.getInstance().funcData;
         if(m_uiIndex == 1)
         {
            m_btnReward.visible = true;
            if(_loc2_.gpMonth - _loc2_.rewardedMonth > 0)
            {
               m_btnReward.filters = [];
               _loc4_.curHeapNum = (_loc2_.gpMonth - _loc2_.rewardedMonth) * 500;
            }
            else
            {
               _loc4_.curHeapNum = 1;
               m_btnReward.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_gridVec[0].addOrUpdateIcon(_loc4_);
         }
         else if(_loc2_.gpRewardArr[m_uiIndex] >= 1)
         {
            m_mcEd.visible = true;
            m_btnUse.visible = true;
            _loc1_ = m_uiIndex - 1;
            if(TranslateAttrControl.getInstance().checkTranslateBallEnough(_loc1_))
            {
               m_btnUse.filters = [];
            }
            else
            {
               m_btnUse.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         else if(_loc5_.month > _loc2_.gpMonth)
         {
            m_btnReward.visible = true;
            m_btnReward.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnReward.visible = true;
            m_btnReward.filters = [];
         }
      }
   }
}

