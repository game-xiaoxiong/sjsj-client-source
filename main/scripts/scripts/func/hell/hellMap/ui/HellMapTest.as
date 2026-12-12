package func.hell.hellMap.ui
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapData;
   import func.hell.hellMap.data.HellMapTestConfigData;
   import func.hell.hellMap.data.HellMapTestConfigDataItem;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class HellMapTest extends CommonWindow
   {
      
      private var m_txtQues:F_label;
      
      private var m_mcChoose:ChooseSubUI;
      
      private var m_mcResult:ResultSubUI;
      
      private var m_funcData:HellMapData;
      
      private var m_btnStart:SimpleButton;
      
      private var m_isStart:Boolean = false;
      
      public function HellMapTest()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_funcData = HellMapControl.getInstance().funcData;
         m_txtQues = new F_label(m_mainView["fla_txtQues"]);
         m_mcChoose = new ChooseSubUI(m_mainView["fla_mcChoose"],this,0);
         m_mcResult = new ResultSubUI(m_mainView["fla_mcResult"],this,0);
         m_btnStart = m_mainView["fla_btnStart"];
         m_btnStart.addEventListener("click",onStartClick);
         m_mcChoose.visible = false;
         m_mcResult.visible = false;
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         m_isStart = true;
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellMapTest";
         mainViewClass = "HellMapTest_Mainview_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         readyToUpdateWhenMainData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:HellMapTestConfigDataItem = HellMapTestConfigData.getInstance().getItem(m_funcData.curQuesId);
         if(m_isStart == false && m_funcData.curQuesId == 1)
         {
            m_btnStart.visible = true;
            m_btnStart.mouseEnabled = true;
            m_txtQues.text = "冥界征程危险重重，地形曲折复杂，老夫将会向你推荐一条适合的道，在这之前先完成以下的测试";
            return;
         }
         m_btnStart.visible = false;
         m_btnStart.mouseEnabled = false;
         switch(m_funcData.testStatus - 1)
         {
            case 0:
               m_txtQues.text = "请听题:\n" + _loc1_.ques;
               m_mcResult.visible = false;
               m_mcChoose.visible = true;
               m_mcChoose.update();
               break;
            case 1:
               m_txtQues.text = StringUtil.format("老夫看你骨骼精奇，天资聪慧，推荐你加入【{0}】阵营",m_funcData.recommendCamp == 2 ? "守护者" : "放逐者");
               m_mcChoose.visible = false;
               m_mcResult.visible = true;
               m_mcResult.update();
               break;
            case 2:
               this.hide();
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

