package ui.catchCat
{
   import control.catchCat.CatchCatData;
   import control.catchCat.CatchCatModule;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.catchCat.Send;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class CatchCatItem
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_mcOutOfTime:MovieClip;
      
      private var m_mcQuestion:MovieClip;
      
      private var m_mcReward:MovieClip;
      
      private var m_mcIconHolder:MovieClip;
      
      private var m_txtRiQiDe:F_label;
      
      private var m_btnFrame:F_button;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_tip:F_itemTip;
      
      public function CatchCatItem(param1:int, param2:MovieClip)
      {
         super();
         this.m_index = param1;
         this.m_content = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_mcOutOfTime = m_content["fla_mcOutOfTime"] as MovieClip;
         m_mcOutOfTime.mouseEnabled = false;
         m_mcOutOfTime.mouseChildren = false;
         m_mcQuestion = m_content["fla_mcQuestion"] as MovieClip;
         m_mcQuestion.mouseEnabled = false;
         m_mcQuestion.mouseChildren = false;
         m_mcReward = m_content["fla_mcReward"] as MovieClip;
         m_mcReward.mouseEnabled = false;
         m_mcReward.mouseChildren = false;
         m_mcIconHolder = m_content["fla_mcIconHolder"] as MovieClip;
         m_mcIconHolder.mouseEnabled = false;
         m_mcIconHolder.mouseChildren = false;
         m_resetBitmap = new ResetBitmap();
         this.m_mcIconHolder.addChild(this.m_resetBitmap);
         m_txtRiQiDe = new F_label(m_content["fla_txtRiQiDe"] as TextField);
         m_btnFrame = new F_button(m_content["fla_btnFrame"] as SimpleButton);
         m_tip = new F_itemTip(m_btnFrame.button);
         m_tip.tipContent = "";
         m_btnFrame.addEventListener("click",onMouseClick);
      }
      
      public function refresh() : void
      {
         var _loc4_:CatchCatData = CatchCatModule.getInstance().getCatchCatDataByIndex(this.m_index);
         m_mcOutOfTime.visible = false;
         m_mcQuestion.visible = false;
         m_mcReward.visible = false;
         var _loc3_:int = _loc4_.date;
         var _loc1_:int = _loc3_ / 100 % 100;
         var _loc2_:int = _loc3_ % 100;
         m_txtRiQiDe.text = _loc1_ + "月" + _loc2_ + "日";
         m_btnFrame.button.filters = null;
         m_resetBitmap.filters = null;
         switch(_loc4_.state)
         {
            case 0:
               m_tip.tipContent = "今天不是开启谜题的日期哟~";
               m_resetBitmap.getBitmapDataByStr("Fla_CatchCatSmallCat_Png");
               m_btnFrame.button.filters = ColorTool.FILTER_GREY_COLOR;
               m_resetBitmap.filters = ColorTool.FILTER_GREY_COLOR;
               break;
            case 1:
               m_tip.tipContent = "点击查看今天躲猫猫谜题哟~";
               m_resetBitmap.getBitmapDataByStr("Fla_CatchCatSmallCat_Png");
               m_mcQuestion.visible = true;
               break;
            case 2:
               m_tip.tipContent = "快去寻找答案吧！";
               m_resetBitmap.getBitmapDataByStr("Fla_CatchCatSmallCat_Png");
               break;
            case 3:
               m_tip.tipContent = "任务达成，点击可领奖哦";
               m_resetBitmap.getBitmapDataByStr(_loc4_.headPic);
               m_mcReward.visible = true;
               break;
            case 4:
               m_tip.tipContent = "奖励已领，明天记得来玩躲猫猫哦";
               m_resetBitmap.getBitmapDataByStr(_loc4_.headPic);
               break;
            case 5:
               m_tip.tipContent = "很遗憾，这个谜题已过期";
               m_resetBitmap.getBitmapDataByStr("Fla_CatchCatSmallCat_Png");
               m_mcOutOfTime.visible = true;
               m_btnFrame.button.filters = ColorTool.FILTER_GREY_COLOR;
               m_resetBitmap.filters = ColorTool.FILTER_GREY_COLOR;
               break;
            case 6:
               m_tip.tipContent = "快去寻找答案吧！";
               m_resetBitmap.getBitmapDataByStr("Fla_CatchCatSmallCat_Png");
         }
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:CatchCatData = CatchCatModule.getInstance().getCatchCatDataByIndex(this.m_index);
         switch(_loc2_.state)
         {
            case 0:
               CatchCatModule.getInstance().showCatInfoByIndex(-1);
               break;
            case 1:
               Send.sendAcceptHide(_loc2_.id);
               CatchCatModule.getInstance().showCatInfoByIndex(this.m_index);
               break;
            case 2:
               CatchCatModule.getInstance().showCatInfoByIndex(this.m_index);
               break;
            case 3:
               Send.sendGetDailyReward(_loc2_.id);
               CatchCatModule.getInstance().showCatInfoByIndex(this.m_index);
               break;
            case 4:
            case 6:
               CatchCatModule.getInstance().showCatInfoByIndex(this.m_index);
               break;
            case 5:
               CatchCatModule.getInstance().showCatInfoByIndex(this.m_index);
               CatchCatModule.getInstance().showReopenPanel(_loc2_.id);
         }
      }
   }
}

