package func.sportGameThird.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportChiBiData;
   import func.sportGameThird.data.SportGameChibiConfigData;
   import func.sportGameThird.data.SportGameChibiConfigDataItem;
   import func.sportGameThird.protocal.ChiBiSend;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class SportGameItemChiBi extends CommonSubUI
   {
      
      private var m_mcDefeat:MovieClip;
      
      private var m_mcBoat:MovieClip;
      
      private var m_mcTreasure:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_dataItem:SportGameChibiConfigDataItem;
      
      private var m_data:SportChiBiData;
      
      private var m_pd:PropBaseData;
      
      public function SportGameItemChiBi(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcDefeat = m_content["fla_mcDefeat"];
         m_mcBoat = m_content["fla_mcBoat"];
         m_mcTreasure = m_content["fla_mcTreasure"];
         m_tip = new F_itemTip(m_content["fla_mcTip"]);
         m_tip.addEventListener("click",onTreasureClick);
         m_mcTreasure.gotoAndStop(1);
         m_mcTreasure.buttonMode = true;
         m_mcBoat.buttonMode = true;
         m_mcBoat.addEventListener("click",onEnterPass);
         m_mcDefeat.visible = false;
         m_mcDefeat.mouseEnabled = false;
         m_mcDefeat.mouseChildren = false;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_mcBoat.filters = [ColorTool.YELLOW_GLOWFILTER];
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcBoat.filters = [];
      }
      
      private function onTreasureClick(param1:MouseEvent) : void
      {
         m_dataItem = SportGameChibiConfigData.getInstance().getItemByIndex(m_uiIndex);
         m_data = SportGameThirdControl.getInstance().dataChiBi;
         switch(m_data.passDic[m_dataItem.passId])
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请先通关上一个副本");
               break;
            case 1:
               ChiBiSend.request_campaign_reward(m_dataItem.passId);
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("奖励已领取，下周再来吧~");
               break;
            default:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("请先通关上一个副本");
         }
      }
      
      private function onEnterPass(param1:MouseEvent) : void
      {
         m_dataItem = SportGameChibiConfigData.getInstance().getItemByIndex(m_uiIndex);
         m_data = SportGameThirdControl.getInstance().dataChiBi;
         var _loc2_:SportGameChibiConfigDataItem = m_data.curCfgPoint;
         if(_loc2_ && m_uiIndex > _loc2_.pointIndex)
         {
            return;
         }
         switch(m_data.passDic[m_dataItem.passId])
         {
            case 1:
            case 2:
               break;
            default:
               if(SportGameThirdControl.getInstance()._leftCount >= 3)
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("挑战次数不足");
                  return;
               }
               switch(m_data.gameStatus)
               {
                  case 0:
                     SportGameThirdControl.getInstance().openPanel(10);
                     break;
                  case 1:
                     SportGameThirdControl.getInstance().openPanel(9);
                     break;
                  case 2:
                     SportGameThirdControl.getInstance().openPanel(10);
               }
               return;
         }
         PromptControl.getInstance().autoDestroyTextAtMousePosition("已攻破");
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         this.update();
      }
      
      public function update() : void
      {
         m_mcBoat.addEventListener("mouseOut",onMouseOut);
         m_mcBoat.addEventListener("mouseOver",onMouseOver);
         m_dataItem = SportGameChibiConfigData.getInstance().getItemByIndex(m_uiIndex);
         m_data = SportGameThirdControl.getInstance().dataChiBi;
         switch(m_data.passDic[m_dataItem.passId])
         {
            case 0:
               m_mcDefeat.visible = false;
               m_mcTreasure.gotoAndStop(1);
               break;
            case 1:
               m_mcDefeat.visible = true;
               m_mcTreasure.gotoAndStop(2);
               break;
            case 2:
               m_mcDefeat.visible = true;
               m_mcTreasure.gotoAndStop(3);
               break;
            default:
               m_mcDefeat.visible = false;
               m_mcTreasure.gotoAndStop(1);
         }
         var _loc1_:SportGameChibiConfigDataItem = m_data.curCfgPoint;
         m_mcBoat.filters = null;
         if(_loc1_ && m_uiIndex > _loc1_.pointIndex)
         {
            m_mcBoat.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcBoat.removeEventListener("mouseOut",onMouseOut);
            m_mcBoat.removeEventListener("mouseOver",onMouseOver);
         }
         var _loc4_:SportGameChibiConfigDataItem = SportGameChibiConfigData.getInstance().getItemByPassId(m_dataItem.passId);
         var _loc2_:int = int(_loc4_.rewardList[0].itemId);
         var _loc3_:int = int(_loc4_.rewardList[0].curHeapNum);
         this.m_pd = GameData.g_propList.getProp(_loc2_);
         m_tip.tipContent = "<font color=\'#FFFF00\'>奖励包含:</font>\n" + this.m_pd.name + "*" + _loc3_;
      }
   }
}

