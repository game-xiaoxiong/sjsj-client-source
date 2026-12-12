package func.OrbmentStoneActivity
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import func.orbment.OrbmentModule;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.StringUtil;
   
   public class OrbmentStoneCrystalPanel extends CommonWindow
   {
      
      private static var STONE_ARR:Array;
      
      private var m_index:int;
      
      private var m_btnCrystal:SimpleButton;
      
      private var m_btnBuyCrystal:SimpleButton;
      
      private var m_stone:MovieClip;
      
      private var m_stoneList:Array = ["地","水","火","风","暗","雷","冰"];
      
      private var m_txtName:TextField;
      
      private var m_txtCost:TextField;
      
      private var m_stoneNum:int;
      
      public function OrbmentStoneCrystalPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(65);
         STONE_ARR = StringUtil.extractStringToNumberArray(_loc1_["Param2"]);
         m_btnCrystal = m_mainView["fla_btnCrystal"];
         m_btnBuyCrystal = m_mainView["fla_btnBuyOrbment"];
         m_btnCrystal.addEventListener("click",onClick);
         m_btnBuyCrystal.addEventListener("click",onBuyCrystal);
         m_stone = m_mainView["fla_mcType"];
         m_txtName = m_mainView["fla_textName"];
         m_txtCost = m_mainView["fla_textCost"];
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         if(m_stoneNum < STONE_ARR[m_index - 1])
         {
            PromptControl.getInstance().autoDestroyText("星魂碎片数量不够");
            return;
         }
         _loc3_ = "确认熔炼<font color=\'#FF0000\'>" + m_stoneList[m_index - 1] + "星魂碎片*" + STONE_ARR[m_index - 1] + "</font>激活<font color=\'#FF0000\'>" + m_stoneList[m_index - 1] + "属性水晶</font>吗？";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"提示",2,confirmClick);
         _loc2_.yesLabel = "确定";
         _loc2_.noLabel = "取消";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onBuyCrystal(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
      
      private function confirmClick() : void
      {
         OrbmentStoneActivitySend.requestActivity(m_index);
      }
      
      public function setData(param1:int) : void
      {
         this.m_index = param1;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OrbmentStoneActivity";
         mainViewClass = "SJ_Activate_MC";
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
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_stone.gotoAndStop(m_index);
         m_stoneNum = OrbmentModule.getInstance().getItemNum(m_index * 1000);
         m_txtName.text = m_stoneList[m_index - 1];
         if(m_stoneNum < STONE_ARR[m_index - 1])
         {
            m_txtCost.htmlText = "<font color = \'#FF0000\'>" + m_stoneNum + "</font>/" + STONE_ARR[m_index - 1];
         }
         else
         {
            m_txtCost.htmlText = m_stoneNum + "/" + STONE_ARR[m_index - 1];
         }
      }
   }
}

