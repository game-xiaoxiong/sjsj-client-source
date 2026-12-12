package func.dragonVally.ui.dragonCamp
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.dragonGame.DragonGameController;
   import func.dragonGame.DragonGameItemInfo;
   import func.dragonVally.DragonVallyModule;
   import ui.commonComponent.CommonNumDialogControl;
   import ui.commonComponent.SelectNumDialogParam;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class TrainItemUI
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtDragonCount:TextField;
      
      private var m_txtResCount:TextField;
      
      private var m_btnTrain:SimpleButton;
      
      private var m_perResNum:int = 100;
      
      private var m_txtTip:F_label;
      
      private var m_selectNum:int;
      
      public function TrainItemUI(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_txtDragonCount = m_content["fla_txtDragonCount"];
         m_txtResCount = m_content["fla_txtResCount"];
         m_txtResCount.text = m_perResNum.toString();
         m_btnTrain = m_content["fla_btnTrain"];
         m_btnTrain.addEventListener("click",onMouseClick);
         m_txtTip = new F_label(m_content["fla_txtTip"]);
         m_txtTip.text = "";
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = DragonVallyModule.getInstance().getTrainStatus(m_index - 1);
         switch(_loc2_)
         {
            case 0:
            case 1:
               openSelectNumDialog();
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
               CommonUtils.checkBagEnoughWithNum(1,0);
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("肉块不足");
         }
      }
      
      private function openSelectNumDialog() : void
      {
         DragonGameItemInfo.m_iSeleted = m_index;
         var _loc2_:SelectNumDialogParam = new SelectNumDialogParam();
         _loc2_.title = "选择驯龙次数";
         _loc2_.tip = "";
         _loc2_.resType = 102;
         _loc2_.perNum = m_perResNum;
         _loc2_.okCallback = okCallback;
         var _loc1_:int = DragonVallyModule.getInstance().getDragonCount(m_index - 1) / 3;
         _loc2_.maxLimit = _loc1_;
         _loc2_.content = "每驯3只恐龙获得一张龙兵卡\n当前你最多可驯龙 " + _loc1_ + " 次";
         CommonNumDialogControl.getInstance().openDialog(_loc2_);
      }
      
      private function okCallback(param1:int) : void
      {
         m_selectNum = param1;
         DragonGameController.getInstance().openGamePanel(afterTrain);
      }
      
      private function afterTrain(param1:int) : void
      {
         DragonVallyModule.getInstance().requestStartTrain(m_index,m_selectNum,param1);
      }
      
      public function update() : void
      {
         m_txtDragonCount.text = DragonVallyModule.getInstance().getDragonCount(m_index - 1).toString();
         var _loc1_:int = DragonVallyModule.getInstance().getTrainStatus(m_index - 1);
         switch(_loc1_)
         {
            case 0:
            case 1:
               m_txtTip.text = "";
               m_btnTrain.filters = [];
               break;
            case 2:
               m_txtTip.text = "背包已满";
               m_btnTrain.filters = ColorTool.FILTER_GREY_COLOR;
               break;
            case 3:
               m_txtTip.text = "资源不足";
               m_btnTrain.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}

