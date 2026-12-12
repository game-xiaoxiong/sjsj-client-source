package func.hell.hellMap.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapData;
   import func.hell.hellMap.data.HellMapLevelConfigData;
   import func.hell.hellMap.data.HellMapLevelConfigDataItem;
   import func.soulChangePanel.SoulChangePanelControl;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.adventure.QuickBuySlot;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class HellMapFuncPanel extends CommonSubUI
   {
      
      private var m_mcCampIcon:MovieClip;
      
      private var m_txtReputation:TextField;
      
      private var m_progressReputation:MovieClip;
      
      private var m_gridExchangeItem:F_absGrid;
      
      private var m_txtExchangeItem:TextField;
      
      private var m_funcData:HellMapData;
      
      private var m_funcBtnVec:Vector.<SimpleButton> = new Vector.<SimpleButton>();
      
      private var m_txtProgress:TextField;
      
      private var m_btnPosArr:Array = [];
      
      private var m_mcBtnGroup:MovieClip;
      
      public function HellMapFuncPanel(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_funcData = HellMapControl.getInstance().funcData;
         new QuickBuySlot(m_content["fla_mcWood"],7);
         new QuickBuySlot(m_content["fla_mcFood"],9);
         m_mcCampIcon = m_content["fla_mcCamp"];
         m_mcCampIcon.gotoAndStop(3);
         m_txtReputation = m_content["fla_txtReputation"];
         m_txtExchangeItem = m_content["fla_txtExchangeNum"];
         m_progressReputation = m_content["fla_mcProgress"];
         m_progressReputation.gotoAndStop(1);
         m_txtProgress = m_content["fla_txtProgress"];
         m_gridExchangeItem = new F_absGrid(0,m_content["fla_gridExchangeItem"]);
         m_gridExchangeItem.addOrUpdateIconByPropId(30122);
         m_mcBtnGroup = m_content["fla_mcBtnGroup"];
         m_mcBtnGroup.addEventListener("rollOver",onMouseOver);
         m_mcBtnGroup.addEventListener("rollOut",onMouseOut);
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            m_funcBtnVec.push(m_mcBtnGroup["fla_btnFunc" + _loc4_]);
            m_funcBtnVec[_loc4_ - 1].addEventListener("click",onMouseClick);
            if(_loc4_ != 1)
            {
               m_funcBtnVec[_loc4_ - 1].y = m_funcBtnVec[0].y;
               m_funcBtnVec[_loc4_ - 1].visible = false;
               m_funcBtnVec[_loc4_ - 1].mouseEnabled = false;
            }
            _loc4_++;
         }
         countBtnPos();
      }
      
      protected function onBtnOut(param1:MouseEvent) : void
      {
      }
      
      protected function onBtnOver(param1:MouseEvent) : void
      {
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.currentTarget == m_mcBtnGroup)
         {
            _loc2_ = 0;
            while(_loc2_ < m_funcBtnVec.length)
            {
               if(_loc2_ != 0)
               {
                  m_funcBtnVec[_loc2_].visible = true;
                  m_funcBtnVec[_loc2_].mouseEnabled = false;
                  TweenUtil.tweenTo(m_funcBtnVec[_loc2_],0.4,{
                     "y":m_funcBtnVec[0].y,
                     "autoAlpha":0
                  });
               }
               _loc2_++;
            }
         }
      }
      
      private function countBtnPos() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_funcBtnVec.length)
         {
            _loc2_ = _loc1_;
            _loc3_ = 0;
            while(_loc2_ > 0)
            {
               _loc3_ += m_funcBtnVec[_loc2_].height;
               _loc2_--;
            }
            _loc3_ += 5 * _loc2_;
            _loc3_ = -_loc3_;
            m_btnPosArr.push(_loc3_);
            _loc1_++;
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.currentTarget == m_mcBtnGroup)
         {
            _loc2_ = 0;
            while(_loc2_ < m_funcBtnVec.length)
            {
               if(_loc2_ != 0)
               {
                  m_funcBtnVec[_loc2_].visible = true;
                  m_funcBtnVec[_loc2_].mouseEnabled = true;
                  m_funcBtnVec[_loc2_].alpha = 0;
                  TweenUtil.tweenTo(m_funcBtnVec[_loc2_],0.4,{
                     "y":m_btnPosArr[_loc2_],
                     "alpha":1
                  });
               }
               _loc2_++;
            }
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget as SimpleButton)
         {
            case m_funcBtnVec[0]:
               SoulChangePanelControl.getInstance().openPanel();
               break;
            case m_funcBtnVec[1]:
               ModuleManager.getInstance().openPanel(StaticModule.name_SkillLearn);
               break;
            case m_funcBtnVec[2]:
               StaticModule.BackPackModule.openOrClosePanel();
               break;
            case m_funcBtnVec[3]:
               if(m_funcData.testStatus == 3)
               {
                  HellMapControl.getInstance().openHellMissionPanel();
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("通关冥界之门，选择了阵营，才可以接受任务委托");
               }
         }
      }
      
      private function onPackClick(param1:MouseEvent) : void
      {
      }
      
      public function update() : void
      {
         if(m_funcData.testStatus < 3)
         {
            m_mcCampIcon.gotoAndStop(3);
         }
         else
         {
            m_mcCampIcon.gotoAndStop(m_funcData.camp);
         }
         m_txtExchangeItem.text = "x" + m_funcData.exchangeNum;
         var _loc1_:HellMapLevelConfigDataItem = HellMapLevelConfigData.getInstance().getItemByReputation(m_funcData.reputation);
         if(_loc1_)
         {
            m_txtReputation.text = _loc1_.titleName;
            updateProgress(m_funcData.reputation,_loc1_.reputationEnd);
         }
      }
      
      private function updateProgress(param1:int, param2:int) : void
      {
         var _loc3_:int = param1 / param2 * m_progressReputation.totalFrames;
         m_progressReputation.gotoAndStop(_loc3_);
         m_txtProgress.text = StringUtil.format("{0}/{1}",param1,param2);
      }
   }
}

